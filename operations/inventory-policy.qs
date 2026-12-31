{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "inventory-policy",
 "title": "Inventory: reorder point and order-up-to level",
 "version": 1,
 "field": "operations",
 "description": "A shop sells about 20 units a day with random demand and reorders from a supplier who delivers in 3 days. An (s, S) policy orders up to S when stock falls below s. The model shows the trade-off between stock and stockouts. This example was made with AI. It is for educational purposes only.",
 "data": {
  "nodes": {
   "title": "Shop and supplier",
   "description": "The shop orders up to 140 when stock falls below 75; the supplier always has stock.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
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
      "shop",
      100,
      "s_S",
      140,
      75,
      "",
      0.1,
      2
     ],
     [
      "supplier",
      10000,
      "base_stock",
      10000,
      "",
      0,
      0,
      0
     ]
    ]
   }
  },
  "links": {
   "title": "Delivery",
   "description": "Delivery takes 3 days.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "lead_time"
    ],
    "rows": [
     [
      "supplier",
      "shop",
      3
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "inventory-policy",
  "title": "Inventory: reorder point and order-up-to level",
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
    "id": "chain",
    "module": "sim.supply_chain",
    "version": "1.0.0",
    "title": "A year of daily stock",
    "inputs": {
     "nodes": "n.data",
     "links": "l.data"
    },
    "params": {
     "periods": 365,
     "demand_mean": 20,
     "demand_sd": 6,
     "warm_up": 10,
     "seed": 1
    }
   },
   {
    "id": "shop_cost",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The shop",
    "inputs": {
     "data": "chain.summary"
    },
    "params": {
     "where": [
      {
       "column": "node",
       "op": "==",
       "value": "shop"
      }
     ]
    }
   },
   {
    "id": "shop",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The shop only",
    "inputs": {
     "data": "chain.data"
    },
    "params": {
     "where": [
      {
       "column": "node",
       "op": "==",
       "value": "shop"
      }
     ]
    }
   },
   {
    "id": "days_shop_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What went well each day",
    "inputs": {
     "data": "shop.data"
    },
    "params": {
     "name": "missed",
     "expr": "min(demand, backlog)"
    }
   },
   {
    "id": "days_shop_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What went well each day",
    "inputs": {
     "data": "days_shop_1.data"
    },
    "params": {
     "name": "served",
     "expr": "demand - missed"
    }
   },
   {
    "id": "days_shop_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What went well each day",
    "inputs": {
     "data": "days_shop_2.data"
    },
    "params": {
     "name": "net",
     "expr": "stock - backlog"
    }
   },
   {
    "id": "days_shop_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What went well each day",
    "inputs": {
     "data": "days_shop_3.data"
    },
    "params": {
     "name": "ordered",
     "expr": "1 if order > 0 else 0"
    }
   },
   {
    "id": "days_shop",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What went well each day",
    "inputs": {
     "data": "days_shop_4.data"
    },
    "params": {
     "name": "short",
     "expr": "1 if backlog > 0 else 0"
    }
   },
   {
    "id": "quarter",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The first sixty days",
    "inputs": {
     "data": "days_shop.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": "<=",
       "value": 60
      }
     ]
    }
   },
   {
    "id": "c_demand",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Asked for",
    "inputs": {
     "data": "quarter.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "demand"
     ],
     "type": "line",
     "names": [
      {
       "column": "demand",
       "name": "Asked for"
      }
     ],
     "colours": [
      {
       "name": "demand",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Units asked for per day, the first 60 days"
    }
   },
   {
    "id": "c_order",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Ordered",
    "inputs": {
     "data": "quarter.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "order"
     ],
     "type": "line",
     "names": [
      {
       "column": "order",
       "name": "Ordered"
      }
     ],
     "colours": [
      {
       "name": "order",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Units ordered per day, the first 60 days"
    }
   },
   {
    "id": "c_net",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "On the shelf (below zero: customers waiting)",
    "inputs": {
     "data": "quarter.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "net"
     ],
     "type": "line",
     "names": [
      {
       "column": "net",
       "name": "On the shelf (below zero: customers waiting)"
      }
     ],
     "colours": [
      {
       "name": "net",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Units on the shelf, the first 60 days. Below zero customers are waiting"
    }
   },
   {
    "id": "counted",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Without the first ten days",
    "inputs": {
     "data": "days_shop.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">",
       "value": 10
      }
     ]
    }
   },
   {
    "id": "sum",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The whole year",
    "inputs": {
     "data": "counted.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "served",
       "name": "served"
      },
      {
       "fn": "sum",
       "column": "demand",
       "name": "demand"
      },
      {
       "fn": "mean",
       "column": "stock",
       "name": "stock"
      },
      {
       "fn": "sum",
       "column": "ordered",
       "name": "orders"
      },
      {
       "fn": "sum",
       "column": "short",
       "name": "short"
      }
     ]
    }
   },
   {
    "id": "result",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Share sold straight from the shelf",
    "inputs": {
     "data": "sum.data"
    },
    "params": {
     "name": "good",
     "expr": "served / demand"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Stock, backorders and orders at the shop",
    "inputs": {
     "data": "shop.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "stock",
      "backlog",
      "order"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In an (s, S) policy the stock is checked every day: below the reorder point s an order brings the position (stock plus on order) up to S. The reorder point covers demand during the lead time plus safety stock: s = μ_L + z·σ_L, with z set by the wanted service level (1.65 for 95 %).\n\nHigher safety stock means fewer stockouts but more money tied up in stock. Scarf (1960) proved that (s, S) policies are optimal for a wide class of inventory problems. The summary gives the fill rate (share of demand served from stock) and the mean stock.\n\nReferences: Scarf, H. (1960). The optimality of (S, s) policies in the dynamic inventory problem. In K. Arrow, S. Karlin & P. Suppes (Eds.), Mathematical Methods in the Social Sciences. Stanford University Press; Silver, E. A., Pyke, D. F., & Thomas, D. J. (2017). Inventory and Production Management in Supply Chains (4th ed.), ch. 6–7. CRC Press\n\nData: Demand is drawn by the model (normal, mean 20, sd 6 a day).",
  "theory": "In an (s, S) policy the stock is checked every day: below the reorder point s an order brings the position (stock plus on order) up to S. The reorder point covers demand during the lead time plus safety stock: s = μ_L + z·σ_L, with z set by the wanted service level (1.65 for 95 %).\n\nHigher safety stock means fewer stockouts but more money tied up in stock. Scarf (1960) proved that (s, S) policies are optimal for a wide class of inventory problems. The summary gives the fill rate (share of demand served from stock) and the mean stock.",
  "references": [
   "Scarf, H. (1960). The optimality of (S, s) policies in the dynamic inventory problem. In K. Arrow, S. Karlin & P. Suppes (Eds.), Mathematical Methods in the Social Sciences. Stanford University Press",
   "Silver, E. A., Pyke, D. F., & Thomas, D. J. (2017). Inventory and Production Management in Supply Chains (4th ed.), ch. 6–7. CRC Press"
  ],
  "exercises": [
   "What is the fill rate with s = 75? Demand in 4 days (lead time plus the review day) is about 80 ± 12.",
   "Raise the reorder point to 95. How much does the fill rate improve, and how much does mean stock grow?",
   "Make the order-up-to level 300. What happens to the number of orders and to the stock?"
  ],
  "data": "Demand is drawn by the model (normal, mean 20, sd 6 a day)."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "reorder",
    "label": "Order below (s)",
    "cell": {
     "data": "nodes",
     "row": {
      "node": "shop"
     },
     "column": "reorder_point"
    },
    "min": 40,
    "max": 135,
    "step": 5,
    "unit": "units",
    "note": "Start value 75."
   },
   {
    "id": "upto",
    "label": "Order up to (S)",
    "cell": {
     "data": "nodes",
     "row": {
      "node": "shop"
     },
     "column": "target"
    },
    "min": 140,
    "max": 400,
    "step": 10,
    "unit": "units",
    "note": "Start value 140."
   },
   {
    "id": "lead",
    "label": "Delivery time",
    "cell": {
     "data": "links",
     "row": {
      "from": "supplier",
      "to": "shop"
     },
     "column": "lead_time"
    },
    "min": 1,
    "max": 6,
    "step": 1,
    "unit": "days",
    "note": "Start value 3."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Never sold out, but not too full\n\n*This example was made with AI. It is for educational purposes only.*\n\nA shop sells about 20 units a day, one day 10 and the next 30. The supplier needs three days. Order too late and customers stand in front of an empty shelf. Order too much and your money is lying on the shelf. When do you order?\n\n**What you learn here:** how a shop decides when to order and how much, what safety stock is for, and why 100% certainty is so expensive."
   },
   {
    "type": "chart",
    "step": "c_net"
   },
   {
    "type": "text",
    "text": "A saw blade. The stock goes down a bit every day, then a delivery comes and it jumps up. Where the line dips below zero, the shop had to say no to someone."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe shop follows a simple rule, called **(s, S)**:\n\n1. Count every day what you have plus what is on its way.\n2. Is that less than **s**, 75 in the beginning? Then order until you are at **S**, 140.\n\nHow do you choose s? Between ordering and the delivery you go on selling. In four days that is about 80 units: three days on the way and the day until the next count. If s is 80 you therefore run short about half of the times. What you add on top of that is called **safety stock**. It is there only for the bad days.\n\nThe model runs through a whole year, day by day."
   },
   {
    "type": "text",
    "text": "## You are the manager\n\nPredict first, then move the sliders.\n\n1. Raise s to 95. How many customers get their unit straight away now? And how much more stock is that?\n2. Now go to 115. What do you gain from the second step of 20?\n3. Set S to 300. What happens to the number of orders and to the stock?\n4. The delivery takes one day instead of three. How far down can s go?"
   },
   {
    "type": "sliders",
    "text": "**Sold straight from the shelf:** {{result.good | percent | decimals 1 | thousands}}, with your choices **{{result.good | choices | percent | decimals 1 | thousands}}**\n\n**Days on which someone had to wait:** {{result.short | decimals 0 | thousands}}, with your choices **{{result.short | choices | decimals 0 | thousands}}**\n\n**Average stock:** {{result.stock | decimals 0 | thousands}} units, with your choices **{{result.stock | choices | decimals 0 | thousands}} units**\n\n**Orders a year:** {{result.orders | decimals 0 | thousands}}, with your choices **{{result.orders | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_net"
   },
   {
    "type": "chart",
    "step": "c_order"
   },
   {
    "type": "chart",
    "step": "c_demand"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe first extra safety stock helps a lot, the last not at all, because really bad days are rare. Every extra per cent of certainty costs more than the one before. That is why no shop promises that it never sells out. A faster supplier gives you the same certainty with less stock."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 20 a day, delivery in 5 days, plus one day until the count. How much do you sell in that time? *(120.)*\n2. **By hand:** safety stock for 95%: 1.65 × 6 × √4. *(20 units.)*\n3. **Ask:** ask in a shop when they order and how much. What do they do when it is going to be a hot day?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nDemand is the same all year round, with no weekend and no season. The supplier always has enough. Customers wait patiently; in reality some go to the shop next door."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Scarf, H. (1960). The optimality of (S, s) policies in the dynamic inventory problem. In K. Arrow, S. Karlin, & P. Suppes (Eds.), *Mathematical Methods in the Social Sciences*. Stanford University Press.\n\n**The theory**\n\n- MIT OpenCourseWare, [Logistics systems: inventory with uncertain demand](https://ocw.mit.edu/courses/esd-260j-logistics-systems-fall-2006/8b53c45fd26ffff706d815131e8d177e_lect11.pdf). Lecture notes.\n\n**Going further**\n\n- Silver, E. A., Pyke, D. F., & Thomas, D. J. (2017). *Inventory and Production Management in Supply Chains* (4th ed.), chapters 6–7. CRC Press."
   }
  ],
  "questions": [
   {
    "question": "Why not order a bit every day?",
    "answer": "You can, and supermarkets do. But every order costs something: a truck, paperwork, unpacking. If that is expensive, you order less often and more at a time."
   },
   {
    "question": "What is the best certainty?",
    "answer": "That depends on what missing a sale costs. A pharmacy with insulin wants to be nearly 100% sure. For a T-shirt in an odd colour 90% is fine. The example with the bakery calculates that choice."
   },
   {
    "question": "Why did shops run out of toilet paper in 2020?",
    "answer": "The rule assumes that demand goes on as before. When everyone suddenly buys double, no safety stock is large enough, and the supplier has the same problem."
   }
  ],
  "tour": {
   "title": "Inventory: reorder point and order-up-to level: a short tour",
   "steps": [
    {
     "title": "Inventory: reorder point and order-up-to level",
     "text": "A shop sells about 20 units a day with random demand and reorders from a supplier who delivers in 3 days. An (s, S) policy orders up to S when stock falls below s. The model shows the trade-off between stock and stockouts.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In an (s, S) policy the stock is checked every day: below the reorder point s an order brings the position (stock plus on order) up to S. The reorder point covers demand during the lead time plus safety stock: s = μ_L + z·σ_L, with z set by the wanted service level (1.65 for 95 %).",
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
     "text": "Try these:\n\n1. What is the fill rate with s = 75? Demand in 4 days (lead time plus the review day) is about 80 ± 12.\n2. Raise the reorder point to 95. How much does the fill rate improve, and how much does mean stock grow?\n3. Make the order-up-to level 300. What happens to the number of orders and to the stock?"
    }
   ]
  }
 }
}
