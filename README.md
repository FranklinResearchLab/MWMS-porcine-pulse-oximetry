# Reflective Pulse Oximetry in Multi-Pigmented Porcine Model

This repository contains MATLAB scripts and plotting functions used to generate the figures presented in the manuscript investigating pulse oximetry performance in a multi-pigmented porcine model.

## Repository Contents

- **`MainFigures`** – MATLAB script used to generate the plots included in Figures 1-4 of the manuscript. Comments within the scripts identify the corresponding manuscript figure and panel for each plot.
- **`plotting_functions/`** – Supporting MATLAB functions used to generate and format the plots, including functions for data visualization and figure formatting. Nested **`helpers`** folder contains shared utility functions used by plotting functions.

## Requirements and Dependencies

The scripts are written in MATLAB. Some plotting functions use the [200 Colormaps](https://www.mathworks.com/matlabcentral/fileexchange/120088-200-colormaps) MATLAB File Exchange package. This dependency must be installed and added to the MATLAB path before running the relevant scripts.

## Data Availability

The underlying experimental data required to reproduce the figures are available from the corresponding author upon reasonable request. To reproduce the figures, the data should be placed in a data/ directory within the repository.

## Reproducing the Figures

With access to the underlying experimental data and the required MATLAB dependencies, the scripts in `MainFigures/` can be used to generate the plots presented in the main figures of the manuscript. Comments within each script detail corresponding manuscript figures and panels.