{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "central-limit",
 "title": "The central limit theorem",
 "version": 1,
 "field": "statistics",
 "description": "Add twelve random numbers between 0 and 1. Each one is flat, uniform, but their sum is close to a bell curve. The Monte Carlo step draws the sum 3,000 times and shows the normal distribution appear.",
 "assistant": {
  "main_variable": "z"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "de Moivre, A. (1738). The Doctrine of Chances (2nd ed.). London",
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
      "z",
      "aux",
      "u1 + u2 + u3 + u4 + u5 + u6 + u7 + u8 + u9 + u10 + u11 + u12 - 6",
      "",
      "",
      "",
      "Sum",
      "",
      "Sum of twelve uniform numbers minus 6"
     ],
     [
      "one_number",
      "aux",
      "u1 - 0.5",
      "",
      "",
      "",
      "Sum",
      "",
      "A single uniform number, centred: flat, not a bell"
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
      "u1",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u2",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u3",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u4",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u5",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u6",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u7",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u8",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u9",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u10",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u11",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u12",
      0.5,
      "A uniform random number between 0 and 1"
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
  "id": "central-limit",
  "title": "The central limit theorem",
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
    "title": "The central limit theorem",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "z",
      "one_number"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "3000 random trials",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "u1",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u2",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u3",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u4",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u5",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u6",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u7",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u8",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u9",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u10",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u11",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u12",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      }
     ],
     "runs": 3000,
     "sampling": "random",
     "seed": 7,
     "outputs": [
      "z",
      "one_number"
     ],
     "confidence": 0.95
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The central limit theorem says that the sum (or mean) of many independent random variables with a finite variance is approximately normally distributed, whatever their own distribution. A uniform number on [0, 1] has mean 1/2 and variance 1/12, so the sum of twelve has mean 6 and variance 1: sum − 6 is close to a standard normal.\n\nThis trick was once used to generate normal random numbers. The theorem explains why measurement errors, heights and sample means are often normal, and why confidence intervals work. Compare the percentiles in the summary with the normal ones: ±1.645 at 5 % and 95 %.\n\nReferences: de Moivre, A. (1738). The Doctrine of Chances (2nd ed.). London; Laplace, P.-S. (1812). Théorie analytique des probabilités. Paris; Rice, J. A. (2007). Mathematical Statistics and Data Analysis (3rd ed.), ch. 5. Duxbury\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The central limit theorem says that the sum (or mean) of many independent random variables with a finite variance is approximately normally distributed, whatever their own distribution. A uniform number on [0, 1] has mean 1/2 and variance 1/12, so the sum of twelve has mean 6 and variance 1: sum − 6 is close to a standard normal.\n\nThis trick was once used to generate normal random numbers. The theorem explains why measurement errors, heights and sample means are often normal, and why confidence intervals work. Compare the percentiles in the summary with the normal ones: ±1.645 at 5 % and 95 %.",
  "references": [
   "de Moivre, A. (1738). The Doctrine of Chances (2nd ed.). London",
   "Laplace, P.-S. (1812). Théorie analytique des probabilités. Paris",
   "Rice, J. A. (2007). Mathematical Statistics and Data Analysis (3rd ed.), ch. 5. Duxbury"
  ],
  "exercises": [
   "What are the mean and standard deviation of z? Are they close to 0 and 1?",
   "Compare the 5th and 95th percentiles of z with −1.645 and 1.645, and those of one_number.",
   "Use only the first three numbers (change z). Is the sum still close to normal?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "The central limit theorem: a short tour",
   "steps": [
    {
     "title": "The central limit theorem",
     "text": "Add twelve random numbers between 0 and 1. Each one is flat, uniform, but their sum is close to a bell curve. The Monte Carlo step draws the sum 3,000 times and shows the normal distribution appear.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The central limit theorem says that the sum (or mean) of many independent random variables with a finite variance is approximately normally distributed, whatever their own distribution. A uniform number on [0, 1] has mean 1/2 and variance 1/12, so the sum of twelve has mean 6 and variance 1: sum − 6 is close to a standard normal.",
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
     "ask": "Why does Sum of twelve uniform numbers minus 6 change like this?",
     "object": {
      "type": "chart",
      "variable": "z"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What are the mean and standard deviation of z? Are they close to 0 and 1?\n2. Compare the 5th and 95th percentiles of z with −1.645 and 1.645, and those of one_number.\n3. Use only the first three numbers (change z). Is the sum still close to normal?"
    }
   ]
  }
 }
}
