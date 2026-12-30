{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "solow-growth",
 "title": "Solow growth model: saving, capital and the steady state",
 "version": 1,
 "field": "economics",
 "description": "An economy saves part of its output and builds capital, which wears out and is spread over a growing workforce. Capital per worker settles at a steady state; a higher saving rate raises the level, not the long-run growth.",
 "assistant": {
  "main_variable": "capital"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Solow, R. M. (1956). A contribution to the theory of economic growth. Quarterly Journal of Economics, 70(1), 65–94",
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
      "capital",
      "stock",
      "start_capital",
      "investment",
      "dilution",
      "",
      "Capital",
      "capital per worker",
      "Capital per worker k"
     ],
     [
      "output",
      "aux",
      "capital ^ alpha",
      "",
      "",
      "",
      "Output",
      "output per worker",
      "Output per worker y = k^α"
     ],
     [
      "investment",
      "flow",
      "saving_rate * output",
      "",
      "",
      "",
      "Capital",
      "per year",
      "Saving invested: s·y"
     ],
     [
      "dilution",
      "flow",
      "(population_growth + depreciation) * capital",
      "",
      "",
      "",
      "Capital",
      "per year",
      "Wear and spreading over new workers: (n + δ)·k"
     ],
     [
      "consumption",
      "aux",
      "(1 - saving_rate) * output",
      "",
      "",
      "",
      "Output",
      "output per worker",
      "Consumption per worker"
     ],
     [
      "steady_state",
      "aux",
      "(saving_rate / (population_growth + depreciation)) ^ (1 / (1 - alpha))",
      "",
      "",
      "",
      "Theory",
      "capital per worker",
      "Steady state k*"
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
      0.3,
      "Capital share of income α"
     ],
     [
      "saving_rate",
      0.2,
      "Share of output saved s"
     ],
     [
      "depreciation",
      0.05,
      "Depreciation per year δ"
     ],
     [
      "population_growth",
      0.01,
      "Population growth per year n"
     ],
     [
      "start_capital",
      1,
      "Capital per worker at the start"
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
  "golden_rule": {
   "of": "constants",
   "title": "Golden-rule saving (s = α)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "saving_rate"
     },
     "column": "value",
     "value": 0.3,
     "was": 0.2
    }
   ]
  },
  "rich_start": {
   "of": "constants",
   "title": "Start above the steady state",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_capital"
     },
     "column": "value",
     "value": 8,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "golden_rule": {
   "title": "Golden-rule saving (s = α)",
   "variants": [
    "golden_rule"
   ]
  },
  "rich_start": {
   "title": "Start above the steady state",
   "variants": [
    "rich_start"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "solow-growth",
  "title": "Solow growth model: saving, capital and the steady state",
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
     "stop": 150,
     "dt": 0.1,
     "save_every": 8
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Capital and output per worker",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "capital",
      "steady_state",
      "output",
      "consumption"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Solow (1956) writes output per worker as y = k^α, with k capital per worker. Saving adds s·y to capital; depreciation δ and population growth n dilute it: dk/dt = s·k^α − (n + δ)·k.\n\nCapital per worker converges to the steady state k* = (s/(n + δ))^(1/(1−α)), from below or from above. A higher saving rate gives a higher steady state but no lasting growth: in the long run only technology raises income per worker. Consumption per worker is highest at the golden-rule saving rate s = α. Poor countries with the same parameters grow faster than rich ones while they converge.\n\nReferences: Solow, R. M. (1956). A contribution to the theory of economic growth. Quarterly Journal of Economics, 70(1), 65–94; Mankiw, N. G. (2019). Macroeconomics (10th ed.), ch. 8–9. Worth; Barro, R. J., & Sala-i-Martin, X. (2004). Economic Growth (2nd ed.), ch. 1. MIT Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Solow (1956) writes output per worker as y = k^α, with k capital per worker. Saving adds s·y to capital; depreciation δ and population growth n dilute it: dk/dt = s·k^α − (n + δ)·k.\n\nCapital per worker converges to the steady state k* = (s/(n + δ))^(1/(1−α)), from below or from above. A higher saving rate gives a higher steady state but no lasting growth: in the long run only technology raises income per worker. Consumption per worker is highest at the golden-rule saving rate s = α. Poor countries with the same parameters grow faster than rich ones while they converge.",
  "references": [
   "Solow, R. M. (1956). A contribution to the theory of economic growth. Quarterly Journal of Economics, 70(1), 65–94",
   "Mankiw, N. G. (2019). Macroeconomics (10th ed.), ch. 8–9. Worth",
   "Barro, R. J., & Sala-i-Martin, X. (2004). Economic Growth (2nd ed.), ch. 1. MIT Press"
  ],
  "exercises": [
   "Where does capital per worker settle? Compare with k* = (s/(n+δ))^(1/(1−α)).",
   "Does the golden-rule saving rate give higher consumption in the long run? And in the first ten years?",
   "Half-way to the steady state: how many years does it take? Does a poorer start grow faster?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Solow growth model: saving, capital and the steady state: a short tour",
   "steps": [
    {
     "title": "Solow growth model: saving, capital and the steady state",
     "text": "An economy saves part of its output and builds capital, which wears out and is spread over a growing workforce. Capital per worker settles at a steady state; a higher saving rate raises the level, not the long-run growth.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Solow (1956) writes output per worker as y = k^α, with k capital per worker. Saving adds s·y to capital; depreciation δ and population growth n dilute it: dk/dt = s·k^α − (n + δ)·k.",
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
     "ask": "Why does Capital per worker k [capital per worker] change like this?",
     "object": {
      "type": "chart",
      "variable": "capital"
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
     "text": "Try these:\n\n1. Where does capital per worker settle? Compare with k* = (s/(n+δ))^(1/(1−α)).\n2. Does the golden-rule saving rate give higher consumption in the long run? And in the first ten years?\n3. Half-way to the steady state: how many years does it take? Does a poorer start grow faster?"
    }
   ]
  }
 }
}
