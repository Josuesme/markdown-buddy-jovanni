> **AI Assistance Declaration:** I used ChatGPT (GPT-6, December 16, 2026) for documentation structure, Markdown wording, sample R-code design suggestions, and reflection prompts. The complete prompt record appears in `AI_Prompts.md`. Execution and GitHub preview require independent verification in RStudio/Posit Cloud and GitHub. All final calculations must be run and verified by the student. I am responsible for the accuracy and originality of this work.

# AI Prompt Log and Verification Notes

**Tool:** ChatGPT (GPT-6)  
**Date:** December 16, 2026  
**Purpose:** AI-assisted R project documentation for BDA400 Assignment 1.

## Prompt iterations

| Stage | Prompt supplied | Key AI suggestion / result | Revision or decision |
| --- | --- | --- | --- |
| Seed | "Explain what sections a good GitHub README for an R data analysis project should include." | Overview, installation, usage, dependencies, examples, and limitations. | Used the structure with project-specific headings. |
| Refinement | "Revise the sections list so it is concise and uses Markdown headers and bullet formatting." | Short sections and Markdown formatting. | Added a file inventory and data dictionary. |
| Draft | "Generate a professional README for a synthetic R retail sales analysis; include purpose, scripts, dependencies, installation, example code, and license." | Suggested a reproducible tutorial-oriented README. | Avoided misleading claims about real sales and checked all listed filenames. |
| Critique | "Review the Markdown syntax for correctness and suggest two improvements for clarity." | Clarify example inputs and distinguish output metrics. | Added seed/parameter documentation and distinguished revenue from profit. |
| R Markdown | "Suggest a clear R Markdown structure describing one R analysis script, its inputs, code chunks, outputs, and validation checks." | Purpose, inputs, method, outputs, checks, limitations. | Added actual code chunks and an independent aggregation check. |
| Reflection | "Suggest three questions about the benefits, limitations, and ethical safeguards of AI-assisted Markdown documentation." | Three reflective prompts. | Marked prompts as proposed because the handout does not give exact questions. |

## Verification completed in preparation

- Confirmed expected repository filenames and references are consistent.
- Checked Markdown code fences are balanced and headings are present.
- Checked the R Markdown report calls functions that exist in `Sales_Analysis.R`.
- Ensured no private datasets, secrets, or external API credentials are included.
- Checked code uses base R for analysis (the `.Rmd` requires R Markdown/knitr only to render).

## Verification still needed by the student

1. Open the repository in GitHub and inspect its rendered README and Markdown files.
2. Run `source("Sales_Analysis.R")` and `run_sales_analysis()` in RStudio/Posit Cloud.
3. Knit `Sales_Analysis.Rmd` to HTML and confirm the figures and aggregation checks.
4. Re-read `Reflection.md` and adapt the responses to your personal experience and the instructor's actual three questions if given.

These pending steps are **not** represented as completed tests.
