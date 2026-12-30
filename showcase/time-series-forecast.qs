{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "time-series-forecast",
 "title": "Time series steps: trend, season and an honest forecast",
 "version": 1,
 "field": "showcase",
 "description": "Eight years of monthly passengers on a ferry line: a rising trend with a summer peak. The steps split the series into trend, season and noise, test what is left, forecast two years ahead with an interval, and check on the past which method would really have done best.",
 "data": {
  "passengers": {
   "title": "Passengers per month",
   "description": "Thousands of passengers per month.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "month",
     "passengers"
    ],
    "rows": [
     [
      "2018-01",
      145.4
     ],
     [
      "2018-02",
      153.3
     ],
     [
      "2018-03",
      187.9
     ],
     [
      "2018-04",
      186.0
     ],
     [
      "2018-05",
      230.5
     ],
     [
      "2018-06",
      230.9
     ],
     [
      "2018-07",
      270.0
     ],
     [
      "2018-08",
      258.3
     ],
     [
      "2018-09",
      253.7
     ],
     [
      "2018-10",
      215.3
     ],
     [
      "2018-11",
      201.2
     ],
     [
      "2018-12",
      178.9
     ],
     [
      "2019-01",
      169.9
     ],
     [
      "2019-02",
      186.4
     ],
     [
      "2019-03",
      194.1
     ],
     [
      "2019-04",
      229.8
     ],
     [
      "2019-05",
      267.3
     ],
     [
      "2019-06",
      283.1
     ],
     [
      "2019-07",
      288.6
     ],
     [
      "2019-08",
      307.6
     ],
     [
      "2019-09",
      271.4
     ],
     [
      "2019-10",
      240.9
     ],
     [
      "2019-11",
      222.5
     ],
     [
      "2019-12",
      198.1
     ],
     [
      "2020-01",
      193.7
     ],
     [
      "2020-02",
      203.3
     ],
     [
      "2020-03",
      247.1
     ],
     [
      "2020-04",
      259.6
     ],
     [
      "2020-05",
      292.0
     ],
     [
      "2020-06",
      320.1
     ],
     [
      "2020-07",
      342.7
     ],
     [
      "2020-08",
      317.3
     ],
     [
      "2020-09",
      294.5
     ],
     [
      "2020-10",
      294.9
     ],
     [
      "2020-11",
      231.4
     ],
     [
      "2020-12",
      220.9
     ],
     [
      "2021-01",
      223.8
     ],
     [
      "2021-02",
      248.3
     ],
     [
      "2021-03",
      243.9
     ],
     [
      "2021-04",
      264.0
     ],
     [
      "2021-05",
      325.6
     ],
     [
      "2021-06",
      340.8
     ],
     [
      "2021-07",
      353.2
     ],
     [
      "2021-08",
      354.9
     ],
     [
      "2021-09",
      331.5
     ],
     [
      "2021-10",
      301.6
     ],
     [
      "2021-11",
      264.2
     ],
     [
      "2021-12",
      257.2
     ],
     [
      "2022-01",
      251.9
     ],
     [
      "2022-02",
      249.4
     ],
     [
      "2022-03",
      271.8
     ],
     [
      "2022-04",
      318.8
     ],
     [
      "2022-05",
      353.3
     ],
     [
      "2022-06",
      367.6
     ],
     [
      "2022-07",
      384.8
     ],
     [
      "2022-08",
      391.6
     ],
     [
      "2022-09",
      357.9
     ],
     [
      "2022-10",
      322.4
     ],
     [
      "2022-11",
      293.5
     ],
     [
      "2022-12",
      266.7
     ],
     [
      "2023-01",
      258.9
     ],
     [
      "2023-02",
      253.2
     ],
     [
      "2023-03",
      315.1
     ],
     [
      "2023-04",
      340.4
     ],
     [
      "2023-05",
      370.4
     ],
     [
      "2023-06",
      417.2
     ],
     [
      "2023-07",
      423.9
     ],
     [
      "2023-08",
      413.7
     ],
     [
      "2023-09",
      397.5
     ],
     [
      "2023-10",
      372.1
     ],
     [
      "2023-11",
      320.0
     ],
     [
      "2023-12",
      302.6
     ],
     [
      "2024-01",
      299.0
     ],
     [
      "2024-02",
      282.7
     ],
     [
      "2024-03",
      318.2
     ],
     [
      "2024-04",
      372.0
     ],
     [
      "2024-05",
      392.2
     ],
     [
      "2024-06",
      437.4
     ],
     [
      "2024-07",
      465.0
     ],
     [
      "2024-08",
      454.4
     ],
     [
      "2024-09",
      422.6
     ],
     [
      "2024-10",
      361.1
     ],
     [
      "2024-11",
      359.7
     ],
     [
      "2024-12",
      314.7
     ],
     [
      "2025-01",
      307.0
     ],
     [
      "2025-02",
      317.7
     ],
     [
      "2025-03",
      330.9
     ],
     [
      "2025-04",
      378.5
     ],
     [
      "2025-05",
      425.9
     ],
     [
      "2025-06",
      488.5
     ],
     [
      "2025-07",
      478.1
     ],
     [
      "2025-08",
      474.3
     ],
     [
      "2025-09",
      444.4
     ],
     [
      "2025-10",
      409.7
     ],
     [
      "2025-11",
      366.6
     ],
     [
      "2025-12",
      333.5
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "time-series-forecast",
  "title": "Time series steps: trend, season and an honest forecast",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "passengers"
    },
    "title": "Passengers"
   },
   {
    "id": "parts",
    "module": "ts.decompose",
    "version": "1.0.0",
    "title": "Trend and season",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "time": "month",
     "value": "passengers",
     "season": 12
    }
   },
   {
    "id": "acf",
    "module": "ts.autocorrelation",
    "version": "1.0.0",
    "title": "Autocorrelation",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "value": "passengers",
     "time": "month",
     "lags": 24
    }
   },
   {
    "id": "fc",
    "module": "ts.forecast",
    "version": "1.0.0",
    "title": "Forecast 24 months",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "time": "month",
     "value": "passengers",
     "method": "holt_winters",
     "horizon": 24,
     "season": 12
    }
   },
   {
    "id": "bt",
    "module": "ts.backtest",
    "version": "1.0.0",
    "title": "Which method wins?",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "time": "month",
     "value": "passengers",
     "methods": [
      "naive",
      "seasonal_naive",
      "drift",
      "holt_winters"
     ],
     "horizon": 6,
     "folds": 8,
     "season": 12
    }
   },
   {
    "id": "year",
    "module": "ts.resample",
    "version": "1.0.0",
    "title": "Per year",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "time": "month",
     "values": [
      "passengers"
     ],
     "to": "year",
     "function": "sum"
    }
   },
   {
    "id": "pd",
    "module": "data.dates",
    "version": "1.0.0",
    "title": "Year and month",
    "inputs": {
     "data": "parts.components"
    },
    "params": {
     "column": "month",
     "parts": [
      "year",
      "month"
     ]
    }
   },
   {
    "id": "pt",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Time in years",
    "inputs": {
     "data": "pd.data"
    },
    "params": {
     "name": "t",
     "expr": "month_year + (month_month - 1) / 12"
    }
   },
   {
    "id": "c_parts",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Line chart",
    "inputs": {
     "data": "pt.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "passengers",
      "trend",
      "seasonal"
     ],
     "type": "line",
     "title": "The series, its trend and its season"
    }
   },
   {
    "id": "fd",
    "module": "data.dates",
    "version": "1.0.0",
    "title": "Forecast year and month",
    "inputs": {
     "data": "fc.forecast"
    },
    "params": {
     "column": "month",
     "parts": [
      "year",
      "month"
     ]
    }
   },
   {
    "id": "ft",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Forecast time in years",
    "inputs": {
     "data": "fd.data"
    },
    "params": {
     "name": "t",
     "expr": "month_year + (month_month - 1) / 12"
    }
   },
   {
    "id": "c_fc",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Band chart",
    "inputs": {
     "data": "ft.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "passengers"
     ],
     "type": "band",
     "low": "lower",
     "high": "upper",
     "title": "Passengers with the forecast and its 95 % interval"
    }
   },
   {
    "id": "c_bt",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Bar chart",
    "inputs": {
     "data": "bt.accuracy"
    },
    "params": {
     "x": "method",
     "primary": [
      "mase"
     ],
     "type": "bar",
     "title": "Backtest: mean absolute scaled error per method (lower is better)"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A time series is not a sample of independent values: this month depends on the last, and on the same month a year ago. Decomposition (STL, Cleveland et al. 1990) splits it into a trend, a season and a remainder; the strength of each says which matters. Autocorrelation of the remainder (with a Ljung–Box test) shows whether a pattern was missed.\n\nA forecast is only worth its interval. Exponential smoothing with trend and season (Holt–Winters) suits this series; but the fairest judge is a backtest: forecast from many past points with only the data known then, and compare the errors with simple methods such as the seasonal naive forecast (the same month last year). A complex method that does not beat the naive one adds nothing (Hyndman & Athanasopoulos 2021).\n\nReferences: Hyndman, R. J., & Athanasopoulos, G. (2021). Forecasting: Principles and Practice (3rd ed.). OTexts, otexts.com/fpp3; Cleveland, R. B., Cleveland, W. S., McRae, J. E., & Terpenning, I. (1990). STL: a seasonal-trend decomposition procedure based on loess. Journal of Official Statistics, 6(1), 3–73; Ljung, G. M., & Box, G. E. P. (1978). On a measure of lack of fit in time series models. Biometrika, 65(2), 297–303\n\nData: Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms.",
  "theory": "A time series is not a sample of independent values: this month depends on the last, and on the same month a year ago. Decomposition (STL, Cleveland et al. 1990) splits it into a trend, a season and a remainder; the strength of each says which matters. Autocorrelation of the remainder (with a Ljung–Box test) shows whether a pattern was missed.\n\nA forecast is only worth its interval. Exponential smoothing with trend and season (Holt–Winters) suits this series; but the fairest judge is a backtest: forecast from many past points with only the data known then, and compare the errors with simple methods such as the seasonal naive forecast (the same month last year). A complex method that does not beat the naive one adds nothing (Hyndman & Athanasopoulos 2021).",
  "references": [
   "Hyndman, R. J., & Athanasopoulos, G. (2021). Forecasting: Principles and Practice (3rd ed.). OTexts, otexts.com/fpp3",
   "Cleveland, R. B., Cleveland, W. S., McRae, J. E., & Terpenning, I. (1990). STL: a seasonal-trend decomposition procedure based on loess. Journal of Official Statistics, 6(1), 3–73",
   "Ljung, G. M., & Box, G. E. P. (1978). On a measure of lack of fit in time series models. Biometrika, 65(2), 297–303"
  ],
  "exercises": [
   "How strong is the season compared with the trend?",
   "In the backtest, by how much does Holt–Winters beat the seasonal naive forecast?",
   "Forecast with the naive method: why is its interval so wide two years out?"
  ],
  "data": "Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Time series steps: trend, season and an honest forecast: a short tour",
   "steps": [
    {
     "title": "Time series steps: trend, season and an honest forecast",
     "text": "Eight years of monthly passengers on a ferry line: a rising trend with a summer peak. The steps split the series into trend, season and noise, test what is left, forecast two years ahead with an interval, and check on the past which method would really have done best.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A time series is not a sample of independent values: this month depends on the last, and on the same month a year ago. Decomposition (STL, Cleveland et al. 1990) splits it into a trend, a season and a remainder; the strength of each says which matters. Autocorrelation of the remainder (with a Ljung–Box test) shows whether a pattern was missed.",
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
      "id": "fc"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How strong is the season compared with the trend?\n2. In the backtest, by how much does Holt–Winters beat the seasonal naive forecast?\n3. Forecast with the naive method: why is its interval so wide two years out?"
    }
   ]
  }
 }
}
