{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "signal-detection",
 "title": "Signal detection: sensitivity and the criterion",
 "version": 1,
 "field": "psychology",
 "description": "A radiologist looks for tumours on scans. Moving the decision criterion trades misses for false alarms; only a better eye or a better scanner (higher d′) improves both. The model traces the ROC curve.",
 "assistant": {
  "main_variable": "hit_rate"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Green, D. M., & Swets, J. A. (1966). Signal Detection Theory and Psychophysics. Wiley",
   "embedded": {
    "columns": [
     "name",
     "kind",
     "equation",
     "inflows",
     "outflows",
     "table",
     "group",
     "units",
     "doc"
    ],
    "rows": [
     [
      "criterion",
      "stock",
      "3",
      "",
      "loosen",
      "",
      "Decision",
      "sd",
      "Decision criterion c (from strict to lenient)"
     ],
     [
      "loosen",
      "flow",
      "1",
      "",
      "",
      "",
      "Decision",
      "sd per step",
      "The criterion moves down one sd per time unit"
     ],
     [
      "hit_rate",
      "aux",
      "normal_cdf(d_prime - criterion)",
      "",
      "",
      "",
      "Rates",
      "",
      "Chance of yes when there is a signal"
     ],
     [
      "false_alarm_rate",
      "aux",
      "normal_cdf(0 - criterion)",
      "",
      "",
      "",
      "Rates",
      "",
      "Chance of yes when there is only noise"
     ],
     [
      "miss_rate",
      "aux",
      "1 - hit_rate",
      "",
      "",
      "",
      "Rates",
      "",
      "Chance of missing a signal"
     ],
     [
      "area_under_roc",
      "aux",
      "normal_cdf(d_prime / 1.4142136)",
      "",
      "",
      "",
      "Rates",
      "",
      "Area under the ROC curve: Φ(d′/√2)"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "d_prime",
      1.5,
      "Sensitivity d′: distance between signal and noise in sd"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed: the normal distribution)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": [
     [
      "normal_cdf",
      -5.0,
      0.0
     ],
     [
      "normal_cdf",
      -4.9,
      0.0
     ],
     [
      "normal_cdf",
      -4.8,
      1e-06
     ],
     [
      "normal_cdf",
      -4.7,
      1e-06
     ],
     [
      "normal_cdf",
      -4.6,
      2e-06
     ],
     [
      "normal_cdf",
      -4.5,
      3e-06
     ],
     [
      "normal_cdf",
      -4.4,
      5e-06
     ],
     [
      "normal_cdf",
      -4.3,
      9e-06
     ],
     [
      "normal_cdf",
      -4.2,
      1.3e-05
     ],
     [
      "normal_cdf",
      -4.1,
      2.1e-05
     ],
     [
      "normal_cdf",
      -4.0,
      3.2e-05
     ],
     [
      "normal_cdf",
      -3.9,
      4.8e-05
     ],
     [
      "normal_cdf",
      -3.8,
      7.2e-05
     ],
     [
      "normal_cdf",
      -3.7,
      0.000108
     ],
     [
      "normal_cdf",
      -3.6,
      0.000159
     ],
     [
      "normal_cdf",
      -3.5,
      0.000233
     ],
     [
      "normal_cdf",
      -3.4,
      0.000337
     ],
     [
      "normal_cdf",
      -3.3,
      0.000483
     ],
     [
      "normal_cdf",
      -3.2,
      0.000687
     ],
     [
      "normal_cdf",
      -3.1,
      0.000968
     ],
     [
      "normal_cdf",
      -3.0,
      0.00135
     ],
     [
      "normal_cdf",
      -2.9,
      0.001866
     ],
     [
      "normal_cdf",
      -2.8,
      0.002555
     ],
     [
      "normal_cdf",
      -2.7,
      0.003467
     ],
     [
      "normal_cdf",
      -2.6,
      0.004661
     ],
     [
      "normal_cdf",
      -2.5,
      0.00621
     ],
     [
      "normal_cdf",
      -2.4,
      0.008198
     ],
     [
      "normal_cdf",
      -2.3,
      0.010724
     ],
     [
      "normal_cdf",
      -2.2,
      0.013903
     ],
     [
      "normal_cdf",
      -2.1,
      0.017864
     ],
     [
      "normal_cdf",
      -2.0,
      0.02275
     ],
     [
      "normal_cdf",
      -1.9,
      0.028717
     ],
     [
      "normal_cdf",
      -1.8,
      0.03593
     ],
     [
      "normal_cdf",
      -1.7,
      0.044565
     ],
     [
      "normal_cdf",
      -1.6,
      0.054799
     ],
     [
      "normal_cdf",
      -1.5,
      0.066807
     ],
     [
      "normal_cdf",
      -1.4,
      0.080757
     ],
     [
      "normal_cdf",
      -1.3,
      0.0968
     ],
     [
      "normal_cdf",
      -1.2,
      0.11507
     ],
     [
      "normal_cdf",
      -1.1,
      0.135666
     ],
     [
      "normal_cdf",
      -1.0,
      0.158655
     ],
     [
      "normal_cdf",
      -0.9,
      0.18406
     ],
     [
      "normal_cdf",
      -0.8,
      0.211855
     ],
     [
      "normal_cdf",
      -0.7,
      0.241964
     ],
     [
      "normal_cdf",
      -0.6,
      0.274253
     ],
     [
      "normal_cdf",
      -0.5,
      0.308538
     ],
     [
      "normal_cdf",
      -0.4,
      0.344578
     ],
     [
      "normal_cdf",
      -0.3,
      0.382089
     ],
     [
      "normal_cdf",
      -0.2,
      0.42074
     ],
     [
      "normal_cdf",
      -0.1,
      0.460172
     ],
     [
      "normal_cdf",
      0.0,
      0.5
     ],
     [
      "normal_cdf",
      0.1,
      0.539828
     ],
     [
      "normal_cdf",
      0.2,
      0.57926
     ],
     [
      "normal_cdf",
      0.3,
      0.617911
     ],
     [
      "normal_cdf",
      0.4,
      0.655422
     ],
     [
      "normal_cdf",
      0.5,
      0.691462
     ],
     [
      "normal_cdf",
      0.6,
      0.725747
     ],
     [
      "normal_cdf",
      0.7,
      0.758036
     ],
     [
      "normal_cdf",
      0.8,
      0.788145
     ],
     [
      "normal_cdf",
      0.9,
      0.81594
     ],
     [
      "normal_cdf",
      1.0,
      0.841345
     ],
     [
      "normal_cdf",
      1.1,
      0.864334
     ],
     [
      "normal_cdf",
      1.2,
      0.88493
     ],
     [
      "normal_cdf",
      1.3,
      0.9032
     ],
     [
      "normal_cdf",
      1.4,
      0.919243
     ],
     [
      "normal_cdf",
      1.5,
      0.933193
     ],
     [
      "normal_cdf",
      1.6,
      0.945201
     ],
     [
      "normal_cdf",
      1.7,
      0.955435
     ],
     [
      "normal_cdf",
      1.8,
      0.96407
     ],
     [
      "normal_cdf",
      1.9,
      0.971283
     ],
     [
      "normal_cdf",
      2.0,
      0.97725
     ],
     [
      "normal_cdf",
      2.1,
      0.982136
     ],
     [
      "normal_cdf",
      2.2,
      0.986097
     ],
     [
      "normal_cdf",
      2.3,
      0.989276
     ],
     [
      "normal_cdf",
      2.4,
      0.991802
     ],
     [
      "normal_cdf",
      2.5,
      0.99379
     ],
     [
      "normal_cdf",
      2.6,
      0.995339
     ],
     [
      "normal_cdf",
      2.7,
      0.996533
     ],
     [
      "normal_cdf",
      2.8,
      0.997445
     ],
     [
      "normal_cdf",
      2.9,
      0.998134
     ],
     [
      "normal_cdf",
      3.0,
      0.99865
     ],
     [
      "normal_cdf",
      3.1,
      0.999032
     ],
     [
      "normal_cdf",
      3.2,
      0.999313
     ],
     [
      "normal_cdf",
      3.3,
      0.999517
     ],
     [
      "normal_cdf",
      3.4,
      0.999663
     ],
     [
      "normal_cdf",
      3.5,
      0.999767
     ],
     [
      "normal_cdf",
      3.6,
      0.999841
     ],
     [
      "normal_cdf",
      3.7,
      0.999892
     ],
     [
      "normal_cdf",
      3.8,
      0.999928
     ],
     [
      "normal_cdf",
      3.9,
      0.999952
     ],
     [
      "normal_cdf",
      4.0,
      0.999968
     ],
     [
      "normal_cdf",
      4.1,
      0.999979
     ],
     [
      "normal_cdf",
      4.2,
      0.999987
     ],
     [
      "normal_cdf",
      4.3,
      0.999991
     ],
     [
      "normal_cdf",
      4.4,
      0.999995
     ],
     [
      "normal_cdf",
      4.5,
      0.999997
     ],
     [
      "normal_cdf",
      4.6,
      0.999998
     ],
     [
      "normal_cdf",
      4.7,
      0.999999
     ],
     [
      "normal_cdf",
      4.8,
      0.999999
     ],
     [
      "normal_cdf",
      4.9,
      1.0
     ],
     [
      "normal_cdf",
      5.0,
      1.0
     ]
    ]
   }
  }
 },
 "variants": {
  "expert": {
   "of": "constants",
   "title": "Expert reader (d′ = 2.5)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "d_prime"
     },
     "column": "value",
     "value": 2.5,
     "was": 1.5
    }
   ]
  },
  "chance": {
   "of": "constants",
   "title": "No sensitivity (d′ = 0)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "d_prime"
     },
     "column": "value",
     "value": 0,
     "was": 1.5
    }
   ]
  }
 },
 "scenarios": {
  "expert": {
   "title": "Expert reader (d′ = 2.5)",
   "variants": [
    "expert"
   ]
  },
  "chance": {
   "title": "No sensitivity (d′ = 0)",
   "variants": [
    "chance"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "signal-detection",
  "title": "Signal detection: sensitivity and the criterion",
  "steps": [
   {
    "id": "eq",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "equations"
    }
   },
   {
    "id": "k",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constants"
    }
   },
   {
    "id": "lk",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "tables"
    }
   },
   {
    "id": "sim",
    "module": "sim.system_dynamics",
    "version": "1.1.0",
    "inputs": {
     "equations": "eq.data",
     "constants": "k.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 0,
     "stop": 5,
     "dt": 0.05,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Hits and false alarms as the criterion loosens",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "hit_rate",
      "false_alarm_rate",
      "area_under_roc"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Signal detection theory (Green & Swets 1966) assumes that noise and signal each give an internal response that is normally distributed; the signal shifts it by d′ standard deviations. The observer says 'yes' above a criterion c. The hit rate is Φ(d′ − c) and the false alarm rate Φ(−c).\n\nMoving c changes the bias, not the sensitivity: plotting hits against false alarms for every c gives the ROC curve, whose area is Φ(d′/√2). Here time runs the criterion from strict to lenient, so the chart shows how hits and false alarms move together. The normal distribution comes from a lookup table.\n\nReferences: Green, D. M., & Swets, J. A. (1966). Signal Detection Theory and Psychophysics. Wiley; Macmillan, N. A., & Creelman, C. D. (2005). Detection Theory: A User's Guide (2nd ed.). Lawrence Erlbaum; Swets, J. A. (1988). Measuring the accuracy of diagnostic systems. Science, 240(4857), 1285–1293\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Signal detection theory (Green & Swets 1966) assumes that noise and signal each give an internal response that is normally distributed; the signal shifts it by d′ standard deviations. The observer says 'yes' above a criterion c. The hit rate is Φ(d′ − c) and the false alarm rate Φ(−c).\n\nMoving c changes the bias, not the sensitivity: plotting hits against false alarms for every c gives the ROC curve, whose area is Φ(d′/√2). Here time runs the criterion from strict to lenient, so the chart shows how hits and false alarms move together. The normal distribution comes from a lookup table.",
  "references": [
   "Green, D. M., & Swets, J. A. (1966). Signal Detection Theory and Psychophysics. Wiley",
   "Macmillan, N. A., & Creelman, C. D. (2005). Detection Theory: A User's Guide (2nd ed.). Lawrence Erlbaum",
   "Swets, J. A. (1988). Measuring the accuracy of diagnostic systems. Science, 240(4857), 1285–1293"
  ],
  "exercises": [
   "At which criterion are misses and false alarms equally likely? What is the hit rate there?",
   "Compare the area under the ROC curve for d′ = 1.5 and 2.5.",
   "With d′ = 0, how do hits and false alarms compare at every criterion?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Signal detection: sensitivity and the criterion: a short tour",
   "steps": [
    {
     "title": "Signal detection: sensitivity and the criterion",
     "text": "A radiologist looks for tumours on scans. Moving the decision criterion trades misses for false alarms; only a better eye or a better scanner (higher d′) improves both. The model traces the ROC curve.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Signal detection theory (Green & Swets 1966) assumes that noise and signal each give an internal response that is normally distributed; the signal shifts it by d′ standard deviations. The observer says 'yes' above a criterion c. The hit rate is Φ(d′ − c) and the false alarm rate Φ(−c).",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "Read the result",
     "text": "The app traces why the main variable moves as it does, back through the equations; it does not guess.",
     "action": "ask",
     "ask": "Why does Chance of yes when there is a signal change like this?",
     "object": {
      "type": "chart",
      "variable": "hit_rate"
     },
     "needs_run": true
    },
    {
     "title": "Compare the scenarios",
     "text": "Running the model runs the base and every scenario. Compare them with the base.",
     "action": "ask",
     "ask": "Compare the scenarios with the base",
     "object": {
      "type": "scenarios"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. At which criterion are misses and false alarms equally likely? What is the hit rate there?\n2. Compare the area under the ROC curve for d′ = 1.5 and 2.5.\n3. With d′ = 0, how do hits and false alarms compare at every criterion?"
    }
   ]
  }
 }
}
