<!-- Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. -->
# Quopt Studio example models

Example model files (.qs) for Quopt Studio, served from the Quopt Studio website. Open one in the app with `workspace.html?model=models/<name>.qs`.

The models are dual licensed like Quopt Studio (see LICENSE and LICENSING.md). Data embedded in a model keeps its own licence, named in its data entry (for example CBS and OECD data: CC BY 4.0).

Almost every model opens as a lesson: a question, how the model works, sliders to try the theory with, questions with answers, sums to do by hand, what the model leaves out, and where to read more. These texts, sliders and extra steps were made with AI and are for educational purposes only. The tables behind the sliders are illustrative values (CC0); measured data keep the source and licence that they had.

The larger models in `advanced/` were made with AI and are for educational purposes only: do not base decisions on them. The noise and municipality models read public data live (RIVM, public domain; CBS and Eurostat, CC BY 4.0).

The three water models (`sea-level-majuro.qs`, `dike-breach-rotterdam.qs`, `flash-flood-geul.qs`) are fictional scenarios. They hold a landscape made from public data: USGS (public domain), AHN and BAG (CC0), and Beeldmateriaal Nederland, CBS and Service public de Wallonie (CC BY 4.0, changed). Each model lists all its sources with links.

The three models that predict (`aurora-forecast.qs`, `aftershocks.qs`, `old-faithful.qs`) read live data: NOAA Space Weather Prediction Center and US Geological Survey (public domain) and GeyserTimes (ODbL 1.0, read live, no copy in the model). They also hold the Kp index of GFZ Potsdam (CC BY 4.0) and strong earthquakes of the USGS (public domain).

`earthquakes-now.qs` is a dashboard that refreshes itself every 5 minutes, from the live list of the US Geological Survey (public domain). It draws the earthquakes on a world map (Natural Earth, public domain), with the time, place and measurement of each in its hint, and has the question field of the assistant.

For AI agents that make `.qs` files: see [quopt-studio-agent-kit](https://github.com/Quopt/quopt-studio-agent-kit).
