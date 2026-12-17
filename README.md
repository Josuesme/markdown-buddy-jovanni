> **AI Assistance Declaration:** I used ChatGPT (GPT-6, December 16, 2026) for documentation structure, Markdown wording, sample R-code design suggestions, and reflection prompts. The complete prompt record appears in `AI_Prompts.md`. The R Markdown report was rendered locally on December 16, 2026; the submitted HTML contains the computed table, plot, and passing aggregation check. GitHub preview and the student's final review remain separate checks. I am responsible for the accuracy and originality of this work.

# Retail Sales Analysis with R

A compact, reproducible R project demonstrating how to generate **synthetic retail transactions**, compute sales metrics, and explore product-category performance. Designed for the **BDA400 Markdown Buddy** documentation assignment; no customer or personal data are used.

## Project overview

This project uses a deterministic random seed to generate an example sales dataset for a fictional store. A documented R script produces transaction-level net sales and category-level summaries. The accompanying R Markdown document shows the workflow, basic quality checks, and plots.

**Questions answered:**

- How many units were sold in each category?
- Which category had the highest net sales in the synthetic sample?
- How do net sales vary by category?

## Repository contents

| File | Purpose |
| --- | --- |
| `README.md` | Project overview, installation, examples, and AI disclosure |
| `Sales_Analysis.R` | Reproducible synthetic data generator and analysis functions |
| `Sales_Analysis.Rmd` | Knittable, illustrated documentation and results |
| `Reflection.md` | Three reflective responses (the PDF does not list exact questions) |
| `AI_Prompts.md` | Seed, refinement, critique prompts and validation log |

## Requirements

- **R 4.2 or newer** recommended.
- **RStudio or Posit Cloud** recommended to preview/knit R Markdown.
- Required for knitting: the CRAN package `rmarkdown` and **Pandoc** (RStudio bundles Pandoc).
- Base R functions are used for computation and plotting; no external data source or additional analysis package is required.

## Installation

1. Download or clone this repository.
2. Open the project directory in RStudio or Posit Cloud.
3. Install R Markdown if needed:

```r
install.packages("rmarkdown")
```

4. Run the analysis or knit the report:

```r
source("Sales_Analysis.R")
results <- run_sales_analysis(n = 120L, seed = 400L)
print(results$summary)

# From an R session in the project directory:
rmarkdown::render("Sales_Analysis.Rmd", output_format = "html_document")
```

## Data dictionary

All rows are **synthetic**. No real individuals, companies, or transactions are represented.

| Field | Type | Meaning |
| --- | --- | --- |
| `transaction_id` | integer | Unique synthetic transaction number |
| `category` | character | Fictional product category |
| `units` | integer | Units purchased (1–5) |
| `unit_price` | numeric | Unit price before discount (CAD) |
| `discount_rate` | numeric | Fractional promotional discount (0%, 5%, or 10%) |
| `net_sales` | numeric | `units * unit_price * (1 - discount_rate)` |

The generator uses `set.seed(seed)` so results are reproducible for a specified seed and R random-number generator settings.

## Example results and checks

Use `run_sales_analysis()` to obtain the generated data and a category summary. For each transaction, the script calculates:

```r
net_sales <- units * unit_price * (1 - discount_rate)
```

The summary provides `transactions`, `units_sold`, and `net_sales` by category. The script verifies nonnegative net sales and checks that category totals agree with the transaction totals (allowing for floating-point tolerance). It does **not** assert a real business finding because the data are simulated.

## R Markdown preview

Open `Sales_Analysis.Rmd` in RStudio and choose **Knit**. It generates an HTML report containing a data preview, category summary, labeled bar plot, and limitations. The report was knitted locally with R 4.6.2 on December 16, 2026. Its generated HTML was inspected and includes computed totals, a category bar chart, and a successful validation message. The student should still visually inspect the report and the GitHub preview.

## Limitations

- Synthetic sales do not represent actual customer demand, seasonality, or business performance.
- The script calculates revenue, **not profit**, and excludes taxes, returns, and inventory costs.
- Random results may differ across R versions; the analysis is reproducible on an equivalent R environment using the same seed.
- Results should not be used to make real business decisions.

## License

Educational example. Code and text may be reused for learning with attribution to the student author. **No OSI-approved open-source license has been granted**; contact the author for permissions beyond those allowed by law.

## AI Assistance Disclosure

- **Tool:** ChatGPT (GPT-6), December 16, 2026.
- **Main prompts:** Asked for a professional README structure for an R retail analysis; refined it to include installation, usage, data dictionary, license, and concise headings; requested a Markdown syntax and clarity review; and requested ideas for structuring an R Markdown walkthrough.
- **Changes after review:** Clarified that data are synthetic, labeled CAD units, distinguished revenue from profit, avoided unsupported business claims, added reproducibility notes and quality checks, and documented limitations.
- **Verification status:** Markdown and code references were structurally checked. The locally rendered HTML was inspected and confirmed to include the expected outputs and a passing validation chunk. **GitHub Markdown preview and final student review** remain to be confirmed. See `AI_Prompts.md`.
