library(tidyverse)
nhis <- read_csv("data/adult23.csv")

# Renaming
Working_data <- nhis |> 
  rename(HPT_PAST_12M = HYP12M_A,
         TAKING_BP_MEDS = HYPMED_A,
         SKIPPED_RX_SAVE_MONEY_12M = RXSK12M_A,
         LESS_RX_SAVE_MONEY_12M = RXLS12M_A,
         DELAYED_FILLING_RX_SAVE_MONEY_12M = RXDL12M_A,
         HAVE_HEALTH_INS = HICOV_A,
         AGE = AGEP_A,
         SEX_CODE = SEX_A,
         WEIGHT = WTFA_A) |> 
  
# selecting the necessary columns
  select(AGE,
         SEX_CODE,
         WEIGHT,
         HPT_PAST_12M,
         TAKING_BP_MEDS,
         HAVE_HEALTH_INS,
         SKIPPED_RX_SAVE_MONEY_12M,
         LESS_RX_SAVE_MONEY_12M,
         DELAYED_FILLING_RX_SAVE_MONEY_12M) |>
  
# Omitting NA and filtering the needed responses
  na.omit() |> 
  filter(HPT_PAST_12M == 1,
         TAKING_BP_MEDS == 1,
         SKIPPED_RX_SAVE_MONEY_12M <= 2,
         LESS_RX_SAVE_MONEY_12M <= 2,
         DELAYED_FILLING_RX_SAVE_MONEY_12M <= 2,
         HAVE_HEALTH_INS <= 2) |> 
  
# Formulating cost non-adherence
  mutate(COST_NONADHERENCE = if_else(SKIPPED_RX_SAVE_MONEY_12M == 1 |
                                       LESS_RX_SAVE_MONEY_12M == 1 |
                                       DELAYED_FILLING_RX_SAVE_MONEY_12M == 1, 1, 0),
         INSURANCE = if_else(HAVE_HEALTH_INS == 1, "INSURED", "UNINSURED"),
         SEX = if_else(SEX_CODE == 1, "MALE", "FEMALE"))

# Results summary
Working_data1 <- Working_data |> 
  group_by(INSURANCE) |>
  summarise(n = n(),
            pct_unweighted = 100 * mean(COST_NONADHERENCE),
            pct_weighted = 100 * weighted.mean(COST_NONADHERENCE, WEIGHT),
            .groups = "drop")
View(Working_data1)

# Regression
model <- glm(COST_NONADHERENCE ~ INSURANCE + AGE + SEX,
             data = Working_data, family = binomial)
exp(cbind(OR = coef(model), confint(model)))

# Plotting data
ggplot(Working_data1, aes(x = INSURANCE,
                         y = pct_weighted,
                         fill = INSURANCE)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = paste0(round(pct_weighted, 1), "%")), 
            vjust = -0.5) +
  labs(title = "Cost-related non-adherence among adults taking blood pressure medication",
       x = "Insured and uninsured adults",
       y = "Adult reported cost related non-adherence (%)",
       caption = "Source: NHIS 2023. Weighted percentages. Insured n = 6,943; uninsured n = 147.") +
  ylim(0, 40) +
  theme(legend.position = "none")
ggsave("figure.png", width = 7, height = 4, dpi = 300)