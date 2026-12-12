# JO2 figure template - Stephen's house style for O2k respirometry panels.
#
# Derived from his existing analyses (Adenine Diet, HF-HS Bl6N). Edit the
# CONFIG block; the plotting code below it should rarely need changing.
#
# Expects a wide data frame with one row per chamber/animal and one column per
# respiratory state, plus grouping columns. Pivots to long internally.

library(readxl)
library(tidyverse)
library(ggprism)
library(ggbeeswarm)
library(ggpubr)

# ---- CONFIG ----------------------------------------------------------------
data_file   <- "JO2.xlsx"      # export of marked rates
data_sheet  <- "Individual"    # one row per chamber
state_cols  <- 8:12            # columns holding the respiratory states, in protocol order
group_var   <- "Diet"          # what to compare
facet_var   <- "Cohort"        # set to NA to skip the per-cohort diagnostic panel
y_max       <- 2500            # y limit in pmol O2/sec/mg protein
y_step      <- 500
error_bars  <- "mean_se"       # "mean_se" or "mean_sdl" - APS journals want SD
out_prefix  <- "JO2"
# ----------------------------------------------------------------------------

jo2 <- read_xlsx(data_file, sheet = data_sheet)

# Dropping incomplete rows silently hides excluded chambers. Report the loss so
# it can go in the Methods rather than disappearing here.
n_before <- nrow(jo2)
jo2 <- na.omit(jo2)
message(sprintf("Dropped %d of %d rows with missing values", n_before - nrow(jo2), n_before))

jo2_long <- jo2 |>
  pivot_longer(all_of(state_cols), names_to = "State", values_to = "Rate") |>
  mutate(State = factor(State, levels = unique(State)))   # keep protocol order

y_label <- expression(bold(bolditalic(J)*O['2']~"("*pmol[O['2']]*"/"*sec*"/"*mg[protein]*")"))

jo2_panel <- function(df, separators = TRUE) {
  n_states <- length(levels(droplevels(df$State)))
  p <- ggplot(df, aes(x = State, y = Rate, fill = .data[[group_var]])) +
    theme_prism() +
    stat_summary(geom = "errorbar", fun.data = error_bars, linewidth = 1,
                 color = "black", position = position_dodge(0.95), width = 0.5) +
    stat_summary(geom = "bar", fun = mean, linewidth = 1,
                 position = position_dodge(0.95), color = "black") +
    geom_beeswarm(dodge.width = 0.95, size = 2, show.legend = FALSE) +
    scale_fill_prism() +
    coord_cartesian(ylim = c(0, y_max)) +
    scale_y_continuous(expand = c(0, 0), breaks = seq(0, y_max, y_step)) +
    labs(y = y_label) +
    theme(axis.title.x = element_blank())
  if (separators && n_states > 1) {
    p <- p + geom_vline(xintercept = seq(1.5, n_states - 0.5, 1),
                        linewidth = 1, linetype = "longdash", alpha = 0.25)
  }
  p
}

# Combined panel. Add the statistic only once it matches the model actually fit
# (a mixed model with animal as a random effect, for paired states) - a default
# stat_compare_means() comparison here will usually not be that model.
combined <- jo2_panel(jo2_long)
ggsave(paste0(out_prefix, "_combined.png"), combined, width = 10, height = 6, dpi = 300)

# Per-cohort diagnostic: if cohort separates more than group does, deal with
# that before interpreting anything. Usually not the final figure.
if (!is.na(facet_var)) {
  by_cohort <- jo2_panel(jo2_long) + facet_wrap(vars(.data[[facet_var]]))
  ggsave(paste0(out_prefix, "_by_", facet_var, ".png"), by_cohort, width = 14, height = 6, dpi = 300)
  ggsave(paste0(out_prefix, "_all.png"),
         ggarrange(by_cohort, combined, common.legend = TRUE, widths = c(2, 1), legend = "bottom"),
         width = 16, height = 6, dpi = 300)
}
