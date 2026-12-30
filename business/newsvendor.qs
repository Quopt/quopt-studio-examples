{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "newsvendor",
 "title": "Newsvendor: how much to order",
 "version": 1,
 "field": "business",
 "description": "A bakery bakes bread every morning for an uncertain demand. Bread left over is sold off cheaply, bread short is lost profit. The model computes the expected profit for every order quantity and finds the best one.",
 "assistant": {
  "main_variable": "expected_profit"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Arrow, K. J., Harris, T., & Marschak, J. (1951). Optimal inventory policy. Econometrica, 19(3), 250–272",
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
      "order_quantity",
      "stock",
      "0",
      "scan",
      "",
      "",
      "Decision",
      "loaves",
      "Order quantity Q (runs along the time axis)"
     ],
     [
      "scan",
      "flow",
      "1",
      "",
      "",
      "",
      "Decision",
      "loaves per step",
      "Moves Q up by one loaf per time unit"
     ],
     [
      "z",
      "aux",
      "(order_quantity - mean_demand) / sd_demand",
      "",
      "",
      "",
      "Demand",
      "",
      "Q in standard deviations above the mean"
     ],
     [
      "density",
      "aux",
      "EXP(-(z ^ 2) / 2) / 2.5066283",
      "",
      "",
      "",
      "Demand",
      "",
      "Standard normal density at z"
     ],
     [
      "loss",
      "aux",
      "density - z * (1 - normal_cdf(z))",
      "",
      "",
      "",
      "Demand",
      "",
      "Standard normal loss function L(z)"
     ],
     [
      "expected_sales",
      "aux",
      "mean_demand - sd_demand * loss",
      "",
      "",
      "",
      "Outcome",
      "loaves",
      "Expected loaves sold"
     ],
     [
      "expected_leftover",
      "aux",
      "order_quantity - expected_sales",
      "",
      "",
      "",
      "Outcome",
      "loaves",
      "Expected loaves left over"
     ],
     [
      "expected_profit",
      "aux",
      "price * expected_sales + salvage * expected_leftover - cost * order_quantity",
      "",
      "",
      "",
      "Outcome",
      "€",
      "Expected profit of ordering Q"
     ],
     [
      "critical_fractile",
      "aux",
      "(price - cost) / (price - salvage)",
      "",
      "",
      "",
      "Theory",
      "",
      "Chance of not running out at the best Q"
     ],
     [
      "stockout_chance",
      "aux",
      "1 - normal_cdf(z)",
      "",
      "",
      "",
      "Outcome",
      "",
      "Chance that demand exceeds Q"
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
      "mean_demand",
      100,
      "Mean daily demand (loaves)"
     ],
     [
      "sd_demand",
      20,
      "Spread of the daily demand (loaves)"
     ],
     [
      "price",
      3,
      "Selling price (€)"
     ],
     [
      "cost",
      1,
      "Baking cost (€)"
     ],
     [
      "salvage",
      0.2,
      "Price of a leftover loaf (€)"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed: the normal distribution)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": [
     [
      "normal_cdf",
      -4.0,
      3.2e-05
     ],
     [
      "normal_cdf",
      -3.9,
      4.8e-05
     ],
     [
      "normal_cdf",
      -3.8,
      7.2e-05
     ],
     [
      "normal_cdf",
      -3.7,
      0.000108
     ],
     [
      "normal_cdf",
      -3.6,
      0.000159
     ],
     [
      "normal_cdf",
      -3.5,
      0.000233
     ],
     [
      "normal_cdf",
      -3.4,
      0.000337
     ],
     [
      "normal_cdf",
      -3.3,
      0.000483
     ],
     [
      "normal_cdf",
      -3.2,
      0.000687
     ],
     [
      "normal_cdf",
      -3.1,
      0.000968
     ],
     [
      "normal_cdf",
      -3.0,
      0.00135
     ],
     [
      "normal_cdf",
      -2.9,
      0.001866
     ],
     [
      "normal_cdf",
      -2.8,
      0.002555
     ],
     [
      "normal_cdf",
      -2.7,
      0.003467
     ],
     [
      "normal_cdf",
      -2.6,
      0.004661
     ],
     [
      "normal_cdf",
      -2.5,
      0.00621
     ],
     [
      "normal_cdf",
      -2.4,
      0.008198
     ],
     [
      "normal_cdf",
      -2.3,
      0.010724
     ],
     [
      "normal_cdf",
      -2.2,
      0.013903
     ],
     [
      "normal_cdf",
      -2.1,
      0.017864
     ],
     [
      "normal_cdf",
      -2.0,
      0.02275
     ],
     [
      "normal_cdf",
      -1.9,
      0.028717
     ],
     [
      "normal_cdf",
      -1.8,
      0.03593
     ],
     [
      "normal_cdf",
      -1.7,
      0.044565
     ],
     [
      "normal_cdf",
      -1.6,
      0.054799
     ],
     [
      "normal_cdf",
      -1.5,
      0.066807
     ],
     [
      "normal_cdf",
      -1.4,
      0.080757
     ],
     [
      "normal_cdf",
      -1.3,
      0.0968
     ],
     [
      "normal_cdf",
      -1.2,
      0.11507
     ],
     [
      "normal_cdf",
      -1.1,
      0.135666
     ],
     [
      "normal_cdf",
      -1.0,
      0.158655
     ],
     [
      "normal_cdf",
      -0.9,
      0.18406
     ],
     [
      "normal_cdf",
      -0.8,
      0.211855
     ],
     [
      "normal_cdf",
      -0.7,
      0.241964
     ],
     [
      "normal_cdf",
      -0.6,
      0.274253
     ],
     [
      "normal_cdf",
      -0.5,
      0.308538
     ],
     [
      "normal_cdf",
      -0.4,
      0.344578
     ],
     [
      "normal_cdf",
      -0.3,
      0.382089
     ],
     [
      "normal_cdf",
      -0.2,
      0.42074
     ],
     [
      "normal_cdf",
      -0.1,
      0.460172
     ],
     [
      "normal_cdf",
      0.0,
      0.5
     ],
     [
      "normal_cdf",
      0.1,
      0.539828
     ],
     [
      "normal_cdf",
      0.2,
      0.57926
     ],
     [
      "normal_cdf",
      0.3,
      0.617911
     ],
     [
      "normal_cdf",
      0.4,
      0.655422
     ],
     [
      "normal_cdf",
      0.5,
      0.691462
     ],
     [
      "normal_cdf",
      0.6,
      0.725747
     ],
     [
      "normal_cdf",
      0.7,
      0.758036
     ],
     [
      "normal_cdf",
      0.8,
      0.788145
     ],
     [
      "normal_cdf",
      0.9,
      0.81594
     ],
     [
      "normal_cdf",
      1.0,
      0.841345
     ],
     [
      "normal_cdf",
      1.1,
      0.864334
     ],
     [
      "normal_cdf",
      1.2,
      0.88493
     ],
     [
      "normal_cdf",
      1.3,
      0.9032
     ],
     [
      "normal_cdf",
      1.4,
      0.919243
     ],
     [
      "normal_cdf",
      1.5,
      0.933193
     ],
     [
      "normal_cdf",
      1.6,
      0.945201
     ],
     [
      "normal_cdf",
      1.7,
      0.955435
     ],
     [
      "normal_cdf",
      1.8,
      0.96407
     ],
     [
      "normal_cdf",
      1.9,
      0.971283
     ],
     [
      "normal_cdf",
      2.0,
      0.97725
     ],
     [
      "normal_cdf",
      2.1,
      0.982136
     ],
     [
      "normal_cdf",
      2.2,
      0.986097
     ],
     [
      "normal_cdf",
      2.3,
      0.989276
     ],
     [
      "normal_cdf",
      2.4,
      0.991802
     ],
     [
      "normal_cdf",
      2.5,
      0.99379
     ],
     [
      "normal_cdf",
      2.6,
      0.995339
     ],
     [
      "normal_cdf",
      2.7,
      0.996533
     ],
     [
      "normal_cdf",
      2.8,
      0.997445
     ],
     [
      "normal_cdf",
      2.9,
      0.998134
     ],
     [
      "normal_cdf",
      3.0,
      0.99865
     ],
     [
      "normal_cdf",
      3.1,
      0.999032
     ],
     [
      "normal_cdf",
      3.2,
      0.999313
     ],
     [
      "normal_cdf",
      3.3,
      0.999517
     ],
     [
      "normal_cdf",
      3.4,
      0.999663
     ],
     [
      "normal_cdf",
      3.5,
      0.999767
     ],
     [
      "normal_cdf",
      3.6,
      0.999841
     ],
     [
      "normal_cdf",
      3.7,
      0.999892
     ],
     [
      "normal_cdf",
      3.8,
      0.999928
     ],
     [
      "normal_cdf",
      3.9,
      0.999952
     ],
     [
      "normal_cdf",
      4.0,
      0.999968
     ]
    ]
   }
  }
 },
 "variants": {
  "expensive": {
   "of": "constants",
   "title": "Baking cost €2",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "cost"
     },
     "column": "value",
     "value": 2,
     "was": 1
    }
   ]
  },
  "volatile": {
   "of": "constants",
   "title": "Twice the spread of demand",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "sd_demand"
     },
     "column": "value",
     "value": 40,
     "was": 20
    }
   ]
  }
 },
 "scenarios": {
  "expensive": {
   "title": "Baking cost €2",
   "variants": [
    "expensive"
   ]
  },
  "volatile": {
   "title": "Twice the spread of demand",
   "variants": [
    "volatile"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "newsvendor",
  "title": "Newsvendor: how much to order",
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
     "stop": 180,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Expected profit for every order quantity (x = Q)",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "expected_profit",
      "stockout_chance",
      "critical_fractile"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The newsvendor problem balances the cost of ordering too little (lost margin c_u = price − cost) against ordering too much (c_o = cost − salvage). The optimal quantity is the critical fractile: order Q* such that P(demand ≤ Q*) = c_u/(c_u + c_o).\n\nWith normal demand (mean μ, sd σ) expected sales are μ − σ·L(z), with z = (Q − μ)/σ and L the standard normal loss function. This model uses time as the order quantity: at 'time' Q it computes the expected profit of ordering Q, so the chart is the profit curve. The normal distribution comes from a lookup table.\n\nReferences: Arrow, K. J., Harris, T., & Marschak, J. (1951). Optimal inventory policy. Econometrica, 19(3), 250–272; Porteus, E. L. (2002). Foundations of Stochastic Inventory Theory, ch. 1. Stanford University Press; Cachon, G., & Terwiesch, C. (2019). Matching Supply with Demand (4th ed.), ch. 14. McGraw-Hill\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The newsvendor problem balances the cost of ordering too little (lost margin c_u = price − cost) against ordering too much (c_o = cost − salvage). The optimal quantity is the critical fractile: order Q* such that P(demand ≤ Q*) = c_u/(c_u + c_o).\n\nWith normal demand (mean μ, sd σ) expected sales are μ − σ·L(z), with z = (Q − μ)/σ and L the standard normal loss function. This model uses time as the order quantity: at 'time' Q it computes the expected profit of ordering Q, so the chart is the profit curve. The normal distribution comes from a lookup table.",
  "references": [
   "Arrow, K. J., Harris, T., & Marschak, J. (1951). Optimal inventory policy. Econometrica, 19(3), 250–272",
   "Porteus, E. L. (2002). Foundations of Stochastic Inventory Theory, ch. 1. Stanford University Press",
   "Cachon, G., & Terwiesch, C. (2019). Matching Supply with Demand (4th ed.), ch. 14. McGraw-Hill"
  ],
  "exercises": [
   "At which Q is the expected profit highest? Is the stockout chance there 1 − critical fractile?",
   "When baking costs €2, should the bakery bake more or less than the mean demand?",
   "How much expected profit does the extra spread of demand cost?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Newsvendor: how much to order: a short tour",
   "steps": [
    {
     "title": "Newsvendor: how much to order",
     "text": "A bakery bakes bread every morning for an uncertain demand. Bread left over is sold off cheaply, bread short is lost profit. The model computes the expected profit for every order quantity and finds the best one.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The newsvendor problem balances the cost of ordering too little (lost margin c_u = price − cost) against ordering too much (c_o = cost − salvage). The optimal quantity is the critical fractile: order Q* such that P(demand ≤ Q*) = c_u/(c_u + c_o).",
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
     "ask": "Why does Expected profit of ordering Q [€] change like this?",
     "object": {
      "type": "chart",
      "variable": "expected_profit"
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
     "text": "Try these:\n\n1. At which Q is the expected profit highest? Is the stockout chance there 1 − critical fractile?\n2. When baking costs €2, should the bakery bake more or less than the mean demand?\n3. How much expected profit does the extra spread of demand cost?"
    }
   ]
  }
 }
}
