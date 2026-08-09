# EOTS — Electro-Optical Tracking System Data GUI

A MATLAB App Designer application for loading, visualizing, and reporting on flight-tracking data — built around a full post-mission analysis workflow: load a flight dataset, review azimuth/elevation/range/speed trends and trajectory, replay the mission frame-by-frame, and export a formatted PowerPoint mission report with one click.

![MATLAB](https://img.shields.io/badge/MATLAB-App%20Designer-orange)
![Status](https://img.shields.io/badge/status-complete-brightgreen)

> **Note:** This is a post-mission analysis demonstrator built and tested entirely on synthetic flight data — it does not interface with any live sensor hardware.

---

## Overview

The tool takes a flight-tracking dataset (azimuth, elevation, range, and timestamp columns) and turns it into a complete analysis package: five trend/trajectory visualizations, a data-integrity check for common anomalies (missing values, invalid readings, tracking loss), a step-by-step playback animation of the mission, and an automatically generated PowerPoint report summarizing everything with embedded graphs and statistics.

It was validated against nine distinct synthetic flight scenarios — normal flight, descending, high-speed, zig-zag maneuvering, noisy data, missing data, invalid readings, and tracking loss — to confirm the tool handles both clean and messy real-world-style data correctly.

## Features

- **Flexible data loading** — CSV, XLSX, and TXT formats via a file-browser dialog, using `readtable` for automatic column detection.
- **Five-panel visualization** — Azimuth, elevation, and range trend charts (range includes a 10-point moving average), a speed trend derived from frame-to-frame range differences, and a Cartesian flight trajectory plot converted from polar EOTS coordinates.
- **Data integrity checks** — Automated detection of common anomalies: missing values, invalid readings, and tracking loss, surfaced to the user before analysis.
- **Playback animation** — Step-by-step, frame-by-frame replay of the mission for visual review.
- **Automated PowerPoint reporting** — One-click generation of a formatted mission report (title, flight summary statistics, all five charts, and a mission assessment slide) via MATLAB Report Generator.
- **Nine synthetic test datasets** — Covering normal, descending, high-speed, zig-zag, noisy, missing-data, invalid, and tracking-loss scenarios, so the tool's robustness can be verified end-to-end.

## Screenshots

**Flight trajectory**

![alt text](Trajectory.png)
![alt text](Azimuth.png)
![alt text](Elevation.png)
![alt text](Range.png)
![alt text](Speed.png)
*(Azimuth, elevation, range, and speed trend charts are also included in the repo — see `Azimuth.png`, `Elevation.png`, `Range.png`, `Speed.png`.)*

## Tech Stack

| Component | Tool |
|---|---|
| GUI framework | MATLAB App Designer |
| Data I/O | `readtable`, MATLAB Tables |
| Visualization | `plot`, `movmean` (moving average), `cosd`/`sind` (polar→Cartesian conversion), `diff` (speed from range deltas) |
| Reporting | MATLAB Report Generator (`mlreportgen.ppt`) |

## How It Works

1. **Load** — Browse and load a flight dataset (CSV/XLSX/TXT). Column headers and types are auto-detected.
2. **Integrity Check** — The app scans for missing values, invalid readings, and tracking-loss segments and flags them.
3. **Visualize** — Generates five plots: azimuth trend, elevation trend, range trend (with moving average), speed trend, and the flight trajectory in Cartesian coordinates.
4. **Playback** — Step through the mission frame-by-frame with the animation feature.
5. **Report** — Generate a formatted PowerPoint mission report with embedded charts, summary statistics, and an automated mission assessment.

## Getting Started

**Requirements**
- MATLAB R2021b or later
- MATLAB Report Generator toolbox

**Run it**
```
1. Clone this repo
2. Open EOTS_GUI.mlapp in MATLAB App Designer
3. Click Run
4. Load any of the included Flight_*.csv datasets, or your own EOTS-format data
```

**Generate fresh test datasets (optional)**
```matlab
% Regenerates the full set of synthetic flight scenario CSVs
GenerateAllTestFiles
```

## Repository Contents

```
EOTS_GUI.mlapp              MATLAB App Designer application (main GUI)
GenerateAllTestFiles.m      Script to regenerate the synthetic test datasets
Flight_Normal.csv           Sample dataset — standard flight
Flight_Descending.csv       Sample dataset — descending trajectory
Flight_HighSpeed.csv        Sample dataset — high-speed target
Flight_ZigZag.csv           Sample dataset — maneuvering target
Flight_Noisy.csv            Sample dataset — sensor noise
Flight_MissingData.csv      Sample dataset — missing values
Flight_Invalid.csv          Sample dataset — invalid readings
Flight_TrackingLoss.csv     Sample dataset — tracking loss segments
Azimuth.png / Elevation.png / Range.png / Speed.png / Trajectory.png
                             Sample output plots
```

## Team

Built as a vocational training project by Pratyush Tarania, Arpita Priyadarshini Sahoo, Tadvab Pradhan, and Abhipsa Khatua.

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
