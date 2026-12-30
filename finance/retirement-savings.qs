{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "retirement-savings",
 "title": "Retirement savings under uncertain returns",
 "version": 1,
 "field": "finance",
 "description": "Someone saves €300 a month for 35 years. The average return is uncertain, so the Monte Carlo step runs the plan 300 times with different returns and shows the range of outcomes.",
 "assistant": {
  "main_variable": "balance"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Bodie, Z., Kane, A., & Marcus, A. J. (2021). Investments (12th ed.), ch. 5 and 21. McGraw-Hill",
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
      "balance",
      "stock",
      "0",
      "growth",
      "",
      "",
      "Savings",
      "€",
      "Savings balance"
     ],
     [
      "growth",
      "flow",
      "average_return * balance + monthly_deposit * 12",
      "",
      "",
      "",
      "Savings",
      "€/year",
      "Return plus deposits"
     ],
     [
      "deposited",
      "stock",
      "0",
      "deposit",
      "",
      "",
      "Savings",
      "€",
      "Money deposited"
     ],
     [
      "deposit",
      "flow",
      "monthly_deposit * 12",
      "",
      "",
      "",
      "Savings",
      "€/year",
      "Deposits per year"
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
      "monthly_deposit",
      300,
      "Deposit per month (€)"
     ],
     [
      "average_return",
      0.05,
      "Average return per year (drawn per run)"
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
  "id": "retirement-savings",
  "title": "Retirement savings under uncertain returns",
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
     "stop": 35,
     "dt": 0.08333333333333333,
     "save_every": 2
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Savings with the expected return",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "balance",
      "deposited"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "300 runs with uncertain returns",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "average_return",
       "distribution": "normal",
       "mean": 0.05,
       "sd": 0.02
      }
     ],
     "runs": 300,
     "sampling": "latin_hypercube",
     "seed": 1,
     "outputs": [
      "balance"
     ],
     "confidence": 0.95
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A single forecast with an assumed return hides the risk. Monte Carlo simulation draws the uncertain inputs many times and gives a distribution of outcomes: a median and a band between the 5th and 95th percentile.\n\nHere each run draws one average return for the whole period (normal, mean 5 %, standard deviation 2 %): the uncertainty about the long-run average, not year-to-year swings, which would widen the band further. Compound growth turns a small spread in returns into a wide spread in the final balance. This is a teaching model of a mechanism, not financial advice.\n\nReferences: Bodie, Z., Kane, A., & Marcus, A. J. (2021). Investments (12th ed.), ch. 5 and 21. McGraw-Hill; Glasserman, P. (2003). Monte Carlo Methods in Financial Engineering, ch. 1. Springer\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "A single forecast with an assumed return hides the risk. Monte Carlo simulation draws the uncertain inputs many times and gives a distribution of outcomes: a median and a band between the 5th and 95th percentile.\n\nHere each run draws one average return for the whole period (normal, mean 5 %, standard deviation 2 %): the uncertainty about the long-run average, not year-to-year swings, which would widen the band further. Compound growth turns a small spread in returns into a wide spread in the final balance. This is a teaching model of a mechanism, not financial advice.",
  "references": [
   "Bodie, Z., Kane, A., & Marcus, A. J. (2021). Investments (12th ed.), ch. 5 and 21. McGraw-Hill",
   "Glasserman, P. (2003). Monte Carlo Methods in Financial Engineering, ch. 1. Springer"
  ],
  "exercises": [
   "What are the 5th, 50th and 95th percentiles of the final balance?",
   "Lower the spread of the return to 1 %. How much narrower is the band?",
   "How much of the median balance is deposits, how much return?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Retirement savings under uncertain returns: a short tour",
   "steps": [
    {
     "title": "Retirement savings under uncertain returns",
     "text": "Someone saves €300 a month for 35 years. The average return is uncertain, so the Monte Carlo step runs the plan 300 times with different returns and shows the range of outcomes.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A single forecast with an assumed return hides the risk. Monte Carlo simulation draws the uncertain inputs many times and gives a distribution of outcomes: a median and a band between the 5th and 95th percentile.",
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
     "ask": "Why does Savings balance [€] change like this?",
     "object": {
      "type": "chart",
      "variable": "balance"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What are the 5th, 50th and 95th percentiles of the final balance?\n2. Lower the spread of the return to 1 %. How much narrower is the band?\n3. How much of the median balance is deposits, how much return?"
    }
   ]
  }
 }
}
