{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "fishery",
 "title": "Fishery: sustainable yield and collapse",
 "version": 1,
 "field": "biology",
 "description": "A fish stock grows logistically and a fleet fishes it with a given effort. Moderate effort gives a steady catch; too much effort first catches more, then destroys the stock. The step Optimise looks for the effort with the highest lasting catch.",
 "assistant": {
  "main_variable": "catch"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Schaefer, M. B. (1954). Some aspects of the dynamics of populations important to the management of commercial marine fisheries. Bulletin of the Inter-American Tropical Tuna Commission, 1(2), 27–56",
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
      "fish",
      "stock",
      "capacity",
      "regrowth",
      "catch",
      "",
      "Stock",
      "tonnes",
      "Fish stock"
     ],
     [
      "regrowth",
      "flow",
      "r * fish * (1 - fish / capacity)",
      "",
      "",
      "",
      "Stock",
      "tonnes/year",
      "Natural growth of the stock"
     ],
     [
      "catch",
      "flow",
      "catchability * effort * fish",
      "",
      "",
      "",
      "Fleet",
      "tonnes/year",
      "Catch: effort times stock"
     ],
     [
      "total_catch",
      "stock",
      "0",
      "catch",
      "",
      "",
      "Fleet",
      "tonnes",
      "Catch since the start"
     ],
     [
      "msy",
      "aux",
      "r * capacity / 4",
      "",
      "",
      "",
      "Theory",
      "tonnes/year",
      "Maximum sustainable yield r·K/4"
     ],
     [
      "msy_effort",
      "aux",
      "r / (2 * catchability)",
      "",
      "",
      "",
      "Theory",
      "boats",
      "Effort that gives the maximum sustainable yield"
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
      "capacity",
      100000,
      "Carrying capacity (tonnes)"
     ],
     [
      "r",
      0.4,
      "Growth rate per year"
     ],
     [
      "catchability",
      0.001,
      "Share of the stock one boat catches per year"
     ],
     [
      "effort",
      150,
      "Boats fishing"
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
  "msy_effort": {
   "of": "constants",
   "title": "Effort at the maximum sustainable yield",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "effort"
     },
     "column": "value",
     "value": 200,
     "was": 150
    }
   ]
  },
  "overfishing": {
   "of": "constants",
   "title": "Overfishing",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "effort"
     },
     "column": "value",
     "value": 380,
     "was": 150
    }
   ]
  }
 },
 "scenarios": {
  "msy_effort": {
   "title": "Effort at the maximum sustainable yield",
   "variants": [
    "msy_effort"
   ]
  },
  "overfishing": {
   "title": "Overfishing",
   "variants": [
    "overfishing"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "fishery",
  "title": "Fishery: sustainable yield and collapse",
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
     "stop": 50,
     "dt": 0.05,
     "save_every": 5
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Fish stock and catch",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "fish",
      "catch",
      "msy"
     ]
    }
   },
   {
    "id": "best",
    "module": "sim.optimise",
    "version": "1.0.0",
    "title": "Which effort gives the highest catch after 50 years?",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "decisions": [
      {
       "name": "effort",
       "min": 0,
       "max": 400
      }
     ],
     "objective": "catch",
     "at": "last",
     "direction": "maximise",
     "method": "nelder_mead",
     "budget": 60,
     "seed": 1
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Schaefer (1954) combined logistic growth with a catch proportional to effort and stock: dN/dt = r·N·(1 − N/K) − q·E·N. At equilibrium the catch is q·E·K·(1 − q·E/r). It is highest, the maximum sustainable yield r·K/4, at the effort E = r/(2q), which leaves the stock at half its carrying capacity.\n\nMore effort catches more for a while, but the lasting catch falls and above E = r/q the stock dies out. Gordon (1954) showed that open access drives effort past this point, the tragedy of the commons in a lake.\n\nReferences: Schaefer, M. B. (1954). Some aspects of the dynamics of populations important to the management of commercial marine fisheries. Bulletin of the Inter-American Tropical Tuna Commission, 1(2), 27–56; Gordon, H. S. (1954). The economic theory of a common-property resource: the fishery. Journal of Political Economy, 62(2), 124–142; Clark, C. W. (2010). Mathematical Bioeconomics (3rd ed.), ch. 1. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Schaefer (1954) combined logistic growth with a catch proportional to effort and stock: dN/dt = r·N·(1 − N/K) − q·E·N. At equilibrium the catch is q·E·K·(1 − q·E/r). It is highest, the maximum sustainable yield r·K/4, at the effort E = r/(2q), which leaves the stock at half its carrying capacity.\n\nMore effort catches more for a while, but the lasting catch falls and above E = r/q the stock dies out. Gordon (1954) showed that open access drives effort past this point, the tragedy of the commons in a lake.",
  "references": [
   "Schaefer, M. B. (1954). Some aspects of the dynamics of populations important to the management of commercial marine fisheries. Bulletin of the Inter-American Tropical Tuna Commission, 1(2), 27–56",
   "Gordon, H. S. (1954). The economic theory of a common-property resource: the fishery. Journal of Political Economy, 62(2), 124–142",
   "Clark, C. W. (2010). Mathematical Bioeconomics (3rd ed.), ch. 1. Wiley"
  ],
  "exercises": [
   "Which effort does the optimiser find? Compare with r/(2q) = 200 boats.",
   "In the overfishing scenario the catch is high in the first years. When does it fall below the sustainable catch?",
   "Above which effort does the stock die out? Check with r/q."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Fishery: sustainable yield and collapse: a short tour",
   "steps": [
    {
     "title": "Fishery: sustainable yield and collapse",
     "text": "A fish stock grows logistically and a fleet fishes it with a given effort. Moderate effort gives a steady catch; too much effort first catches more, then destroys the stock. The step Optimise looks for the effort with the highest lasting catch.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Schaefer (1954) combined logistic growth with a catch proportional to effort and stock: dN/dt = r·N·(1 − N/K) − q·E·N. At equilibrium the catch is q·E·K·(1 − q·E/r). It is highest, the maximum sustainable yield r·K/4, at the effort E = r/(2q), which leaves the stock at half its carrying capacity.",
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
     "ask": "Why does Catch: effort times stock [tonnes/year] change like this?",
     "object": {
      "type": "chart",
      "variable": "catch"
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
     "text": "Try these:\n\n1. Which effort does the optimiser find? Compare with r/(2q) = 200 boats.\n2. In the overfishing scenario the catch is high in the first years. When does it fall below the sustainable catch?\n3. Above which effort does the stock die out? Check with r/q."
    }
   ]
  }
 }
}
