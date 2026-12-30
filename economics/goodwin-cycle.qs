{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "goodwin-cycle",
 "title": "Goodwin's growth cycle: wages and employment",
 "version": 1,
 "field": "economics",
 "description": "When employment is high, workers win higher wages, profits fall, investment slows and unemployment rises; then wages fall back and the cycle starts again. Goodwin's model is predator and prey in an economy.",
 "assistant": {
  "main_variable": "employment"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Goodwin, R. M. (1967). A growth cycle. In C. H. Feinstein (Ed.), Socialism, Capitalism and Economic Growth (pp. 54–58). Cambridge University Press",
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
      "wage_share",
      "stock",
      "0.75",
      "wage_share_change",
      "",
      "",
      "Distribution",
      "",
      "Share of output paid as wages u"
     ],
     [
      "employment",
      "stock",
      "0.9",
      "employment_change",
      "",
      "",
      "Labour market",
      "",
      "Employment rate v"
     ],
     [
      "wage_share_change",
      "flow",
      "wage_share * (-gamma + rho * employment - alpha)",
      "",
      "",
      "",
      "Distribution",
      "1/year",
      "Wages grow faster than productivity when employment is high"
     ],
     [
      "employment_change",
      "flow",
      "employment * ((1 - wage_share) / sigma - alpha - beta)",
      "",
      "",
      "",
      "Labour market",
      "1/year",
      "Jobs grow with invested profits"
     ],
     [
      "profit_share",
      "aux",
      "1 - wage_share",
      "",
      "",
      "",
      "Distribution",
      "",
      "Profit share 1 − u"
     ],
     [
      "equilibrium_employment",
      "aux",
      "(alpha + gamma) / rho",
      "",
      "",
      "",
      "Theory",
      "",
      "Employment rate the cycle circles"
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
      "alpha",
      0.03,
      "Productivity growth per year"
     ],
     [
      "beta",
      0.02,
      "Labour force growth per year"
     ],
     [
      "sigma",
      4,
      "Capital–output ratio"
     ],
     [
      "gamma",
      0.6,
      "Phillips curve intercept"
     ],
     [
      "rho",
      0.75,
      "Phillips curve slope"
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
 "variants": {
  "tight": {
   "of": "constants",
   "title": "Steeper Phillips curve",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "rho"
     },
     "column": "value",
     "value": 1.2,
     "was": 0.75
    },
    {
     "match": {
      "name": "gamma"
     },
     "column": "value",
     "value": 1.0,
     "was": 0.6
    }
   ]
  }
 },
 "scenarios": {
  "tight": {
   "title": "Steeper Phillips curve",
   "variants": [
    "tight"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "goodwin-cycle",
  "title": "Goodwin's growth cycle: wages and employment",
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
     "stop": 100,
     "dt": 0.01,
     "save_every": 50
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Employment and the wage share",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "employment",
      "wage_share",
      "profit_share"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Goodwin (1967) took the Lotka–Volterra equations to the labour market. The employment rate v plays the prey and the wage share u the predator. Wages grow faster when employment is high (a Phillips curve): du/dt = u·(−γ + ρ·v − α). Profits (1 − u) are all invested, so output and jobs grow with them: dv/dt = v·((1 − u)/σ − α − β), with α productivity growth, β labour force growth and σ the capital–output ratio.\n\nThe two variables cycle around the equilibrium for ever, the classic picture of a class struggle that never settles. The model is a teaching base for theories of distribution and endogenous cycles.\n\nReferences: Goodwin, R. M. (1967). A growth cycle. In C. H. Feinstein (Ed.), Socialism, Capitalism and Economic Growth (pp. 54–58). Cambridge University Press; Phillips, A. W. (1958). The relation between unemployment and the rate of change of money wage rates in the United Kingdom, 1861–1957. Economica, 25(100), 283–299; Gandolfo, G. (2009). Economic Dynamics (4th ed.), ch. 24. Springer\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Goodwin (1967) took the Lotka–Volterra equations to the labour market. The employment rate v plays the prey and the wage share u the predator. Wages grow faster when employment is high (a Phillips curve): du/dt = u·(−γ + ρ·v − α). Profits (1 − u) are all invested, so output and jobs grow with them: dv/dt = v·((1 − u)/σ − α − β), with α productivity growth, β labour force growth and σ the capital–output ratio.\n\nThe two variables cycle around the equilibrium for ever, the classic picture of a class struggle that never settles. The model is a teaching base for theories of distribution and endogenous cycles.",
  "references": [
   "Goodwin, R. M. (1967). A growth cycle. In C. H. Feinstein (Ed.), Socialism, Capitalism and Economic Growth (pp. 54–58). Cambridge University Press",
   "Phillips, A. W. (1958). The relation between unemployment and the rate of change of money wage rates in the United Kingdom, 1861–1957. Economica, 25(100), 283–299",
   "Gandolfo, G. (2009). Economic Dynamics (4th ed.), ch. 24. Springer"
  ],
  "exercises": [
   "How long is one cycle? Read it from the employment line.",
   "Which peaks first, employment or the wage share? Explain with predator and prey.",
   "Is the cycle damped? Look closely: Euler's method adds a little each turn."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Goodwin's growth cycle: wages and employment: a short tour",
   "steps": [
    {
     "title": "Goodwin's growth cycle: wages and employment",
     "text": "When employment is high, workers win higher wages, profits fall, investment slows and unemployment rises; then wages fall back and the cycle starts again. Goodwin's model is predator and prey in an economy.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Goodwin (1967) took the Lotka–Volterra equations to the labour market. The employment rate v plays the prey and the wage share u the predator. Wages grow faster when employment is high (a Phillips curve): du/dt = u·(−γ + ρ·v − α). Profits (1 − u) are all invested, so output and jobs grow with them: dv/dt = v·((1 − u)/σ − α − β), with α productivity growth, β labour force growth and σ the capital–output ratio.",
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
     "ask": "Why does Employment rate v change like this?",
     "object": {
      "type": "chart",
      "variable": "employment"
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
     "text": "Try these:\n\n1. How long is one cycle? Read it from the employment line.\n2. Which peaks first, employment or the wage share? Explain with predator and prey.\n3. Is the cycle damped? Look closely: Euler's method adds a little each turn."
    }
   ]
  }
 }
}
