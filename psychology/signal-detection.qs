{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "signal-detection",
 "title": "Signal detection: sensitivity and the criterion",
 "version": 1,
 "field": "psychology",
 "description": "A radiologist looks for tumours on scans. Moving the decision criterion trades misses for false alarms; only a better eye or a better scanner (higher d′) improves both. The model traces the ROC curve. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "Where the radiologist draws the line, and how many people are ill.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "line",
      0.75
     ],
     [
      "ill",
      1
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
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
    "id": "k_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The constants in one row",
    "inputs": {
     "data": "k.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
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
    "id": "pct_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In per cent",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "hits",
     "expr": "100 * hit_rate"
    }
   },
   {
    "id": "pct",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In per cent",
    "inputs": {
     "data": "pct_1.data"
    },
    "params": {
     "name": "alarms",
     "expr": "100 * false_alarm_rate"
    }
   },
   {
    "id": "roc_c",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "By how strict the line is",
    "inputs": {
     "data": "pct.data"
    },
    "params": {
     "by": [
      {
       "column": "criterion"
      }
     ]
    }
   },
   {
    "id": "roc",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "From strict to easy",
    "inputs": {
     "data": "pct.data"
    },
    "params": {
     "by": [
      {
       "column": "alarms"
      }
     ]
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
    "id": "points",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every line with your choice next to it",
    "inputs": {
     "left": "sim.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "points_d",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Distance to your line",
    "inputs": {
     "data": "points.data"
    },
    "params": {
     "name": "apart",
     "expr": "abs(criterion - line)"
    }
   },
   {
    "id": "here",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "At your line",
    "inputs": {
     "data": "points_d.data"
    },
    "params": {
     "order_by": "apart",
     "n": 1,
     "largest": false
    }
   },
   {
    "id": "people_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A thousand people",
    "inputs": {
     "data": "here.data"
    },
    "params": {
     "name": "sick",
     "expr": "10 * ill"
    }
   },
   {
    "id": "people_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A thousand people",
    "inputs": {
     "data": "people_1.data"
    },
    "params": {
     "name": "found",
     "expr": "sick * hit_rate"
    }
   },
   {
    "id": "people_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A thousand people",
    "inputs": {
     "data": "people_2.data"
    },
    "params": {
     "name": "missed",
     "expr": "sick - found"
    }
   },
   {
    "id": "people_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A thousand people",
    "inputs": {
     "data": "people_3.data"
    },
    "params": {
     "name": "scared",
     "expr": "(1000 - sick) * false_alarm_rate"
    }
   },
   {
    "id": "people",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A thousand people",
    "inputs": {
     "data": "people_4.data"
    },
    "params": {
     "name": "true",
     "expr": "found / (found + scared)"
    }
   },
   {
    "id": "at_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last moment",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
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
   },
   {
    "id": "c_alarm",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "False alarms, %",
    "inputs": {
     "data": "roc_c.data"
    },
    "params": {
     "x": "criterion",
     "primary": [
      "alarms"
     ],
     "type": "line",
     "names": [
      {
       "column": "alarms",
       "name": "False alarms, %"
      }
     ],
     "colours": [
      {
       "name": "alarms",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Healthy people with a false alarm, %, by how strict the line is"
    }
   },
   {
    "id": "c_hit",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Ill people found, %",
    "inputs": {
     "data": "roc_c.data"
    },
    "params": {
     "x": "criterion",
     "primary": [
      "hits"
     ],
     "type": "line",
     "names": [
      {
       "column": "hits",
       "name": "Ill people found, %"
      }
     ],
     "colours": [
      {
       "name": "hits",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Ill people found, %, by how strict the line is"
    }
   },
   {
    "id": "c_roc",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Ill people found, %",
    "inputs": {
     "data": "roc.data"
    },
    "params": {
     "x": "alarms",
     "primary": [
      "hits"
     ],
     "type": "line",
     "names": [
      {
       "column": "hits",
       "name": "Ill people found, %"
      }
     ],
     "colours": [
      {
       "name": "hits",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Ill people found, %, by the healthy people who get a false alarm, %"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "line",
    "label": "Where you say 'yes' (higher is stricter)",
    "cell": {
     "data": "choices",
     "row": {
      "name": "line"
     },
     "column": "value"
    },
    "min": -2,
    "max": 3,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.75, exactly between the two hills."
   },
   {
    "id": "d_prime",
    "label": "How well you see the difference (d′)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "d_prime"
     },
     "column": "value"
    },
    "min": 0,
    "max": 4,
    "step": 0.1,
    "unit": "",
    "note": "Start value 1.5. 0 is guessing."
   },
   {
    "id": "ill",
    "label": "People who really have it",
    "cell": {
     "data": "choices",
     "row": {
      "name": "ill"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 50,
    "step": 0.5,
    "unit": "%",
    "note": "Start value 1%, as in screening."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Seeing a tumour that is not there\n\n*This example was made with AI. It is for educational purposes only.*\n\nA radiologist looks at a grey spot. Tumour or not? If they say 'yes' quickly, they miss little but frighten many healthy people. If they are strict, it is the other way round. You cannot get out of that by paying more attention. But you can say exactly how good someone is, apart from how strict they are.\n\n**What you learn here:** that there are two kinds of mistakes, that you exchange one for the other, and what a ROC curve is."
   },
   {
    "type": "chart",
    "step": "c_roc"
   },
   {
    "type": "text",
    "text": "This is the **ROC curve**. Each point is one way of being strict. At the bottom left you never say yes, at the top right always. The better someone can see the difference, the further the curve bulges to the top left."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEvery scan gives the doctor a certain feeling of 'suspicious'. In healthy people it is low on average, in ill people higher, but both vary. The two hills overlap. Whoever is in the overlap cannot be told apart.\n\n- **d′** (d-prime) is the distance between the hills: how well you can see the difference. Here {{k_row.d_prime | decimals 1 | thousands}}.\n- **The line** is where you say 'yes'. That is a choice.\n\nMoving the line exchanges misses for false alarms. Only a better scan or more experience makes d′ larger, and then both get better. The area under the curve sums it up: {{sim.data.area_under_roc | time = last | decimals 2 | thousands}}. That is the chance that an ill person looks more suspicious than a healthy one. 0.5 is guessing."
   },
   {
    "type": "text",
    "text": "## Draw the line\n\nPredict first, then move the sliders.\n\n1. Do not miss more than 5% of the ill people. Where must the line be, and how many healthy people do you frighten?\n2. Look at the last figure: of the people who hear 'yes', how many are really ill? Does that surprise you?\n3. Buy a better scanner: d′ = 3. Put the line halfway again, at 1.5. What happens to both mistakes?\n4. Set d′ to 0. What does the curve look like?"
   },
   {
    "type": "sliders",
    "text": "**Ill people found:** {{here.hit_rate | percent | decimals 0 | thousands}}, with your choices **{{here.hit_rate | choices | percent | decimals 0 | thousands}}**\n\n**Healthy people with a false alarm:** {{here.false_alarm_rate | percent | decimals 0 | thousands}}, with your choices **{{here.false_alarm_rate | choices | percent | decimals 0 | thousands}}**\n\n**Of 1,000 people: ill and missed:** {{people.missed | decimals 1 | thousands}}, with your choices **{{people.missed | choices | decimals 1 | thousands}}**\n\n**Of 1,000 people: healthy and frightened:** {{people.scared | decimals 0 | thousands}}, with your choices **{{people.scared | choices | decimals 0 | thousands}}**\n\n**Of those who hear 'yes', really ill:** {{people.true | percent | decimals 0 | thousands}}, with your choices **{{people.true | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_roc"
   },
   {
    "type": "chart",
    "step": "c_hit"
   },
   {
    "type": "chart",
    "step": "c_alarm"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThere is no best line, only a best line **for a purpose**. If missing is terrible, be easy. If a false alarm is terrible, be strict. And when few people are ill, most alarms are false, even with a good test."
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
    "text": "## Work it out yourself\n\n1. **By hand:** of 50 ill people you find 40, of 200 healthy people you frighten 30. Work out the hit rate and the false alarm rate. *(80% and 15%.)*\n2. **By hand:** of the 70 who heard 'yes', which share is ill? *(40 ÷ 70 = 57%.)*\n3. **Do it:** let someone whisper a word or nothing at all behind a closed door, 40 times. Say yes or no. Then be stricter. What changes?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nBoth hills are equally wide here, and the doctor does not get tired. In reality people change their line without noticing, for example after having missed something."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Green, D. M., & Swets, J. A. (1966). *Signal Detection Theory and Psychophysics*. Wiley.\n\n**The theory**\n\n- Heeger, D. [Signal detection theory](https://www.cns.nyu.edu/~david/courses/perception/lecturenotes/sdt/sdt.html). Lecture notes of New York University, with the example of the radiologist.\n\n**Going further**\n\n- Swets, J. A. (1988). Measuring the accuracy of diagnostic systems. *Science*, 240(4857), 1285–1293."
   }
  ],
  "questions": [
   {
    "question": "Where does this come from?",
    "answer": "From radar in the Second World War. Is that dot an aeroplane or a flock of birds? One operator gave more alarms than another without having better eyes. The theory separates the two."
   },
   {
    "question": "Where else does it hold?",
    "answer": "Spam filters, smoke detectors, judges, customs, and computers that recognise faces. A smoke detector that goes off when you make toast has its line set low, and that is a good thing."
   },
   {
    "question": "Why are so many alarms false in screening?",
    "answer": "Because there are so many more healthy people. Of 10 ill people you find 8; of 990 healthy people a small percentage is already dozens. The medicine examples calculate that out."
   }
  ],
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
