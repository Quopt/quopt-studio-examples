{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "cobweb-market",
 "title": "Cobweb market: price cycles in farming",
 "version": 1,
 "field": "economics",
 "description": "Farmers decide how much to plant on last year's price. A high price brings a big harvest and a low price, which brings a small harvest and a high price again. The model shows the cobweb cycle and when it settles.",
 "assistant": {
  "main_variable": "price"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Ezekiel, M. (1938). The cobweb theorem. Quarterly Journal of Economics, 52(2), 255–280",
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
      "expected_price",
      "stock",
      "start_price",
      "learning",
      "",
      "",
      "Expectations",
      "€/tonne",
      "Price farmers expect when they plant"
     ],
     [
      "supply",
      "aux",
      "supply_base + supply_slope * expected_price",
      "",
      "",
      "",
      "Market",
      "tonnes",
      "Harvest planted on the expected price"
     ],
     [
      "price",
      "aux",
      "MAX((demand_base - supply) / demand_slope, 0)",
      "",
      "",
      "",
      "Market",
      "€/tonne",
      "Price at which the harvest sells"
     ],
     [
      "learning",
      "flow",
      "adjustment * (price - expected_price) / DT",
      "",
      "",
      "",
      "Expectations",
      "€/tonne/year",
      "Expectations move towards the last price"
     ],
     [
      "equilibrium_price",
      "aux",
      "(demand_base - supply_base) / (demand_slope + supply_slope)",
      "",
      "",
      "",
      "Theory",
      "€/tonne",
      "Price where supply equals demand"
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
      "demand_base",
      1000,
      "Demand at a price of 0 (tonnes)"
     ],
     [
      "demand_slope",
      4,
      "Less demand per € of price"
     ],
     [
      "supply_base",
      100,
      "Supply at an expected price of 0 (tonnes)"
     ],
     [
      "supply_slope",
      3,
      "More supply per € of expected price"
     ],
     [
      "start_price",
      100,
      "Expected price in the first year (€/tonne)"
     ],
     [
      "adjustment",
      1,
      "1 = naive: expect last year's price; smaller = adaptive"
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
  "explosive": {
   "of": "constants",
   "title": "Supply reacts strongly (b > d)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "supply_slope"
     },
     "column": "value",
     "value": 4.5,
     "was": 3
    }
   ]
  },
  "adaptive": {
   "of": "constants",
   "title": "Adaptive expectations",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "adjustment"
     },
     "column": "value",
     "value": 0.5,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "explosive": {
   "title": "Supply reacts strongly (b > d)",
   "variants": [
    "explosive"
   ]
  },
  "adaptive": {
   "title": "Adaptive expectations",
   "variants": [
    "adaptive"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "cobweb-market",
  "title": "Cobweb market: price cycles in farming",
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
     "stop": 30,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Price and harvest year by year",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "price",
      "supply",
      "equilibrium_price"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In the cobweb model (Kaldor 1934, Ezekiel 1938) supply this year depends on the price expected at planting: S = a + b·p_expected. The price then clears the market: D = c − d·p. With naive expectations (expected price = last year's price) the price jumps above and below the equilibrium every year.\n\nThe cycle dampens when supply reacts less than demand (b < d) and explodes when it reacts more. Adaptive expectations, which move only part of the way towards the last price, calm the cycle: a first lesson in how expectations shape markets. The model runs in whole years (dt = 1).\n\nReferences: Ezekiel, M. (1938). The cobweb theorem. Quarterly Journal of Economics, 52(2), 255–280; Kaldor, N. (1934). A classificatory note on the determinateness of equilibrium. Review of Economic Studies, 1(2), 122–136; Hommes, C. (2013). Behavioral Rationality and Heterogeneous Expectations in Complex Economic Systems, ch. 2. Cambridge University Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "In the cobweb model (Kaldor 1934, Ezekiel 1938) supply this year depends on the price expected at planting: S = a + b·p_expected. The price then clears the market: D = c − d·p. With naive expectations (expected price = last year's price) the price jumps above and below the equilibrium every year.\n\nThe cycle dampens when supply reacts less than demand (b < d) and explodes when it reacts more. Adaptive expectations, which move only part of the way towards the last price, calm the cycle: a first lesson in how expectations shape markets. The model runs in whole years (dt = 1).",
  "references": [
   "Ezekiel, M. (1938). The cobweb theorem. Quarterly Journal of Economics, 52(2), 255–280",
   "Kaldor, N. (1934). A classificatory note on the determinateness of equilibrium. Review of Economic Studies, 1(2), 122–136",
   "Hommes, C. (2013). Behavioral Rationality and Heterogeneous Expectations in Complex Economic Systems, ch. 2. Cambridge University Press"
  ],
  "exercises": [
   "Does the price settle at the equilibrium price? How fast?",
   "When supply reacts more strongly than demand, what happens to the cycle?",
   "Do adaptive expectations stop the explosive cycle? Combine both scenarios on the Scenarios page."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Cobweb market: price cycles in farming: a short tour",
   "steps": [
    {
     "title": "Cobweb market: price cycles in farming",
     "text": "Farmers decide how much to plant on last year's price. A high price brings a big harvest and a low price, which brings a small harvest and a high price again. The model shows the cobweb cycle and when it settles.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In the cobweb model (Kaldor 1934, Ezekiel 1938) supply this year depends on the price expected at planting: S = a + b·p_expected. The price then clears the market: D = c − d·p. With naive expectations (expected price = last year's price) the price jumps above and below the equilibrium every year.",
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
     "ask": "Why does Price at which the harvest sells [€/tonne] change like this?",
     "object": {
      "type": "chart",
      "variable": "price"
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
     "text": "Try these:\n\n1. Does the price settle at the equilibrium price? How fast?\n2. When supply reacts more strongly than demand, what happens to the cycle?\n3. Do adaptive expectations stop the explosive cycle? Combine both scenarios on the Scenarios page."
    }
   ]
  }
 }
}
