> **AI Assistance Declaration:** I used ChatGPT (GPT-6, December 16, 2026) for documentation structure, Markdown wording, sample R-code design suggestions, and reflection prompts. The complete prompt record appears in `AI_Prompts.md`. Execution and GitHub preview require independent verification in RStudio/Posit Cloud and GitHub. All final calculations must be run and verified by the student. I am responsible for the accuracy and originality of this work.

# Reflection — BDA400 Markdown Buddy

> **Assignment note:** The provided instructions require three reflection answers but do not supply the exact questions. These are three relevant, clearly labeled **proposed prompts**. Replace or adapt them if your instructor provides different wording.

## 1. How did AI assistance improve the documentation workflow?

AI offered a practical initial outline that helped organize the README around purpose, installation, sample usage, inputs, and limitations. This was useful because a reader should be able to reproduce a project without first examining every line of source code. The first draft was only a starting point: the final project documents exact filenames, R dependencies, a deterministic seed, and the difference between net sales and profit. I would still check every step manually, because fluent AI-generated instructions can mention packages or data files that do not actually exist.

## 2. What limitations or errors should be checked when using AI-generated Markdown or R documentation?

Markdown can appear correct as raw text but render poorly if code fences, relative links, or tables are broken. R Markdown adds another layer of risk: the prose may describe an output that the script does not generate, or a chunk may fail at knit time. In this project, structural review focused on paired code fences, filenames, headings, declared dependencies, and consistency between R script functions and Rmd examples. The `.Rmd` has now been knitted locally; the HTML shows a computed category summary, a chart, and a passing aggregation check. I should still check the final GitHub preview and review the report visually.

## 3. What ethical and professional safeguards should accompany AI-assisted documentation?

I would disclose AI assistance transparently, avoid submitting generated text as unreviewed original work, and never upload private business or customer datasets merely to get help writing documentation. Synthetic data keeps the example safe, but it also limits the conclusions. I would credit sources appropriately, make reproducibility steps explicit, and avoid suggesting that any analysis was tested when it was not. In a collaborative project, I would request peer review of both the code and the claims made in the README. These practices keep the documentation useful without overstating what AI or the analysis can establish.
