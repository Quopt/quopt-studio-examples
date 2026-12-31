{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "beer-game",
 "title": "Beer game: the bullwhip effect",
 "version": 1,
 "field": "business",
 "description": "Four firms pass orders up a beer supply chain. Customer demand doubles once, from 4 to 8 cases a week, yet orders at the factory swing far more. The model shows the bullwhip effect that Forrester and Sterman made famous. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "What customers do and how long a delivery takes.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "new_demand",
      8
     ],
     [
      "weeks",
      2
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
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
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices, in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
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
    "id": "l_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Delivery times with your choices: the choices next to it",
    "inputs": {
     "left": "l.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "l_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Delivery times with your choices",
    "inputs": {
     "data": "l_ready_c.data"
    },
    "params": {
     "name": "lead_time",
     "expr": "weeks"
    }
   },
   {
    "id": "l_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Delivery times with your choices",
    "inputs": {
     "data": "l_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "from"
      },
      {
       "column": "to"
      },
      {
       "column": "lead_time"
      }
     ]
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
    "id": "d_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Demand with your choices",
    "inputs": {
     "left": "d.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "d_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Demand after the change",
    "inputs": {
     "data": "d_c.data"
    },
    "params": {
     "name": "demand",
     "expr": "demand if demand < 8 else new_demand"
    }
   },
   {
    "id": "d_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Demand for the chain",
    "inputs": {
     "data": "d_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "node"
      },
      {
       "column": "period"
      },
      {
       "column": "demand"
      }
     ]
    }
   },
   {
    "id": "open",
    "module": "sim.supply_chain",
    "version": "1.0.0",
    "title": "The same chain, but everyone sees what the shop sells",
    "inputs": {
     "nodes": "n.data",
     "links": "l_ready.data",
     "demand": "d_ready.data"
    },
    "params": {
     "periods": 52,
     "window": 4,
     "safety_factor": 0,
     "warm_up": 0,
     "seed": 1,
     "share_demand": true
    }
   },
   {
    "id": "open_orders",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Orders when everyone sees the sales",
    "inputs": {
     "data": "open.data"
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
    "id": "open_cost",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Costs when everyone sees the sales",
    "inputs": {
     "data": "open.summary"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "cost",
       "name": "total"
      }
     ]
    }
   },
   {
    "id": "open_tops",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The largest order when everyone sees the sales",
    "inputs": {
     "data": "open.data"
    },
    "params": {
     "group_by": [
      "node"
     ],
     "aggregates": [
      {
       "fn": "max",
       "column": "order",
       "name": "largest"
      }
     ]
    }
   },
   {
    "id": "open_f",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The factory, when everyone sees the sales",
    "inputs": {
     "data": "open_tops.data"
    },
    "params": {
     "where": [
      {
       "column": "node",
       "op": "==",
       "value": "factory"
      }
     ]
    }
   },
   {
    "id": "chain",
    "module": "sim.supply_chain",
    "version": "1.0.0",
    "title": "52 weeks of the beer game",
    "inputs": {
     "nodes": "n.data",
     "links": "l_ready.data",
     "demand": "d_ready.data"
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
    "id": "cost",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Costs of the whole chain",
    "inputs": {
     "data": "chain.summary"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "cost",
       "name": "total"
      }
     ]
    }
   },
   {
    "id": "tops",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The largest order of each link",
    "inputs": {
     "data": "chain.data"
    },
    "params": {
     "group_by": [
      "node"
     ],
     "aggregates": [
      {
       "fn": "max",
       "column": "order",
       "name": "largest"
      },
      {
       "fn": "max",
       "column": "stock",
       "name": "stock"
      },
      {
       "fn": "max",
       "column": "backlog",
       "name": "backlog"
      }
     ]
    }
   },
   {
    "id": "tops_t",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The largest order of each link",
    "inputs": {
     "data": "tops.data"
    },
    "params": {
     "name": "one",
     "expr": "1"
    }
   },
   {
    "id": "top",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Side by side",
    "inputs": {
     "data": "tops_t.data"
    },
    "params": {
     "rows": [
      "one"
     ],
     "key": "node",
     "values": "largest",
     "fn": "first"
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
    "id": "c_r",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Shop",
    "inputs": {
     "data": "orders.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "retailer"
     ],
     "type": "line",
     "names": [
      {
       "column": "retailer",
       "name": "Shop"
      }
     ],
     "colours": [
      {
       "name": "retailer",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Crates the shop orders, per week"
    }
   },
   {
    "id": "c_f",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Factory",
    "inputs": {
     "data": "orders.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "factory"
     ],
     "type": "line",
     "names": [
      {
       "column": "factory",
       "name": "Factory"
      }
     ],
     "colours": [
      {
       "name": "factory",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Crates the factory decides to brew, per week"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Orders of the four",
    "inputs": {
     "data": "orders.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "factory",
      "distributor",
      "wholesaler",
      "retailer"
     ],
     "type": "lines",
     "names": [
      {
       "column": "factory",
       "name": "Factory"
      },
      {
       "column": "distributor",
       "name": "Distributor"
      },
      {
       "column": "wholesaler",
       "name": "Wholesaler"
      },
      {
       "column": "retailer",
       "name": "Shop"
      }
     ],
     "colours": [
      {
       "name": "factory",
       "colour": "orange"
      },
      {
       "name": "distributor",
       "colour": "purple"
      },
      {
       "name": "wholesaler",
       "colour": "blue"
      },
      {
       "name": "retailer",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Crates ordered per week"
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With and without a view of the sales",
    "inputs": {
     "left": "orders.data",
     "right": "open_orders.data"
    },
    "params": {
     "on": [
      "time"
     ],
     "how": "inner",
     "suffix": "_open"
    }
   },
   {
    "id": "c_open",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Factory that sees the sales",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "factory_open"
     ],
     "type": "line",
     "names": [
      {
       "column": "factory_open",
       "name": "Factory that sees the sales"
      }
     ],
     "colours": [
      {
       "name": "factory_open",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Crates the factory decides to brew when it sees what the shop sells, per week"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "new_demand",
    "label": "Crates customers want from now on",
    "cell": {
     "data": "choices",
     "row": {
      "name": "new_demand"
     },
     "column": "value"
    },
    "min": 8,
    "max": 20,
    "step": 1,
    "unit": "a week",
    "note": "It was 4. Start value 8."
   },
   {
    "id": "weeks",
    "label": "Weeks between ordering and receiving",
    "cell": {
     "data": "choices",
     "row": {
      "name": "weeks"
     },
     "column": "value"
    },
    "min": 1,
    "max": 4,
    "step": 1,
    "unit": "weeks",
    "note": "Start value 2, for every link."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Four more crates, and the factory goes crazy\n\n*This example was made with AI. It is for educational purposes only.*\n\nCustomers have always bought 4 crates of beer a week. From one week to the next it becomes {{choice_row.new_demand | decimals 0 | thousands}}, and it stays there. That is all that happens. But at one point the factory decides to brew {{top.factory | decimals 0 | thousands}} crates in a week, and a little later none at all. Nobody does anything stupid. Then who did it?\n\n**What you learn here:** why small changes in the shop become large swings at the factory, and what helps against them."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "Each link swings further than the one before it. And look at the timing: the wave comes to the factory last, when the shop has long been calm."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nFour companies in a row: shop, wholesaler, distributor, factory. Each week each of them does the same:\n\n1. Deliver what is asked, if there is enough.\n2. Estimate the demand: the average of the last four weeks.\n3. Order enough to cover the delivery time and to fill up the stock.\n\nSuppose the shop sells four more. It orders four more, **plus** extra to be prepared for the weeks to come. The wholesaler sees only that large order and thinks that demand has risen that much. So it adds something on top as well. And so on. This is called the **bullwhip effect**: a small flick of the hand makes the tip crack."
   },
   {
    "type": "text",
    "text": "## Try to calm the chain down\n\nPredict first, then move the sliders.\n\n1. Make deliveries faster: 1 week. How large is the largest order of the factory now?\n2. Make them slower: 4 weeks, as from the other side of the world. And now?\n3. Compare the two factories in the result: one sees only orders, the other sees what the shop sells. What does that knowledge save?"
   },
   {
    "type": "sliders",
    "text": "**Largest order at the factory:** {{top.factory | decimals 0 | thousands}} crates, with your choices **{{top.factory | choices | decimals 0 | thousands}} crates**\n\n**The same, if it sees what the shop sells:** {{open_f.largest | decimals 0 | thousands}} crates, with your choices **{{open_f.largest | choices | decimals 0 | thousands}} crates**\n\n**Costs of all four in a year:** {{cost.total | decimals 0 | thousands}}, with your choices **{{cost.total | choices | decimals 0 | thousands}}**\n\n**The same, if everyone sees the sales:** {{open_cost.total | decimals 0 | thousands}}, with your choices **{{open_cost.total | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_f"
   },
   {
    "type": "chart",
    "step": "c_open"
   },
   {
    "type": "chart",
    "step": "c_r"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nNobody in the chain is wrong. The structure makes the swings: delays, and not knowing what is happening further down. So looking for a culprit does not help. Faster deliveries and sharing information do."
   },
   {
    "type": "text",
    "text": "## Questions\n\nThink of your own answer first. Then open the question."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Work it out yourself\n\n1. **By hand:** the shop sells 4 more a week and wants to have stock for three weeks. How much more does it order in the first week? *(4 + 3 × 4 = 16.)*\n2. **By hand:** the wholesaler sees that 16 more and does the same. *(16 + 3 × 16 = 64.)*\n3. **Play it:** play the real beer game with four teams and pieces of paper. Nobody may talk."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe factory can brew any amount here. There are no offers and no fear of scarcity. The computer remembers exactly what is on its way, and people do not."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Sterman, J. D. (1989). Modeling managerial behavior: misperceptions of feedback in a dynamic decision making experiment. *Management Science*, 35(3), 321–339.\n- Forrester, J. W. (1961). *Industrial Dynamics*. MIT Press.\n\n**The theory**\n\n- Sterman, J. D. [Teaching takes off: flight simulators for management education](https://web.mit.edu/jsterman/www/SDG/beergame.html). How to play the beer game.\n\n**Going further**\n\n- Lee, H. L., Padmanabhan, V., & Whang, S. (1997). The bullwhip effect in supply chains. *Sloan Management Review*, 38(3), 93–102.\n- Forio, [Bullwhips and beer](https://forio.com/about/blog/bullwhips-and-beer). With a game to play online."
   }
  ],
  "questions": [
   {
    "question": "What do people do when they play this game?",
    "answer": "Worse than the computer. They forget the crates that are already on their way and order again. John Sterman had hundreds of people play it: the costs were ten times higher than needed. Afterwards almost everyone blamed the customers."
   },
   {
    "question": "Does it happen in real life?",
    "answer": "Procter & Gamble saw it with nappies. Babies use the same number every week, but the orders to the factories jumped up and down. In 2021 the same happened with computer chips."
   },
   {
    "question": "What makes it worse?",
    "answer": "Offers, because then everyone buys at once. Ordering only once a month. And scarcity: if you fear that you will get only half, you order double."
   }
  ],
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
