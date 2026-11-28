# BP_medication_cost_non-adherence
Self-directed R analysis of NHIS 2023: cost-related medication non-adherence among US adults taking blood pressure medication, by health insurance status.

## Question
Among adults taking medication for hypertension, are uninsured adults more likely than insured adults to skip doses, take less medication, or delay filling a prescription to save money?

## Data
National Health Interview Survey (NHIS) 2023, Sample Adult file (CSV), from the CDC National Center for Health Statistics. Download the file, unzip it, and save it as `data/adult23.csv`, then run the script.

## Methods
I kept adults who reported hypertension in the past 12 months and were taking blood pressure medication, with valid answers to the cost and insurance questions. Cost-related non-adherence was defined as skipping doses, taking less medication, or delaying a fill to save money (any of the three). I compared insured and uninsured adults using percentages (unweighted and weighted with the survey weight) and a logistic regression adjusted for age and sex.

## Finding
Among adults taking blood pressure medication, 6.9% of insured and 27.2% of uninsured adults reported cost-related non-adherence (weighted: 7.4% and 29.9%). Uninsured adults had higher odds of cost-related non-adherence than insured adults (OR 3.65, 95% CI 2.46–5.32), after adjusting for age and sex. Older adults (OR 0.97 per year of age, 95% CI 0.96–0.97) and men (OR 0.77, 95% CI 0.64–0.92) had lower odds.

## Figure
![Figure : Cost-related non-adherence among adults taking blood pressure medication, by insurance status](figure.png)
The figure shows the weighted percentage of adults reporting cost-related non-adherence among insured and uninsured adults. It puts the main result in one view. The gap between the two groups is large, and the uninsured group is about four times as high as the insured group. A figure makes this clear to a reader before they study the regression table, and it shows how the weighted estimates compare across the two groups. The bars show point estimates only, with no confidence intervals, and the uninsured group is small (n = 147), so the figure should be read together with the regression results above.

## Limitations
1. The regression is unweighted, so it describes this sample and not the US population. The weighted percentages are point estimates without confidence intervals.
2. Adherence is self-reported, and the design is cross-sectional, so it cannot show cause.
3. Income, type of medicine and drug price are not in the model, and they could explain part of the difference.
4. Only 147 uninsured adults are in the sample, which is why the confidence interval is wide.
5. The data do not show whether patients used brand-name or generic drugs.

## Next steps
Use the survey design variables and the `survey` package to get weighted confidence intervals, add income to the model, and compare results by type of medicine in a dataset with drug-level information (drug name, brand-name/generic, out-of-pocket payment/price, fill history, etc.).
