{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "time-series-forecast",
 "title": "Time series steps: trend, season and an honest forecast",
 "version": 1,
 "field": "showcase",
 "description": "Eight years of monthly passengers on a ferry line: a rising trend with a summer peak. The steps split the series into trend, season and noise, test what is left, forecast two years ahead with an interval, and check on the past which method would really have done best. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "Your own forecast.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "growth",
      6
     ],
     [
      "season",
      100
     ],
     [
      "ship",
      500
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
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
    "id": "bt_n",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "In plain words",
    "inputs": {
     "data": "bt.accuracy"
    },
    "params": {
     "column": "method",
     "mapping": [
      {
       "from": "naive",
       "to": "Last month"
      },
      {
       "from": "seasonal_naive",
       "to": "Last year"
      },
      {
       "from": "drift",
       "to": "Straight on"
      },
      {
       "from": "holt_winters",
       "to": "Computer"
      }
     ],
     "into": "way"
    }
   },
   {
    "id": "b_sn",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Same month last year in the test",
    "inputs": {
     "data": "bt.accuracy"
    },
    "params": {
     "where": [
      {
       "column": "method",
       "op": "==",
       "value": "seasonal_naive"
      }
     ]
    }
   },
   {
    "id": "b_hw",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The computer in the test",
    "inputs": {
     "data": "bt.accuracy"
    },
    "params": {
     "where": [
      {
       "column": "method",
       "op": "==",
       "value": "holt_winters"
      }
     ]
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
    "id": "y25",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The year 2025",
    "inputs": {
     "data": "pt.data"
    },
    "params": {
     "where": [
      {
       "column": "month_year",
       "op": "==",
       "value": 2025
      }
     ]
    }
   },
   {
    "id": "last",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The year 2025",
    "inputs": {
     "data": "y25.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "month_month"
      },
      {
       "column": "passengers",
       "rename": "last_year"
      }
     ]
    }
   },
   {
    "id": "avg",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Average of 2025",
    "inputs": {
     "data": "last.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "last_year",
       "name": "level"
      }
     ]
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
    "id": "c_test",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Off by, thousands",
    "inputs": {
     "data": "bt_n.data"
    },
    "params": {
     "x": "way",
     "primary": [
      "mae"
     ],
     "type": "column",
     "names": [
      {
       "column": "mae",
       "name": "Off by, thousands"
      }
     ],
     "colours": [
      {
       "name": "mae",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Tested on the past: how far off on average, thousands"
    }
   },
   {
    "id": "c_season",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Season",
    "inputs": {
     "data": "pt.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "seasonal"
     ],
     "type": "line",
     "names": [
      {
       "column": "seasonal",
       "name": "Season"
      }
     ],
     "colours": [
      {
       "name": "seasonal",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "The season: above or below the trend, thousands"
    }
   },
   {
    "id": "c_trend",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Trend",
    "inputs": {
     "data": "pt.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "trend"
     ],
     "type": "line",
     "names": [
      {
       "column": "trend",
       "name": "Trend"
      }
     ],
     "colours": [
      {
       "name": "trend",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "The trend: without the season"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Passengers, thousands",
    "inputs": {
     "data": "pt.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "passengers"
     ],
     "type": "line",
     "names": [
      {
       "column": "passengers",
       "name": "Passengers, thousands"
      }
     ],
     "colours": [
      {
       "name": "passengers",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Passengers per month, thousands"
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
    "id": "next",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The forecast of the computer",
    "inputs": {
     "data": "ft.data"
    },
    "params": {
     "where": [
      {
       "column": "kind",
       "op": "==",
       "value": "forecast"
      }
     ]
    }
   },
   {
    "id": "c_comp",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The computer",
    "inputs": {
     "data": "next.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "passengers"
     ],
     "type": "band",
     "names": [
      {
       "column": "passengers",
       "name": "The computer"
      }
     ],
     "colours": [
      {
       "name": "passengers",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "The forecast of the computer, with the margin",
     "low": "lower",
     "high": "upper"
    }
   },
   {
    "id": "next_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to 2025",
    "inputs": {
     "left": "next.data",
     "right": "last.data"
    },
    "params": {
     "on": [
      "month_month"
     ],
     "how": "left"
    }
   },
   {
    "id": "next_a",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to the average",
    "inputs": {
     "left": "next_j.data",
     "right": "avg.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices, in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "next_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "next_a.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your forecast",
    "inputs": {
     "data": "next_c.data"
    },
    "params": {
     "name": "yours",
     "expr": "(level + season / 100 * (last_year - level)) * exp((month_year - 2025) * log(1 + growth / 100))"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your forecast",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "gap",
     "expr": "abs(yours - passengers)"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your forecast",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "full",
     "expr": "1 if yours > ship else 0"
    }
   },
   {
    "id": "own_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your forecast",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "july_y",
     "expr": "yours if month_year == 2027 and month_month == 7 else 0 / 0"
    }
   },
   {
    "id": "own_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your forecast",
    "inputs": {
     "data": "own_4.data"
    },
    "params": {
     "name": "july_c",
     "expr": "passengers if month_year == 2027 and month_month == 7 else 0 / 0"
    }
   },
   {
    "id": "own_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your forecast",
    "inputs": {
     "data": "own_5.data"
    },
    "params": {
     "name": "low_7",
     "expr": "lower if month_year == 2027 and month_month == 7 else 0 / 0"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your forecast",
    "inputs": {
     "data": "own_6.data"
    },
    "params": {
     "name": "high_7",
     "expr": "upper if month_year == 2027 and month_month == 7 else 0 / 0"
    }
   },
   {
    "id": "c_yours",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Your forecast",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "yours"
     ],
     "type": "line",
     "names": [
      {
       "column": "yours",
       "name": "Your forecast"
      }
     ],
     "colours": [
      {
       "name": "yours",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Your forecast, thousands of passengers"
    }
   },
   {
    "id": "sum_c",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Months above the size of the ship",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "full",
       "name": "full"
      }
     ]
    }
   },
   {
    "id": "sum_b",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "July 2027",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "july_y",
       "name": "yours"
      },
      {
       "fn": "max",
       "column": "july_c",
       "name": "computer"
      },
      {
       "fn": "max",
       "column": "low_7",
       "name": "low"
      },
      {
       "fn": "max",
       "column": "high_7",
       "name": "high"
      }
     ]
    }
   },
   {
    "id": "sum_a",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "On average",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "gap",
       "name": "gap"
      }
     ]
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "growth",
    "label": "Growth per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "growth"
     },
     "column": "value"
    },
    "min": -10,
    "max": 20,
    "step": 0.5,
    "unit": "%",
    "note": "Start value 6: about as much as last year."
   },
   {
    "id": "season",
    "label": "Strength of the season, compared with 2025",
    "cell": {
     "data": "choices",
     "row": {
      "name": "season"
     },
     "column": "value"
    },
    "min": 0,
    "max": 200,
    "step": 5,
    "unit": "%",
    "note": "Start value 100: just like 2025. At 0 every month is the same."
   },
   {
    "id": "ship",
    "label": "The ships can take, per month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "ship"
     },
     "column": "value"
    },
    "min": 300,
    "max": 800,
    "step": 10,
    "unit": "thousand",
    "note": "Start value 500."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How full will the ferry be?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA ferry company wants to know how many passengers to expect in two years, because a new ship takes that long to build. It has eight years of monthly figures. Can you do better than 'the same as last year'?\n\n**What you learn here:** how to take a series apart into trend and season, and how to find out whether a forecast is any good."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "Two things catch the eye: more passengers every year, and a peak every summer."
   },
   {
    "type": "chart",
    "step": "c_trend"
   },
   {
    "type": "chart",
    "step": "c_season"
   },
   {
    "type": "text",
    "text": "The computer takes them apart. The trend rises almost in a straight line. And the summers are getting ever busier compared with the winters."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n**A forecast in three layers.** Passengers = trend + season + chance. The computer uses the method of *Holt and Winters*. After every month it adjusts its estimate of level, growth and season a little, and recent months count most. Then it draws that line on.\n\n**Is it any good?** Do not ask how well it fits the past, but let it predict the past. Pretend it is 2024, make a forecast, and compare it with what really happened. Do this eight times. That is called a *backtest*. The result is further down."
   },
   {
    "type": "text",
    "text": "## Beat the computer\n\nPredict first, then move the sliders.\n\n1. Switch the season off. What happens to your forecast for July, and what would go wrong at the quay?\n2. Set the growth so that your forecast is as close as possible to that of the computer. Does it expect more or less growth than last year?\n3. In how many months are the ships too small? How large must they be to manage every month?"
   },
   {
    "type": "sliders",
    "text": "**Your forecast for July 2027:** {{sum_b.yours | decimals 0 | thousands}} thousand, with your choices **{{sum_b.yours | choices | decimals 0 | thousands}} thousand**\n\n**The computer says:** {{sum_b.computer | decimals 0 | thousands}} thousand, and between {{sum_b.low | decimals 0 | thousands}} and {{sum_b.high | decimals 0 | thousands}}\n\n**You and the computer differ on average by:** {{sum_a.gap | decimals 0 | thousands}} thousand, with your choices **{{sum_a.gap | choices | decimals 0 | thousands}} thousand**\n\n**Months in which the ships are too small:** {{sum_c.full | decimals 0 | thousands}} of 24, with your choices **{{sum_c.full | choices | decimals 0 | thousands}} of 24**"
   },
   {
    "type": "chart",
    "step": "c_yours"
   },
   {
    "type": "chart",
    "step": "c_comp"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWhoever forgets the season is badly off in July and in January. The computer expects the growth to level off a little, because growth seldom goes on for ever. And the further ahead, the wider the margin. A forecast without a margin is half a forecast."
   },
   {
    "type": "chart",
    "step": "c_test"
   },
   {
    "type": "text",
    "text": "In the test the computer was off by {{b_hw.mae | decimals 0 | thousands}} thousand on average, and 'the same as last year' by {{b_sn.mae | decimals 0 | thousands}} thousand. So the effort pays off. A method that does not beat such a simple rule can go in the bin."
   },
   {
    "type": "text",
    "text": "## Questions\n\nThink of your own answer first. Then open the question."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Work it out yourself\n\n1. **By hand:** 400 passengers, 6% growth a year. How many after two years? *(449.)*\n2. **By hand:** last July 480, last January 310, and next year 5% more. What does 'last year plus 5%' give? *(504 and 326.)*\n3. **Do it:** predict the temperature at noon for the next five days, and write down 'the same as today' as well. Who wins?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe ferry is made up. The method looks at nothing but its own past: no ticket prices, no weather, no holidays. The margin assumes that the future behaves like the past."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Made-up passenger figures.\n\n**The theory**\n\n- Hyndman, R. J., & Athanasopoulos, G. (2021). [Forecasting: Principles and Practice](https://otexts.com/fpp3/). Chapter 8 is about this method. Free.\n- Cleveland, R. B., et al. (1990). STL: a seasonal-trend decomposition procedure based on loess. *Journal of Official Statistics*, 6(1), 3–73.\n\n**Going further**\n\n- The example 'Comparing apples with apples': how to take the season out of a series."
   }
  ],
  "questions": [
   {
    "question": "What can this method not see coming?",
    "answer": "Anything that is not in the past: a bridge next to the ferry, a strike, a pandemic. In 2020 all travel forecasts were wrong at once."
   },
   {
    "question": "Why eight tests and not one?",
    "answer": "One test can go well by chance. Over eight starting points you see what a method does on average."
   },
   {
    "question": "How much data do you need?",
    "answer": "For a season of twelve months at least two full years, and preferably five. Otherwise you cannot tell a season from chance."
   }
  ],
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
 },
 "assistant": {
  "main_result": "ft.data"
 }
}
