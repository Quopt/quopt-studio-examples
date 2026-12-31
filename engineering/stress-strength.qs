{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "stress-strength",
 "title": "Structural reliability: load against strength",
 "version": 1,
 "field": "engineering",
 "description": "A beam fails when the load exceeds its strength. Both vary from case to case. The model draws 500 beams and loads and counts how often the load wins: the probability of failure. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "failure"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Ang, A. H.-S., & Tang, W. H. (2007). Probability Concepts in Engineering (2nd ed.), ch. 6. Wiley",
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
      "checked",
      "stock",
      "0",
      "check",
      "",
      "",
      "Check",
      "beams",
      "Beams checked (one per run)"
     ],
     [
      "check",
      "flow",
      "1",
      "",
      "",
      "",
      "Check",
      "beams/run",
      "One beam per run"
     ],
     [
      "margin",
      "aux",
      "strength - load",
      "",
      "",
      "",
      "Check",
      "kN",
      "Safety margin: strength minus load"
     ],
     [
      "failure",
      "aux",
      "IF load > strength THEN 1 ELSE 0",
      "",
      "",
      "",
      "Check",
      "",
      "1 when the beam fails"
     ],
     [
      "reliability_index",
      "aux",
      "(mean_strength - mean_load) / SQRT(sd_strength ^ 2 + sd_load ^ 2)",
      "",
      "",
      "",
      "Check",
      "",
      "β: mean margin in standard deviations"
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
      "load",
      100,
      "Load on the beam (kN), drawn per run"
     ],
     [
      "strength",
      150,
      "Strength of the beam (kN), drawn per run"
     ],
     [
      "mean_load",
      100,
      "Mean load (kN)"
     ],
     [
      "sd_load",
      20,
      "Spread of the load (kN)"
     ],
     [
      "mean_strength",
      150,
      "Mean strength (kN)"
     ],
     [
      "sd_strength",
      15,
      "Spread of the strength (kN)"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": []
   }
  },
  "newtons": {
   "title": "Forces",
   "description": "The values of kn along the curve. One row per value.",
   "embedded": {
    "columns": [
     "kn"
    ],
    "rows": [
     [
      0
     ],
     [
      3
     ],
     [
      6
     ],
     [
      9
     ],
     [
      12
     ],
     [
      15
     ],
     [
      18
     ],
     [
      21
     ],
     [
      24
     ],
     [
      27
     ],
     [
      30
     ],
     [
      33
     ],
     [
      36
     ],
     [
      39
     ],
     [
      42
     ],
     [
      45
     ],
     [
      48
     ],
     [
      51
     ],
     [
      54
     ],
     [
      57
     ],
     [
      60
     ],
     [
      63
     ],
     [
      66
     ],
     [
      69
     ],
     [
      72
     ],
     [
      75
     ],
     [
      78
     ],
     [
      81
     ],
     [
      84
     ],
     [
      87
     ],
     [
      90
     ],
     [
      93
     ],
     [
      96
     ],
     [
      99
     ],
     [
      102
     ],
     [
      105
     ],
     [
      108
     ],
     [
      111
     ],
     [
      114
     ],
     [
      117
     ],
     [
      120
     ],
     [
      123
     ],
     [
      126
     ],
     [
      129
     ],
     [
      132
     ],
     [
      135
     ],
     [
      138
     ],
     [
      141
     ],
     [
      144
     ],
     [
      147
     ],
     [
      150
     ],
     [
      153
     ],
     [
      156
     ],
     [
      159
     ],
     [
      162
     ],
     [
      165
     ],
     [
      168
     ],
     [
      171
     ],
     [
      174
     ],
     [
      177
     ],
     [
      180
     ],
     [
      183
     ],
     [
      186
     ],
     [
      189
     ],
     [
      192
     ],
     [
      195
     ],
     [
      198
     ],
     [
      201
     ],
     [
      204
     ],
     [
      207
     ],
     [
      210
     ],
     [
      213
     ],
     [
      216
     ],
     [
      219
     ],
     [
      222
     ],
     [
      225
     ],
     [
      228
     ],
     [
      231
     ],
     [
      234
     ],
     [
      237
     ],
     [
      240
     ],
     [
      243
     ],
     [
      246
     ],
     [
      249
     ],
     [
      252
     ],
     [
      255
     ],
     [
      258
     ],
     [
      261
     ],
     [
      264
     ],
     [
      267
     ],
     [
      270
     ],
     [
      273
     ],
     [
      276
     ],
     [
      279
     ],
     [
      282
     ],
     [
      285
     ],
     [
      288
     ],
     [
      291
     ],
     [
      294
     ],
     [
      297
     ],
     [
      300
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "classes": {
   "title": "Classes of the margin",
   "description": "The values of bin along the curve. One row per value.",
   "embedded": {
    "columns": [
     "bin"
    ],
    "rows": [
     [
      -60
     ],
     [
      -50
     ],
     [
      -40
     ],
     [
      -30
     ],
     [
      -20
     ],
     [
      -10
     ],
     [
      0
     ],
     [
      10
     ],
     [
      20
     ],
     [
      30
     ],
     [
      40
     ],
     [
      50
     ],
     [
      60
     ],
     [
      70
     ],
     [
      80
     ],
     [
      90
     ],
     [
      100
     ],
     [
      110
     ],
     [
      120
     ],
     [
      130
     ],
     [
      140
     ],
     [
      150
     ],
     [
      160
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
  "id": "stress-strength",
  "title": "Structural reliability: load against strength",
  "steps": [
   {
    "id": "classes",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Classes of the margin",
    "params": {
     "data": "classes"
    }
   },
   {
    "id": "newtons",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Forces",
    "params": {
     "data": "newtons"
    }
   },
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
    "id": "formula_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "By the formula",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "factor",
     "expr": "mean_strength / mean_load"
    }
   },
   {
    "id": "formula_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "By the formula",
    "inputs": {
     "data": "formula_1.data"
    },
    "params": {
     "name": "beta",
     "expr": "(mean_strength - mean_load) / sqrt(sd_strength ** 2 + sd_load ** 2)"
    }
   },
   {
    "id": "formula_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "By the formula",
    "inputs": {
     "data": "formula_2.data"
    },
    "params": {
     "name": "t_help",
     "expr": "1 / (1 + 0.2316419 * abs(beta))"
    }
   },
   {
    "id": "formula_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "By the formula",
    "inputs": {
     "data": "formula_3.data"
    },
    "params": {
     "name": "tail",
     "expr": "0.39894228 * exp(-beta * beta / 2) * t_help * (0.31938153 + t_help * (-0.356563782 + t_help * (1.781477937 + t_help * (-1.821255978 + t_help * 1.330274429))))"
    }
   },
   {
    "id": "formula",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "By the formula",
    "inputs": {
     "data": "formula_4.data"
    },
    "params": {
     "name": "chance",
     "expr": "tail if beta >= 0 else 1 - tail"
    }
   },
   {
    "id": "newtons_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Forces, with the constants",
    "inputs": {
     "left": "newtons.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "bells_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The two hills",
    "inputs": {
     "data": "newtons_k.data"
    },
    "params": {
     "name": "load_share",
     "expr": "0.39894228 / sd_load * exp(-((kn - mean_load) / sd_load) ** 2 / 2) * 100"
    }
   },
   {
    "id": "bells",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The two hills",
    "inputs": {
     "data": "bells_1.data"
    },
    "params": {
     "name": "strength_share",
     "expr": "0.39894228 / sd_strength * exp(-((kn - mean_strength) / sd_strength) ** 2 / 2) * 100"
    }
   },
   {
    "id": "c_bells",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Load and strength",
    "inputs": {
     "data": "bells.data"
    },
    "params": {
     "x": "kn",
     "primary": [
      "load_share",
      "strength_share"
     ],
     "type": "lines",
     "names": [
      {
       "column": "load_share",
       "name": "Load"
      },
      {
       "column": "strength_share",
       "name": "Strength"
      }
     ],
     "colours": [
      {
       "name": "load_share",
       "colour": "orange"
      },
      {
       "name": "strength_share",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "How often each force occurs, % per kN (to the right: kN)"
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
     "stop": 1,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "One beam",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "margin",
      "failure"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "500 beams: how often does the load win?",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "load",
       "distribution": "normal",
       "mean": 100,
       "sd": 20
      },
      {
       "name": "strength",
       "distribution": "normal",
       "mean": 150,
       "sd": 15
      }
     ],
     "runs": 500,
     "sampling": "random",
     "seed": 1,
     "outputs": [
      "failure",
      "margin"
     ],
     "confidence": 0.95
    }
   },
   {
    "id": "draws_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every beam with your numbers",
    "inputs": {
     "left": "mc.draws",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "beams_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every beam with your averages and spreads",
    "inputs": {
     "data": "draws_k.data"
    },
    "params": {
     "name": "my_load",
     "expr": "mean_load + (load - 100) / 20 * sd_load"
    }
   },
   {
    "id": "beams_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every beam with your averages and spreads",
    "inputs": {
     "data": "beams_1.data"
    },
    "params": {
     "name": "my_strength",
     "expr": "mean_strength + (strength - 150) / 15 * sd_strength"
    }
   },
   {
    "id": "beams_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every beam with your averages and spreads",
    "inputs": {
     "data": "beams_2.data"
    },
    "params": {
     "name": "margin",
     "expr": "my_strength - my_load"
    }
   },
   {
    "id": "beams_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every beam with your averages and spreads",
    "inputs": {
     "data": "beams_3.data"
    },
    "params": {
     "name": "broken",
     "expr": "1 if margin < 0 else 0"
    }
   },
   {
    "id": "beams",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every beam with your averages and spreads",
    "inputs": {
     "data": "beams_4.data"
    },
    "params": {
     "name": "bin",
     "expr": "floor(margin / 10) * 10"
    }
   },
   {
    "id": "hist",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Beams per margin",
    "inputs": {
     "data": "beams.data"
    },
    "params": {
     "group_by": [
      "bin"
     ],
     "aggregates": [
      {
       "fn": "count",
       "column": "run",
       "name": "beams"
      }
     ]
    }
   },
   {
    "id": "hist_all",
    "module": "data.join",
    "version": "1.0.0",
    "title": "All classes, also the empty ones",
    "inputs": {
     "left": "classes.data",
     "right": "hist.data"
    },
    "params": {
     "on": [
      "bin"
     ],
     "how": "left"
    }
   },
   {
    "id": "hist_order",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order",
    "inputs": {
     "data": "hist_all.data"
    },
    "params": {
     "by": [
      {
       "column": "bin"
      }
     ]
    }
   },
   {
    "id": "hist_sorted",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Empty classes count as zero",
    "inputs": {
     "data": "hist_order.data"
    },
    "params": {
     "name": "beams",
     "expr": "coalesce(beams, 0)"
    }
   },
   {
    "id": "c_hist",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Beams per margin",
    "inputs": {
     "data": "hist_sorted.data"
    },
    "params": {
     "x": "bin",
     "primary": [
      "beams"
     ],
     "type": "bar",
     "names": [
      {
       "column": "beams",
       "name": "Beams"
      }
     ],
     "colours": [
      {
       "name": "beams",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Beams per margin, in classes of 10 kN. Below zero they break"
    }
   },
   {
    "id": "count",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "How many break",
    "inputs": {
     "data": "beams.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "broken",
       "name": "broken"
      },
      {
       "fn": "mean",
       "column": "broken",
       "name": "share"
      },
      {
       "fn": "mean",
       "column": "margin",
       "name": "margin"
      }
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In stress-strength interference both the load L and the resistance R are random. Failure happens when L > R. With normal distributions the safety margin M = R − L is normal too, with mean μ_R − μ_L and standard deviation √(σ_R² + σ_L²). The reliability index β = mean/sd gives the probability of failure Φ(−β).\n\nA safety factor (mean strength over mean load) alone says little: with much spread a factor of 1.5 can still fail often. Monte Carlo simulation answers the question for any distribution: draw, compare, count. The step Monte Carlo varies the two constants of this one-line model.\n\nReferences: Ang, A. H.-S., & Tang, W. H. (2007). Probability Concepts in Engineering (2nd ed.), ch. 6. Wiley; Melchers, R. E., & Beck, A. T. (2018). Structural Reliability Analysis and Prediction (3rd ed.), ch. 1. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "In stress-strength interference both the load L and the resistance R are random. Failure happens when L > R. With normal distributions the safety margin M = R − L is normal too, with mean μ_R − μ_L and standard deviation √(σ_R² + σ_L²). The reliability index β = mean/sd gives the probability of failure Φ(−β).\n\nA safety factor (mean strength over mean load) alone says little: with much spread a factor of 1.5 can still fail often. Monte Carlo simulation answers the question for any distribution: draw, compare, count. The step Monte Carlo varies the two constants of this one-line model.",
  "references": [
   "Ang, A. H.-S., & Tang, W. H. (2007). Probability Concepts in Engineering (2nd ed.), ch. 6. Wiley",
   "Melchers, R. E., & Beck, A. T. (2018). Structural Reliability Analysis and Prediction (3rd ed.), ch. 1. Wiley"
  ],
  "exercises": [
   "The reliability index is 2. The normal table gives Φ(−2) = 2.3 %. Does the share of failures in the summary match?",
   "Halve the spread of the strength (better quality control) in the Monte Carlo step. How much safer is the beam?",
   "The safety factor is 1.5. Find a spread of the load at which one beam in ten fails."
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
    "id": "mean_strength",
    "label": "Average strength",
    "cell": {
     "data": "constants",
     "row": {
      "name": "mean_strength"
     },
     "column": "value"
    },
    "min": 100,
    "max": 250,
    "step": 5,
    "unit": "kN",
    "note": "A heavier beam. That costs money."
   },
   {
    "id": "sd_strength",
    "label": "Spread of the strength",
    "cell": {
     "data": "constants",
     "row": {
      "name": "sd_strength"
     },
     "column": "value"
    },
    "min": 2,
    "max": 40,
    "step": 1,
    "unit": "kN",
    "note": "Better quality control makes it smaller."
   },
   {
    "id": "mean_load",
    "label": "Average load",
    "cell": {
     "data": "constants",
     "row": {
      "name": "mean_load"
     },
     "column": "value"
    },
    "min": 50,
    "max": 150,
    "step": 5,
    "unit": "kN",
    "note": "Start value 100."
   },
   {
    "id": "sd_load",
    "label": "Spread of the load",
    "cell": {
     "data": "constants",
     "row": {
      "name": "sd_load"
     },
     "column": "value"
    },
    "min": 2,
    "max": 50,
    "step": 1,
    "unit": "kN",
    "note": "Wind and snow vary more than the weight of a floor."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How strong is strong enough?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA beam can carry {{k_row.mean_strength | decimals 0 | thousands}} kN on average. The load is {{k_row.mean_load | decimals 0 | thousands}} kN on average. One and a half times as strong as needed: that should be safe. Yet about one beam in fifty breaks here. How is that possible?\n\n**What you learn here:** why an average does not tell you whether something is safe, what a safety margin is, and how you count your way to a chance."
   },
   {
    "type": "chart",
    "step": "c_bells"
   },
   {
    "type": "text",
    "text": "The two hills overlap a little. There you find a weak beam under a heavy load. That is where it breaks."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nNo two beams are the same, and no two loads either. So the model does not work with one beam but with {{mc.summary.runs | variable = failure | time = 1 | decimals 0 | thousands}}. Each time it draws a load and a strength at random and looks which one is larger. It is like throwing dice, only with a computer. This is called a **Monte Carlo simulation**.\n\n**margin = strength − load.** Below zero the beam breaks.\n\nFor two bell curves there is a formula as well. The **reliability index β** says how many times the spread fits in the average margin. Here it is {{formula.beta | decimals 1 | thousands}}. The formula then gives a chance of {{formula.chance | percent | decimals 1 | thousands}}, and counting gives {{count.share | percent | decimals 1 | thousands}}."
   },
   {
    "type": "text",
    "text": "## You are the engineer\n\nPredict first, then move the sliders.\n\n1. Keep the averages but double both spreads, to 40 and 30. How many break now? The safety factor is still 1.5.\n2. You may do one thing: 10 kN more strength, or half the spread of the strength. Which one helps more? And half the spread of the load?\n3. How strong must the beam be for fewer than 1 in 1,000 to break?"
   },
   {
    "type": "sliders",
    "text": "**Safety factor (strength ÷ load):** {{formula.factor | decimals 2 | thousands}}, with your choices **{{formula.factor | choices | decimals 2 | thousands}}**\n\n**Broken, out of 500:** {{count.broken | decimals 0 | thousands}}, with your choices **{{count.broken | choices | decimals 0 | thousands}}**\n\n**Chance to break, by the formula:** {{formula.chance | percent | decimals 2 | thousands}}, with your choices **{{formula.chance | choices | percent | decimals 2 | thousands}}**\n\n**Reliability index β:** {{formula.beta | decimals 2 | thousands}}, with your choices **{{formula.beta | choices | decimals 2 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_bells"
   },
   {
    "type": "chart",
    "step": "c_hist"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe same safety factor can be safe or dangerous. It depends on the spread. That is why building regulations do not use averages. They use a strength that 95% of the beams reach, and a load that is rarely exceeded."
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
    "text": "## Work it out yourself\n\n1. **By hand:** β = (150 − 100) ÷ √(15² + 20²). *(50 ÷ 25 = 2.)*\n2. **By hand:** you want β = 3. How large must the average strength be? *(100 + 3 × 25 = 175 kN.)*\n3. **Do it:** throw two dice for the strength and one for the load. How often is the load larger? Try it 36 times, then work it out."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe load comes once here. Real structures are loaded thousands of times and get tired. Bell curves also underestimate the extremes: a storm that comes once in a hundred years does not fit in this curve. When you move a slider, the model uses the same 500 draws again, stretched to your numbers, so that you see your change and not chance."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Freudenthal, A. M. (1947). The safety of structures. *Transactions of the American Society of Civil Engineers*, 112, 125–159.\n\n**The theory**\n\n- BCcampus, [Reliability engineering](https://opentextbc.ca/oerdiscipline/wp-content/uploads/sites/213/2018/09/Reliability-Engineering.pdf). Open textbook.\n- NASA Kennedy Space Center, [Mechanical design reliability](https://extapps.ksc.nasa.gov/reliability/Documents/Mechanical-Design-Reliability-Monograph.pdf). Load against strength, step by step.\n\n**Going further**\n\n- Ang, A. H.-S., & Tang, W. H. (2007). *Probability Concepts in Engineering* (2nd ed.), chapter 6. Wiley.\n- Melchers, R. E., & Beck, A. T. (2018). *Structural Reliability Analysis and Prediction* (3rd ed.). Wiley."
   }
  ],
  "questions": [
   {
    "question": "Why does counting give another number than the formula?",
    "answer": "Because 500 beams is not that many. With a chance of 2.3% you expect about 11 broken beams, but 7 or 15 would not be strange either. The rarer it is, the more beams you need."
   },
   {
    "question": "Which chance is allowed?",
    "answer": "For houses and bridges β is usually around 3.8 over fifty years: less than one in ten thousand. For a garden shed it may be more."
   },
   {
    "question": "Why simulate when there is a formula?",
    "answer": "The formula works only for two bell curves. As soon as something else comes in, such as snow that almost never falls or a beam that rusts, you can no longer do without counting."
   }
  ],
  "tour": {
   "title": "Structural reliability: load against strength: a short tour",
   "steps": [
    {
     "title": "Structural reliability: load against strength",
     "text": "A beam fails when the load exceeds its strength. Both vary from case to case. The model draws 500 beams and loads and counts how often the load wins: the probability of failure.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In stress-strength interference both the load L and the resistance R are random. Failure happens when L > R. With normal distributions the safety margin M = R − L is normal too, with mean μ_R − μ_L and standard deviation √(σ_R² + σ_L²). The reliability index β = mean/sd gives the probability of failure Φ(−β).",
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
     "ask": "Why does 1 when the beam fails change like this?",
     "object": {
      "type": "chart",
      "variable": "failure"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. The reliability index is 2. The normal table gives Φ(−2) = 2.3 %. Does the share of failures in the summary match?\n2. Halve the spread of the strength (better quality control) in the Monte Carlo step. How much safer is the beam?\n3. The safety factor is 1.5. Find a spread of the load at which one beam in ten fails."
    }
   ]
  }
 }
}
