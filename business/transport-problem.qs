{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "transport-problem",
 "title": "Transportation problem: shipping at lowest cost",
 "version": 1,
 "field": "business",
 "description": "Three warehouses supply four cities. Each route has its own cost per pallet. Which shipments meet every city's demand at the lowest total cost? The classic transportation problem as a linear program.",
 "data": {
  "variables": {
   "title": "Routes",
   "description": "One variable per route with its cost per pallet; illustrative costs.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "objective",
     "lower",
     "doc"
    ],
    "rows": [
     [
      "gro_ams",
      18,
      0,
      "Pallets from Groningen to Amsterdam (€18 each)"
     ],
     [
      "gro_rot",
      24,
      0,
      "Pallets from Groningen to Rotterdam (€24 each)"
     ],
     [
      "gro_utr",
      19,
      0,
      "Pallets from Groningen to Utrecht (€19 each)"
     ],
     [
      "gro_ein",
      26,
      0,
      "Pallets from Groningen to Eindhoven (€26 each)"
     ],
     [
      "ven_ams",
      18,
      0,
      "Pallets from Venlo to Amsterdam (€18 each)"
     ],
     [
      "ven_rot",
      15,
      0,
      "Pallets from Venlo to Rotterdam (€15 each)"
     ],
     [
      "ven_utr",
      13,
      0,
      "Pallets from Venlo to Utrecht (€13 each)"
     ],
     [
      "ven_ein",
      6,
      0,
      "Pallets from Venlo to Eindhoven (€6 each)"
     ],
     [
      "zwo_ams",
      11,
      0,
      "Pallets from Zwolle to Amsterdam (€11 each)"
     ],
     [
      "zwo_rot",
      14,
      0,
      "Pallets from Zwolle to Rotterdam (€14 each)"
     ],
     [
      "zwo_utr",
      9,
      0,
      "Pallets from Zwolle to Utrecht (€9 each)"
     ],
     [
      "zwo_ein",
      14,
      0,
      "Pallets from Zwolle to Eindhoven (€14 each)"
     ]
    ]
   }
  },
  "constraints": {
   "title": "Supply and demand",
   "description": "Each warehouse ships at most its stock; each city gets at least what it needs.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "expression"
    ],
    "rows": [
     [
      "supply_Groningen",
      "gro_ams + gro_rot + gro_utr + gro_ein <= 300"
     ],
     [
      "supply_Venlo",
      "ven_ams + ven_rot + ven_utr + ven_ein <= 400"
     ],
     [
      "supply_Zwolle",
      "zwo_ams + zwo_rot + zwo_utr + zwo_ein <= 200"
     ],
     [
      "demand_Amsterdam",
      "gro_ams + ven_ams + zwo_ams >= 250"
     ],
     [
      "demand_Rotterdam",
      "gro_rot + ven_rot + zwo_rot >= 300"
     ],
     [
      "demand_Utrecht",
      "gro_utr + ven_utr + zwo_utr >= 150"
     ],
     [
      "demand_Eindhoven",
      "gro_ein + ven_ein + zwo_ein >= 200"
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "transport-problem",
  "title": "Transportation problem: shipping at lowest cost",
  "steps": [
   {
    "id": "v",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "variables"
    }
   },
   {
    "id": "c",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constraints"
    }
   },
   {
    "id": "lp",
    "module": "opt.linear",
    "version": "1.0.0",
    "title": "Cheapest shipments",
    "inputs": {
     "variables": "v.data",
     "constraints": "c.data"
    },
    "params": {
     "direction": "minimise"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Hitchcock (1941) formulated the transportation problem: ship x_ij units from supply point i to demand point j at cost c_ij, minimise Σ c_ij·x_ij, ship no more than each supply and at least each demand.\n\nThe optimum uses at most (supplies + demands − 1) routes. The shadow prices of the demand constraints are the marginal cost of serving one more pallet in each city, and of the supplies the value of one more pallet in each warehouse. The same structure solves assignment, distribution and many scheduling problems.\n\nReferences: Hitchcock, F. L. (1941). The distribution of a product from several sources to numerous localities. Journal of Mathematics and Physics, 20, 224–230; Koopmans, T. C. (1949). Optimum utilization of the transportation system. Econometrica, 17, 136–146; Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill, ch. 9\n\nData: Illustrative stocks, demands and costs per pallet.",
  "theory": "Hitchcock (1941) formulated the transportation problem: ship x_ij units from supply point i to demand point j at cost c_ij, minimise Σ c_ij·x_ij, ship no more than each supply and at least each demand.\n\nThe optimum uses at most (supplies + demands − 1) routes. The shadow prices of the demand constraints are the marginal cost of serving one more pallet in each city, and of the supplies the value of one more pallet in each warehouse. The same structure solves assignment, distribution and many scheduling problems.",
  "references": [
   "Hitchcock, F. L. (1941). The distribution of a product from several sources to numerous localities. Journal of Mathematics and Physics, 20, 224–230",
   "Koopmans, T. C. (1949). Optimum utilization of the transportation system. Econometrica, 17, 136–146",
   "Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill, ch. 9"
  ],
  "exercises": [
   "Which routes are used? Is it at most 3 + 4 − 1 = 6?",
   "What does one more pallet for Rotterdam cost (its shadow price)?",
   "Close the route from Venlo to Eindhoven (upper 0). How much more does it cost?"
  ],
  "data": "Illustrative stocks, demands and costs per pallet."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Transportation problem: shipping at lowest cost: a short tour",
   "steps": [
    {
     "title": "Transportation problem: shipping at lowest cost",
     "text": "Three warehouses supply four cities. Each route has its own cost per pallet. Which shipments meet every city's demand at the lowest total cost? The classic transportation problem as a linear program.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Hitchcock (1941) formulated the transportation problem: ship x_ij units from supply point i to demand point j at cost c_ij, minimise Σ c_ij·x_ij, ship no more than each supply and at least each demand.",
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
      "id": "lp"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which routes are used? Is it at most 3 + 4 − 1 = 6?\n2. What does one more pallet for Rotterdam cost (its shadow price)?\n3. Close the route from Venlo to Eindhoven (upper 0). How much more does it cost?"
    }
   ]
  }
 }
}
