{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "enzyme-kinetics",
 "title": "Enzyme kinetics: Michaelis–Menten",
 "version": 1,
 "field": "chemistry",
 "description": "An enzyme binds its substrate, forms a complex and releases the product. The model computes every step and compares the product formed with the Michaelis–Menten rate law.",
 "assistant": {
  "main_variable": "substrate"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Michaelis, L., & Menten, M. L. (1913). Die Kinetik der Invertinwirkung. Biochemische Zeitschrift, 49, 333–369",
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
      "substrate",
      "stock",
      "s0",
      "",
      "binding",
      "",
      "Mechanism",
      "µmol/L",
      "Free substrate [S]"
     ],
     [
      "enzyme",
      "stock",
      "e0",
      "unbinding_e",
      "binding_e",
      "",
      "Mechanism",
      "µmol/L",
      "Free enzyme [E]"
     ],
     [
      "complex",
      "stock",
      "0",
      "binding_e",
      "unbinding_e",
      "",
      "Mechanism",
      "µmol/L",
      "Enzyme–substrate complex [ES]"
     ],
     [
      "product",
      "stock",
      "0",
      "catalysis",
      "",
      "",
      "Mechanism",
      "µmol/L",
      "Product [P]"
     ],
     [
      "binding",
      "flow",
      "k1 * enzyme * substrate - k_minus1 * complex",
      "",
      "",
      "",
      "Mechanism",
      "µmol/(L·s)",
      "Net binding of substrate"
     ],
     [
      "binding_e",
      "flow",
      "k1 * enzyme * substrate",
      "",
      "",
      "",
      "Mechanism",
      "µmol/(L·s)",
      "Complexes formed"
     ],
     [
      "unbinding_e",
      "flow",
      "k_minus1 * complex + kcat * complex",
      "",
      "",
      "",
      "Mechanism",
      "µmol/(L·s)",
      "Complexes falling apart or releasing product"
     ],
     [
      "catalysis",
      "flow",
      "kcat * complex",
      "",
      "",
      "",
      "Mechanism",
      "µmol/(L·s)",
      "Product released"
     ],
     [
      "mm_rate",
      "aux",
      "kcat * e0 * substrate / ((k_minus1 + kcat) / k1 + substrate)",
      "",
      "",
      "",
      "Rate law",
      "µmol/(L·s)",
      "Michaelis–Menten rate at this [S]"
     ],
     [
      "km",
      "aux",
      "(k_minus1 + kcat) / k1",
      "",
      "",
      "",
      "Rate law",
      "µmol/L",
      "Michaelis constant K_M"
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
      "s0",
      100,
      "Starting substrate (µmol/L)"
     ],
     [
      "e0",
      1,
      "Enzyme (µmol/L)"
     ],
     [
      "k1",
      0.1,
      "Binding rate (L/(µmol·s))"
     ],
     [
      "k_minus1",
      1,
      "Unbinding rate (1/s)"
     ],
     [
      "kcat",
      2,
      "Turnover number k_cat (1/s)"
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
  "more_enzyme": {
   "of": "constants",
   "title": "Twice the enzyme",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "e0"
     },
     "column": "value",
     "value": 2,
     "was": 1
    }
   ]
  },
  "low_substrate": {
   "of": "constants",
   "title": "Little substrate",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "s0"
     },
     "column": "value",
     "value": 10,
     "was": 100
    }
   ]
  }
 },
 "scenarios": {
  "more_enzyme": {
   "title": "Twice the enzyme",
   "variants": [
    "more_enzyme"
   ]
  },
  "low_substrate": {
   "title": "Little substrate",
   "variants": [
    "low_substrate"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "enzyme-kinetics",
  "title": "Enzyme kinetics: Michaelis–Menten",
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
     "stop": 120,
     "dt": 0.005,
     "save_every": 120
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Substrate, product and rate",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "substrate",
      "product",
      "catalysis",
      "mm_rate"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Enzyme E and substrate S form a complex ES (rate k₁, back k₋₁), which releases product P (k_cat). Briggs and Haldane (1925) assumed ES stays nearly constant, which gives the Michaelis–Menten law: v = V_max·[S]/(K_M + [S]) with V_max = k_cat·[E]₀ and K_M = (k₋₁ + k_cat)/k₁.\n\nAt low [S] the rate is proportional to [S]; at high [S] the enzyme is saturated and the rate approaches V_max. K_M is the substrate concentration at half the maximum rate. The model runs the full mechanism and the rate law side by side; they agree once the complex has formed.\n\nReferences: Michaelis, L., & Menten, M. L. (1913). Die Kinetik der Invertinwirkung. Biochemische Zeitschrift, 49, 333–369; Briggs, G. E., & Haldane, J. B. S. (1925). A note on the kinetics of enzyme action. Biochemical Journal, 19(2), 338–339; Berg, J. M., Tymoczko, J. L., & Stryer, L. (2015). Biochemistry (8th ed.), ch. 8. W. H. Freeman\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Enzyme E and substrate S form a complex ES (rate k₁, back k₋₁), which releases product P (k_cat). Briggs and Haldane (1925) assumed ES stays nearly constant, which gives the Michaelis–Menten law: v = V_max·[S]/(K_M + [S]) with V_max = k_cat·[E]₀ and K_M = (k₋₁ + k_cat)/k₁.\n\nAt low [S] the rate is proportional to [S]; at high [S] the enzyme is saturated and the rate approaches V_max. K_M is the substrate concentration at half the maximum rate. The model runs the full mechanism and the rate law side by side; they agree once the complex has formed.",
  "references": [
   "Michaelis, L., & Menten, M. L. (1913). Die Kinetik der Invertinwirkung. Biochemische Zeitschrift, 49, 333–369",
   "Briggs, G. E., & Haldane, J. B. S. (1925). A note on the kinetics of enzyme action. Biochemical Journal, 19(2), 338–339",
   "Berg, J. M., Tymoczko, J. L., & Stryer, L. (2015). Biochemistry (8th ed.), ch. 8. W. H. Freeman"
  ],
  "exercises": [
   "After the first seconds, does catalysis match the Michaelis–Menten rate?",
   "At which [S] is the rate half its maximum? Compare with K_M.",
   "Twice the enzyme: is the product made twice as fast?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Enzyme kinetics: Michaelis–Menten: a short tour",
   "steps": [
    {
     "title": "Enzyme kinetics: Michaelis–Menten",
     "text": "An enzyme binds its substrate, forms a complex and releases the product. The model computes every step and compares the product formed with the Michaelis–Menten rate law.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Enzyme E and substrate S form a complex ES (rate k₁, back k₋₁), which releases product P (k_cat). Briggs and Haldane (1925) assumed ES stays nearly constant, which gives the Michaelis–Menten law: v = V_max·[S]/(K_M + [S]) with V_max = k_cat·[E]₀ and K_M = (k₋₁ + k_cat)/k₁.",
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
     "ask": "Why does Free substrate [S] [µmol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "substrate"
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
     "text": "Try these:\n\n1. After the first seconds, does catalysis match the Michaelis–Menten rate?\n2. At which [S] is the rate half its maximum? Compare with K_M.\n3. Twice the enzyme: is the product made twice as fast?"
    }
   ]
  }
 }
}
