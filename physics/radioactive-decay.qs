{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "radioactive-decay",
 "title": "Radioactive decay: half-life and a decay chain",
 "version": 1,
 "field": "physics",
 "description": "A radioactive parent decays into a daughter that decays in turn. The model shows the half-life, exponential decay and the build-up and fall of the daughter (Bateman's equations).",
 "assistant": {
  "main_variable": "parent"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Rutherford, E., & Soddy, F. (1903). Radioactive change. Philosophical Magazine, 6(5), 576–591",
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
      "parent",
      "stock",
      "start_atoms",
      "",
      "parent_decay",
      "",
      "Chain",
      "atoms",
      "Parent nuclei"
     ],
     [
      "daughter",
      "stock",
      "0",
      "parent_decay",
      "daughter_decay",
      "",
      "Chain",
      "atoms",
      "Daughter nuclei"
     ],
     [
      "stable",
      "stock",
      "0",
      "daughter_decay",
      "",
      "",
      "Chain",
      "atoms",
      "Stable end product"
     ],
     [
      "parent_decay",
      "flow",
      "parent * 0.693147 / parent_half_life",
      "",
      "",
      "",
      "Chain",
      "atoms/hour",
      "Decays of the parent"
     ],
     [
      "daughter_decay",
      "flow",
      "daughter * 0.693147 / daughter_half_life",
      "",
      "",
      "",
      "Chain",
      "atoms/hour",
      "Decays of the daughter"
     ],
     [
      "activity",
      "aux",
      "parent_decay + daughter_decay",
      "",
      "",
      "",
      "Chain",
      "decays/hour",
      "Total activity of the sample"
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
      "start_atoms",
      1000000,
      "Parent nuclei at the start"
     ],
     [
      "parent_half_life",
      10,
      "Half-life of the parent (hours)"
     ],
     [
      "daughter_half_life",
      3,
      "Half-life of the daughter (hours)"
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
  "secular": {
   "of": "constants",
   "title": "Long-lived parent (secular equilibrium)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "parent_half_life"
     },
     "column": "value",
     "value": 1000,
     "was": 10
    }
   ]
  },
  "slow_daughter": {
   "of": "constants",
   "title": "Daughter outlives the parent",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "daughter_half_life"
     },
     "column": "value",
     "value": 30,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "secular": {
   "title": "Long-lived parent (secular equilibrium)",
   "variants": [
    "secular"
   ]
  },
  "slow_daughter": {
   "title": "Daughter outlives the parent",
   "variants": [
    "slow_daughter"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "radioactive-decay",
  "title": "Radioactive decay: half-life and a decay chain",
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
     "stop": 60,
     "dt": 0.02,
     "save_every": 15
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Parent, daughter and end product",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "parent",
      "daughter",
      "stable",
      "activity"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Every nucleus has the same chance per unit of time to decay, so the number of decays is proportional to the number left: dN/dt = −λ·N, with λ = ln 2 / half-life. That gives N(t) = N₀·e^(−λt): after one half-life half is left, after two a quarter.\n\nIn a chain parent → daughter → stable, the daughter is fed by the parent and decays itself. It first builds up, peaks when its decays equal its supply, then follows the parent down (Bateman 1910). With a long-lived parent and a short-lived daughter the two reach secular equilibrium with equal activity.\n\nReferences: Rutherford, E., & Soddy, F. (1903). Radioactive change. Philosophical Magazine, 6(5), 576–591; Bateman, H. (1910). Solution of a system of differential equations occurring in the theory of radioactive transformations. Proceedings of the Cambridge Philosophical Society, 15, 423–427; Krane, K. S. (1988). Introductory Nuclear Physics, ch. 6. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Every nucleus has the same chance per unit of time to decay, so the number of decays is proportional to the number left: dN/dt = −λ·N, with λ = ln 2 / half-life. That gives N(t) = N₀·e^(−λt): after one half-life half is left, after two a quarter.\n\nIn a chain parent → daughter → stable, the daughter is fed by the parent and decays itself. It first builds up, peaks when its decays equal its supply, then follows the parent down (Bateman 1910). With a long-lived parent and a short-lived daughter the two reach secular equilibrium with equal activity.",
  "references": [
   "Rutherford, E., & Soddy, F. (1903). Radioactive change. Philosophical Magazine, 6(5), 576–591",
   "Bateman, H. (1910). Solution of a system of differential equations occurring in the theory of radioactive transformations. Proceedings of the Cambridge Philosophical Society, 15, 423–427",
   "Krane, K. S. (1988). Introductory Nuclear Physics, ch. 6. Wiley"
  ],
  "exercises": [
   "Check that half the parent is left after 10 hours and a quarter after 20.",
   "When does the daughter peak? Compare with t = ln(λp/λd)/(λp − λd).",
   "In the secular equilibrium scenario, compare the decays of parent and daughter."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Radioactive decay: half-life and a decay chain: a short tour",
   "steps": [
    {
     "title": "Radioactive decay: half-life and a decay chain",
     "text": "A radioactive parent decays into a daughter that decays in turn. The model shows the half-life, exponential decay and the build-up and fall of the daughter (Bateman's equations).\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Every nucleus has the same chance per unit of time to decay, so the number of decays is proportional to the number left: dN/dt = −λ·N, with λ = ln 2 / half-life. That gives N(t) = N₀·e^(−λt): after one half-life half is left, after two a quarter.",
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
     "ask": "Why does Parent nuclei [atoms] change like this?",
     "object": {
      "type": "chart",
      "variable": "parent"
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
     "text": "Try these:\n\n1. Check that half the parent is left after 10 hours and a quarter after 20.\n2. When does the daughter peak? Compare with t = ln(λp/λd)/(λp − λd).\n3. In the secular equilibrium scenario, compare the decays of parent and daughter."
    }
   ]
  }
 }
}
