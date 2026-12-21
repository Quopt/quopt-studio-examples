{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "mauna-loa-co2",
 "title": "The Keeling curve: CO₂ at Mauna Loa",
 "version": 1,
 "field": "earth",
 "description": "Since 1958 the CO₂ concentration of the air has been measured on Mauna Loa, Hawaii, far from local sources. The annual mean rose from 316 ppm in 1959 to 427 ppm in 2025, and the rise itself is speeding up.",
 "data": {
  "co2": {
   "title": "Annual mean CO₂ at Mauna Loa",
   "description": "Annual mean CO₂ mole fraction in dry air (ppm) at Mauna Loa Observatory, 1959–2025.",
   "attribution": "NOAA Global Monitoring Laboratory (Lan, Tans & Thoning) and the Scripps CO₂ Program (C. D. Keeling, data before 1974), https://gml.noaa.gov/ccgg/trends/ (NOAA: public domain; Scripps data: CC BY 4.0)",
   "licence": "CC-BY-4.0",
   "embedded": {
    "columns": [
     "year",
     "co2_ppm"
    ],
    "rows": [
     [
      1959,
      315.98
     ],
     [
      1960,
      316.91
     ],
     [
      1961,
      317.64
     ],
     [
      1962,
      318.45
     ],
     [
      1963,
      318.99
     ],
     [
      1964,
      319.62
     ],
     [
      1965,
      320.04
     ],
     [
      1966,
      321.37
     ],
     [
      1967,
      322.18
     ],
     [
      1968,
      323.05
     ],
     [
      1969,
      324.62
     ],
     [
      1970,
      325.68
     ],
     [
      1971,
      326.32
     ],
     [
      1972,
      327.46
     ],
     [
      1973,
      329.68
     ],
     [
      1974,
      330.19
     ],
     [
      1975,
      331.13
     ],
     [
      1976,
      332.03
     ],
     [
      1977,
      333.84
     ],
     [
      1978,
      335.41
     ],
     [
      1979,
      336.83
     ],
     [
      1980,
      338.76
     ],
     [
      1981,
      340.12
     ],
     [
      1982,
      341.48
     ],
     [
      1983,
      343.15
     ],
     [
      1984,
      344.87
     ],
     [
      1985,
      346.35
     ],
     [
      1986,
      347.61
     ],
     [
      1987,
      349.31
     ],
     [
      1988,
      351.69
     ],
     [
      1989,
      353.2
     ],
     [
      1990,
      354.45
     ],
     [
      1991,
      355.7
     ],
     [
      1992,
      356.54
     ],
     [
      1993,
      357.21
     ],
     [
      1994,
      358.96
     ],
     [
      1995,
      360.97
     ],
     [
      1996,
      362.74
     ],
     [
      1997,
      363.88
     ],
     [
      1998,
      366.84
     ],
     [
      1999,
      368.54
     ],
     [
      2000,
      369.71
     ],
     [
      2001,
      371.32
     ],
     [
      2002,
      373.45
     ],
     [
      2003,
      375.98
     ],
     [
      2004,
      377.7
     ],
     [
      2005,
      379.98
     ],
     [
      2006,
      382.09
     ],
     [
      2007,
      384.02
     ],
     [
      2008,
      385.83
     ],
     [
      2009,
      387.64
     ],
     [
      2010,
      390.1
     ],
     [
      2011,
      391.85
     ],
     [
      2012,
      394.06
     ],
     [
      2013,
      396.74
     ],
     [
      2014,
      398.81
     ],
     [
      2015,
      401.01
     ],
     [
      2016,
      404.41
     ],
     [
      2017,
      406.76
     ],
     [
      2018,
      408.72
     ],
     [
      2019,
      411.65
     ],
     [
      2020,
      414.21
     ],
     [
      2021,
      416.41
     ],
     [
      2022,
      418.53
     ],
     [
      2023,
      421.08
     ],
     [
      2024,
      424.61
     ],
     [
      2025,
      427.35
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "mauna-loa-co2",
  "title": "The Keeling curve: CO₂ at Mauna Loa",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "co2"
    }
   },
   {
    "id": "t",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Years since 1959",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "t",
     "expr": "year - 1959"
    }
   },
   {
    "id": "t2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The square of the years",
    "inputs": {
     "data": "t.data"
    },
    "params": {
     "name": "t_squared",
     "expr": "t ** 2"
    }
   },
   {
    "id": "quad",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "Quadratic trend",
    "inputs": {
     "data": "t2.data"
    },
    "params": {
     "dependent": "co2_ppm",
     "predictors": [
      "t",
      "t_squared"
     ]
    }
   },
   {
    "id": "forecast",
    "module": "ts.forecast",
    "version": "1.0.0",
    "title": "Forecast to 2040",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "time": "year",
     "value": "co2_ppm",
     "method": "holt",
     "horizon": 15
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "CO₂ at Mauna Loa (ppm)",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "co2_ppm"
     ],
     "type": "line"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Charles David Keeling started precise measurements of atmospheric CO₂ in 1958. The record, continued by NOAA's Global Monitoring Laboratory, shows a steady rise caused by burning fossil fuels and deforestation, with a seasonal cycle (not visible in annual means) from the growth and decay of Northern Hemisphere vegetation.\n\nThe yearly increase grew from under 1 ppm per year in the 1960s to about 2.5 ppm per year now. A quadratic trend fits much better than a straight line, and a forecast extends it, with the caveat that the future depends on emissions, not on the past curve.\n\nReferences: Keeling, C. D. (1960). The concentration and isotopic abundances of carbon dioxide in the atmosphere. Tellus, 12(2), 200–203; Lan, X., Tans, P., & Thoning, K. W. (2025). Trends in globally-averaged CO₂ determined from NOAA Global Monitoring Laboratory measurements. NOAA GML, https://gml.noaa.gov/ccgg/trends/; Keeling, R. F., & Keeling, C. D. (2017). Atmospheric monthly in situ CO₂ data, Mauna Loa Observatory. Scripps CO₂ Program\n\nData: NOAA GML (public domain) and Scripps CO₂ Program (CC BY 4.0).",
  "theory": "Charles David Keeling started precise measurements of atmospheric CO₂ in 1958. The record, continued by NOAA's Global Monitoring Laboratory, shows a steady rise caused by burning fossil fuels and deforestation, with a seasonal cycle (not visible in annual means) from the growth and decay of Northern Hemisphere vegetation.\n\nThe yearly increase grew from under 1 ppm per year in the 1960s to about 2.5 ppm per year now. A quadratic trend fits much better than a straight line, and a forecast extends it, with the caveat that the future depends on emissions, not on the past curve.",
  "references": [
   "Keeling, C. D. (1960). The concentration and isotopic abundances of carbon dioxide in the atmosphere. Tellus, 12(2), 200–203",
   "Lan, X., Tans, P., & Thoning, K. W. (2025). Trends in globally-averaged CO₂ determined from NOAA Global Monitoring Laboratory measurements. NOAA GML, https://gml.noaa.gov/ccgg/trends/",
   "Keeling, R. F., & Keeling, C. D. (2017). Atmospheric monthly in situ CO₂ data, Mauna Loa Observatory. Scripps CO₂ Program"
  ],
  "exercises": [
   "How much did CO₂ rise per year in the 1960s, and in the last decade?",
   "Compare the quadratic trend with a straight line (drop t_squared). How much better is R²?",
   "When does the forecast pass 450 ppm? What could make it wrong?"
  ],
  "data": "NOAA GML (public domain) and Scripps CO₂ Program (CC BY 4.0)."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "The Keeling curve: CO₂ at Mauna Loa: a short tour",
   "steps": [
    {
     "title": "The Keeling curve: CO₂ at Mauna Loa",
     "text": "Since 1958 the CO₂ concentration of the air has been measured on Mauna Loa, Hawaii, far from local sources. The annual mean rose from 316 ppm in 1959 to 427 ppm in 2025, and the rise itself is speeding up.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Charles David Keeling started precise measurements of atmospheric CO₂ in 1958. The record, continued by NOAA's Global Monitoring Laboratory, shows a steady rise caused by burning fossil fuels and deforestation, with a seasonal cycle (not visible in annual means) from the growth and decay of Northern Hemisphere vegetation.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "quad"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How much did CO₂ rise per year in the 1960s, and in the last decade?\n2. Compare the quadratic trend with a straight line (drop t_squared). How much better is R²?\n3. When does the forecast pass 450 ppm? What could make it wrong?"
    }
   ]
  }
 }
}
