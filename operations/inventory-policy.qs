{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "inventory-policy",
 "title": "Inventory: reorder point and order-up-to level",
 "version": 1,
 "field": "operations",
 "description": "A shop sells about 20 units a day with random demand and reorders from a supplier who delivers in 3 days. An (s, S) policy orders up to S when stock falls below s. The model shows the trade-off between stock and stockouts.",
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
