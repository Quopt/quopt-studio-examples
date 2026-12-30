{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "beer-game",
 "title": "Beer game: the bullwhip effect",
 "version": 1,
 "field": "business",
 "description": "Four firms pass orders up a beer supply chain. Customer demand doubles once, from 4 to 8 cases a week, yet orders at the factory swing far more. The model shows the bullwhip effect that Forrester and Sterman made famous.",
 "data": {
  "nodes": {
   "title": "Firms",
   "description": "The four firms of the chain, each starting with 12 cases in stock; costs per case per week as in the board game.",
   "licence": "LicenseRef-Facts",
   "attribution": "The beer game (MIT); Sterman, J. D. (1989), Management Science 35(3): 321–339",
   "embedded": {
    "columns": [
     "node",
     "initial_stock",
     "policy",
     "target",
     "reorder_point",
     "production_time",
     "holding_cost",
     "backlog_cost"
    ],
    "rows": [
     [
      "retailer",
      12,
      "order_up_to",
      "",
      "",
      "",
      0.5,
      1
     ],
     [
      "wholesaler",
      12,
      "order_up_to",
      "",
      "",
      "",
      0.5,
      1
     ],
     [
      "distributor",
      12,
      "order_up_to",
      "",
      "",
      "",
      0.5,
      1
     ],
     [
      "factory",
      12,
      "order_up_to",
      "",
      "",
      2,
      0.5,
      1
     ]
    ]
   }
  },
  "links": {
   "title": "Who supplies whom",
   "description": "Each firm ships to the next with a delay of 2 weeks.",
   "licence": "LicenseRef-Facts",
   "attribution": "The beer game (MIT); Sterman, J. D. (1989), Management Science 35(3): 321–339",
   "embedded": {
    "columns": [
     "from",
     "to",
     "lead_time"
    ],
    "rows": [
     [
      "wholesaler",
      "retailer",
      2
     ],
     [
      "distributor",
      "wholesaler",
      2
     ],
     [
      "factory",
      "distributor",
      2
     ]
    ]
   }
  },
  "demand": {
   "title": "Customer demand",
   "description": "Cases per week at the retailer: 4, then 8 from week 5.",
   "licence": "LicenseRef-Facts",
   "attribution": "The beer game (MIT); Sterman, J. D. (1989), Management Science 35(3): 321–339",
   "embedded": {
    "columns": [
     "node",
     "period",
     "demand"
    ],
    "rows": [
     [
      "retailer",
      1,
      4
     ],
     [
      "retailer",
      2,
      4
     ],
     [
      "retailer",
      3,
      4
     ],
     [
      "retailer",
      4,
      4
     ],
     [
      "retailer",
      5,
      8
     ],
     [
      "retailer",
      6,
      8
     ],
     [
      "retailer",
      7,
      8
     ],
     [
      "retailer",
      8,
      8
     ],
     [
      "retailer",
      9,
      8
     ],
     [
      "retailer",
      10,
      8
     ],
     [
      "retailer",
      11,
      8
     ],
     [
      "retailer",
      12,
      8
     ],
     [
      "retailer",
      13,
      8
     ],
     [
      "retailer",
      14,
      8
     ],
     [
      "retailer",
      15,
      8
     ],
     [
      "retailer",
      16,
      8
     ],
     [
      "retailer",
      17,
      8
     ],
     [
      "retailer",
      18,
      8
     ],
     [
      "retailer",
      19,
      8
     ],
     [
      "retailer",
      20,
      8
     ],
     [
      "retailer",
      21,
      8
     ],
     [
      "retailer",
      22,
      8
     ],
     [
      "retailer",
      23,
      8
     ],
     [
      "retailer",
      24,
      8
     ],
     [
      "retailer",
      25,
      8
     ],
     [
      "retailer",
      26,
      8
     ],
     [
      "retailer",
      27,
      8
     ],
     [
      "retailer",
      28,
      8
     ],
     [
      "retailer",
      29,
      8
     ],
     [
      "retailer",
      30,
      8
     ],
     [
      "retailer",
      31,
      8
     ],
     [
      "retailer",
      32,
      8
     ],
     [
      "retailer",
      33,
      8
     ],
     [
      "retailer",
      34,
      8
     ],
     [
      "retailer",
      35,
      8
     ],
     [
      "retailer",
      36,
      8
     ],
     [
      "retailer",
      37,
      8
     ],
     [
      "retailer",
      38,
      8
     ],
     [
      "retailer",
      39,
      8
     ],
     [
      "retailer",
      40,
      8
     ],
     [
      "retailer",
      41,
      8
     ],
     [
      "retailer",
      42,
      8
     ],
     [
      "retailer",
      43,
      8
     ],
     [
      "retailer",
      44,
      8
     ],
     [
      "retailer",
      45,
      8
     ],
     [
      "retailer",
      46,
      8
     ],
     [
      "retailer",
      47,
      8
     ],
     [
      "retailer",
      48,
      8
     ],
     [
      "retailer",
      49,
      8
     ],
     [
      "retailer",
      50,
      8
     ],
     [
      "retailer",
      51,
      8
     ],
     [
      "retailer",
      52,
      8
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "beer-game",
  "title": "Beer game: the bullwhip effect",
  "steps": [
   {
    "id": "n",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "nodes"
    }
   },
   {
    "id": "l",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "links"
    }
   },
   {
    "id": "d",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "demand"
    }
   },
   {
    "id": "chain",
    "module": "sim.supply_chain",
    "version": "1.0.0",
    "title": "52 weeks of the beer game",
    "inputs": {
     "nodes": "n.data",
     "links": "l.data",
     "demand": "d.data"
    },
    "params": {
     "periods": 52,
     "window": 4,
     "safety_factor": 0,
     "warm_up": 0,
     "seed": 1
    }
   },
   {
    "id": "orders",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Orders per firm, side by side",
    "inputs": {
     "data": "chain.data"
    },
    "params": {
     "rows": [
      "time"
     ],
     "key": "node",
     "values": "order",
     "fn": "sum"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Orders placed by each firm",
    "inputs": {
     "data": "orders.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "retailer",
      "wholesaler",
      "distributor",
      "factory"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In the beer game (developed at MIT in the 1960s) a retailer, wholesaler, distributor and factory each order from the next with a delay of two weeks. Each sees only the orders of its customer. When demand rises, each level orders more to restore its stock and to fill the pipeline, and forecasts from the orders it receives, so the swings grow upstream: the bullwhip effect.\n\nSterman (1989) showed that players ignore the orders already in the pipeline, which makes the swings worse. Lee, Padmanabhan and Whang (1997) named four causes: demand forecasting, order batching, price promotions and rationing. Sharing the shop's demand along the chain (information sharing) reduces the bullwhip. Here each firm orders up to a target with a moving-average forecast.\n\nReferences: Sterman, J. D. (1989). Modeling managerial behavior: misperceptions of feedback in a dynamic decision making experiment. Management Science, 35(3), 321–339; Lee, H. L., Padmanabhan, V., & Whang, S. (1997). The bullwhip effect in supply chains. Sloan Management Review, 38(3), 93–102; Forrester, J. W. (1961). Industrial Dynamics. MIT Press; Sterman, J. D. (2000). Business Dynamics: Systems Thinking and Modeling for a Complex World. McGraw-Hill, ch. 17–18\n\nData: Customer demand as in the classic board game (4, then 8 cases a week); the rest is made by the model.",
  "theory": "In the beer game (developed at MIT in the 1960s) a retailer, wholesaler, distributor and factory each order from the next with a delay of two weeks. Each sees only the orders of its customer. When demand rises, each level orders more to restore its stock and to fill the pipeline, and forecasts from the orders it receives, so the swings grow upstream: the bullwhip effect.\n\nSterman (1989) showed that players ignore the orders already in the pipeline, which makes the swings worse. Lee, Padmanabhan and Whang (1997) named four causes: demand forecasting, order batching, price promotions and rationing. Sharing the shop's demand along the chain (information sharing) reduces the bullwhip. Here each firm orders up to a target with a moving-average forecast.",
  "references": [
   "Sterman, J. D. (1989). Modeling managerial behavior: misperceptions of feedback in a dynamic decision making experiment. Management Science, 35(3), 321–339",
   "Lee, H. L., Padmanabhan, V., & Whang, S. (1997). The bullwhip effect in supply chains. Sloan Management Review, 38(3), 93–102",
   "Forrester, J. W. (1961). Industrial Dynamics. MIT Press",
   "Sterman, J. D. (2000). Business Dynamics: Systems Thinking and Modeling for a Complex World. McGraw-Hill, ch. 17–18"
  ],
  "exercises": [
   "How high do the factory's orders peak, against a customer demand of 8?",
   "Read the bullwhip column in the summary: how does it grow up the chain?",
   "Switch on share_demand in the chain step. How much smaller is the factory's bullwhip?"
  ],
  "data": "Customer demand as in the classic board game (4, then 8 cases a week); the rest is made by the model."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Beer game: the bullwhip effect: a short tour",
   "steps": [
    {
     "title": "Beer game: the bullwhip effect",
     "text": "Four firms pass orders up a beer supply chain. Customer demand doubles once, from 4 to 8 cases a week, yet orders at the factory swing far more. The model shows the bullwhip effect that Forrester and Sterman made famous.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In the beer game (developed at MIT in the 1960s) a retailer, wholesaler, distributor and factory each order from the next with a delay of two weeks. Each sees only the orders of its customer. When demand rises, each level orders more to restore its stock and to fill the pipeline, and forecasts from the orders it receives, so the swings grow upstream: the bullwhip effect.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "chain"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How high do the factory's orders peak, against a customer demand of 8?\n2. Read the bullwhip column in the summary: how does it grow up the chain?\n3. Switch on share_demand in the chain step. How much smaller is the factory's bullwhip?"
    }
   ]
  }
 }
}
