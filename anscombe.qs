{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "anscombe",
 "title": "Anscombe's quartet",
 "version": 1,
 "assistant": {
  "main_result": "means.data"
 },
 "data": {
  "quartet": {
   "title": "Anscombe's quartet",
   "description": "Four sets of eleven (x, y) points with the same means, variances, correlation and regression line, but very different shapes. Columns: set (I–IV), x, y.",
   "attribution": "Anscombe, F. J. (1973). Graphs in statistical analysis. The American Statistician, 27(1), 17–21, table 1.",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "set",
     "x",
     "y"
    ],
    "rows": [
     [
      "I",
      10.0,
      8.04
     ],
     [
      "I",
      8.0,
      6.95
     ],
     [
      "I",
      13.0,
      7.58
     ],
     [
      "I",
      9.0,
      8.81
     ],
     [
      "I",
      11.0,
      8.33
     ],
     [
      "I",
      14.0,
      9.96
     ],
     [
      "I",
      6.0,
      7.24
     ],
     [
      "I",
      4.0,
      4.26
     ],
     [
      "I",
      12.0,
      10.84
     ],
     [
      "I",
      7.0,
      4.82
     ],
     [
      "I",
      5.0,
      5.68
     ],
     [
      "II",
      10.0,
      9.14
     ],
     [
      "II",
      8.0,
      8.14
     ],
     [
      "II",
      13.0,
      8.74
     ],
     [
      "II",
      9.0,
      8.77
     ],
     [
      "II",
      11.0,
      9.26
     ],
     [
      "II",
      14.0,
      8.1
     ],
     [
      "II",
      6.0,
      6.13
     ],
     [
      "II",
      4.0,
      3.1
     ],
     [
      "II",
      12.0,
      9.13
     ],
     [
      "II",
      7.0,
      7.26
     ],
     [
      "II",
      5.0,
      4.74
     ],
     [
      "III",
      10.0,
      7.46
     ],
     [
      "III",
      8.0,
      6.77
     ],
     [
      "III",
      13.0,
      12.74
     ],
     [
      "III",
      9.0,
      7.11
     ],
     [
      "III",
      11.0,
      7.81
     ],
     [
      "III",
      14.0,
      8.84
     ],
     [
      "III",
      6.0,
      6.08
     ],
     [
      "III",
      4.0,
      5.39
     ],
     [
      "III",
      12.0,
      8.15
     ],
     [
      "III",
      7.0,
      6.42
     ],
     [
      "III",
      5.0,
      5.73
     ],
     [
      "IV",
      8.0,
      6.58
     ],
     [
      "IV",
      8.0,
      5.76
     ],
     [
      "IV",
      8.0,
      7.71
     ],
     [
      "IV",
      8.0,
      8.84
     ],
     [
      "IV",
      8.0,
      8.47
     ],
     [
      "IV",
      8.0,
      7.04
     ],
     [
      "IV",
      8.0,
      5.25
     ],
     [
      "IV",
      19.0,
      12.5
     ],
     [
      "IV",
      8.0,
      5.56
     ],
     [
      "IV",
      8.0,
      7.91
     ],
     [
      "IV",
      8.0,
      6.89
     ]
    ]
   }
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "anscombe",
  "title": "Same statistics, different data",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "quartet"
    }
   },
   {
    "id": "means",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "group_by": [
      "set"
     ],
     "aggregates": [
      {
       "fn": "mean",
       "column": "x",
       "name": "mean_x"
      },
      {
       "fn": "mean",
       "column": "y",
       "name": "mean_y"
      },
      {
       "fn": "std",
       "column": "y",
       "name": "sd_y"
      },
      {
       "fn": "count",
       "name": "n"
      }
     ]
    },
    "title": "Mean and spread per set"
   },
   {
    "id": "set_i",
    "module": "data.filter",
    "version": "1.0.1",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "where": [
      {
       "column": "set",
       "op": "==",
       "value": "I"
      }
     ]
    },
    "title": "Set I"
   },
   {
    "id": "fit_i",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "inputs": {
     "data": "set_i.data"
    },
    "params": {
     "dependent": "y",
     "predictors": [
      "x"
     ]
    },
    "title": "Line through set I"
   },
   {
    "id": "r_i",
    "module": "stats.correlation",
    "version": "1.0.0",
    "inputs": {
     "data": "set_i.data"
    },
    "params": {
     "columns": [
      "x",
      "y"
     ]
    },
    "title": "Correlation in set I"
   },
   {
    "id": "set_ii",
    "module": "data.filter",
    "version": "1.0.1",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "where": [
      {
       "column": "set",
       "op": "==",
       "value": "II"
      }
     ]
    },
    "title": "Set II"
   },
   {
    "id": "fit_ii",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "inputs": {
     "data": "set_ii.data"
    },
    "params": {
     "dependent": "y",
     "predictors": [
      "x"
     ]
    },
    "title": "Line through set II"
   },
   {
    "id": "r_ii",
    "module": "stats.correlation",
    "version": "1.0.0",
    "inputs": {
     "data": "set_ii.data"
    },
    "params": {
     "columns": [
      "x",
      "y"
     ]
    },
    "title": "Correlation in set II"
   },
   {
    "id": "set_iii",
    "module": "data.filter",
    "version": "1.0.1",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "where": [
      {
       "column": "set",
       "op": "==",
       "value": "III"
      }
     ]
    },
    "title": "Set III"
   },
   {
    "id": "fit_iii",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "inputs": {
     "data": "set_iii.data"
    },
    "params": {
     "dependent": "y",
     "predictors": [
      "x"
     ]
    },
    "title": "Line through set III"
   },
   {
    "id": "r_iii",
    "module": "stats.correlation",
    "version": "1.0.0",
    "inputs": {
     "data": "set_iii.data"
    },
    "params": {
     "columns": [
      "x",
      "y"
     ]
    },
    "title": "Correlation in set III"
   },
   {
    "id": "set_iv",
    "module": "data.filter",
    "version": "1.0.1",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "where": [
      {
       "column": "set",
       "op": "==",
       "value": "IV"
      }
     ]
    },
    "title": "Set IV"
   },
   {
    "id": "fit_iv",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "inputs": {
     "data": "set_iv.data"
    },
    "params": {
     "dependent": "y",
     "predictors": [
      "x"
     ]
    },
    "title": "Line through set IV"
   },
   {
    "id": "r_iv",
    "module": "stats.correlation",
    "version": "1.0.0",
    "inputs": {
     "data": "set_iv.data"
    },
    "params": {
     "columns": [
      "x",
      "y"
     ]
    },
    "title": "Correlation in set IV"
   },
   {
    "id": "look",
    "module": "viz.distribution",
    "version": "1.0.0",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "column": "y",
     "type": "box",
     "group_by": "set"
    },
    "title": "Look at the data"
   }
  ]
 },
 "provenance": {
  "notes": "Phase 1 example (STEP_CATALOGUE §9.8). The four sets give the same mean, sd, correlation and line, yet set II is a curve, set III a line with one outlier and set IV one point far away: always look at the data."
 }
}
