# IEEE Report for SmartBudget Project

This directory contains a complete IEEE-style LaTeX report about the SmartBudget application.

## Files

- **ieee_report.tex** - Main LaTeX source file (5-6 pages, 20+ references)
- **compile_report.bat** - Windows batch script to compile the report
- **IEEE_REPORT_README.md** - This file

## Compilation Instructions

### Prerequisites

You need a LaTeX distribution installed on your system:

1. **MiKTeX** (Recommended for Windows):
   - Download from: https://miktex.org/download
   - Install the basic MiKTeX installer
   - The installer will download packages as needed

2. **TeX Live** (Alternative):
   - Download from: https://www.tug.org/texlive/
   - Full installation includes all packages

### Compiling the Report

#### Option 1: Using the Batch Script (Windows)
```bash
compile_report.bat
```

#### Option 2: Manual Compilation

1. **First compilation:**
   ```bash
   pdflatex ieee_report.tex
   ```

2. **Generate bibliography:**
   ```bash
   bibtex ieee_report
   ```

3. **Final compilations (run twice):**
   ```bash
   pdflatex ieee_report.tex
   pdflatex ieee_report.tex
   ```

### Using LaTeX Editors

You can also use LaTeX editors like:
- **TeXstudio** - Free, cross-platform: https://www.texstudio.org/
- **Overleaf** - Online LaTeX editor: https://www.overleaf.com/
- **TeXnicCenter** - Windows-specific: https://www.texniccenter.org/

Simply open `ieee_report.tex` in any of these editors and compile.

## Report Contents

The report includes:

1. **Abstract** - Summary of the SmartBudget application
2. **Introduction** - Context and motivation
3. **Related Work** - Literature review of mobile apps and Flutter
4. **System Architecture** - Design patterns and architecture
5. **Implementation Details** - Technical implementation specifics
6. **Application Features and Results** - Features and performance
7. **Conclusion and Future Work** - Summary and future enhancements
8. **References** - 20+ academic and technical references

## Report Specifications

- **Format:** IEEE conference paper format
- **Length:** 5-6 pages
- **References:** 20+ citations
- **Content:** Original technical content about SmartBudget
- **Style:** Academic IEEE format

## Customization

Before submitting, update the author information in the document:

```latex
\author{\IEEEauthorblockN{1\textsuperscript{st} Your Name}
\IEEEauthorblockA{\textit{Department of Computer Science} \\
\textit{Your University}\\
City, Country \\
email@university.edu}
```

Replace "Your Name", "Your University", etc. with your actual information.

## Output

After successful compilation, you'll get:
- **ieee_report.pdf** - The final PDF report
- **ieee_report.aux** - Auxiliary file (can be deleted)
- **ieee_report.log** - Compilation log (can be deleted)
- **ieee_report.bbl** - Bibliography file (generated)

## Troubleshooting

### Missing Packages
If you get errors about missing packages:
- MiKTeX will prompt to install missing packages automatically
- TeX Live users may need to install packages manually

### Bibliography Issues
If bibliography doesn't appear:
- Make sure `bibtex` command ran successfully
- Check that all references are properly formatted
- Run all compilation steps in order

### Format Issues
If the PDF doesn't match IEEE format:
- Ensure you have the `IEEEtran` class file
- Check that all required packages are installed

## Notes

- The report uses actual academic references related to mobile apps, Flutter, financial applications, and software engineering
- Content is written in academic style appropriate for IEEE publications
- All technical details about SmartBudget are accurate and based on the actual implementation
- References are properly formatted in IEEE citation style

## Additional Resources

- IEEE Manuscript Templates: https://www.ieee.org/conferences/publishing/templates.html
- LaTeX Documentation: https://www.latex-project.org/help/documentation/
- Overleaf LaTeX Guide: https://www.overleaf.com/learn

