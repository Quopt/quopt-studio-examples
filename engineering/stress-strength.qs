{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "stress-strength",
 "title": "Structural reliability: load against strength",
 "version": 1,
 "field": "engineering",
 "description": "A beam fails when the load exceeds its strength. Both vary from case to case. The model draws 500 beams and loads and counts how often the load wins: the probability of failure.",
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
