@echo off
echo Compiling IEEE LaTeX Report...
echo.

REM Check if pdflatex is available
where pdflatex >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: pdflatex not found!
    echo Please install a LaTeX distribution such as MiKTeX or TeX Live
    echo.
    echo For Windows:
    echo 1. Download MiKTeX from: https://miktex.org/download
    echo 2. Or install TeX Live from: https://www.tug.org/texlive/
    echo.
    pause
    exit /b 1
)

echo Step 1: First compilation...
pdflatex -interaction=nonstopmode ieee_report.tex

echo.
echo Step 2: Second compilation (for references)...
pdflatex -interaction=nonstopmode ieee_report.tex

echo.
echo Step 3: Generating bibliography...
bibtex ieee_report

echo.
echo Step 4: Final compilation...
pdflatex -interaction=nonstopmode ieee_report.tex
pdflatex -interaction=nonstopmode ieee_report.tex

echo.
echo ========================================
echo Compilation complete!
echo Output: ieee_report.pdf
echo ========================================
echo.
pause

