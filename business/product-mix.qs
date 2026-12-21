{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "product-mix",
 "title": "Product mix: linear programming",
 "version": 1,
 "field": "business",
 "description": "A glass factory makes doors and windows in three plants with limited hours. Which mix gives the most profit, and what is an extra hour in each plant worth? The Wyndor Glass problem from the textbook.",
 "data": {
  "variables": {
   "title": "Products",
   "description": "Decision variables with their profit per batch.",
   "attribution": "Hillier & Lieberman, Introduction to Operations Research, the Wyndor Glass example",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "name",
     "objective",
     "lower",
     "upper",
     "type",
     "doc"
    ],
    "rows": [
     [
      "doors",
      3,
      0,
      null,
      "continuous",
      "Batches of doors per week (profit 3 thousand per batch)"
     ],
     [
      "windows",
      5,
      0,
      null,
      "continuous",
      "Batches of windows per week (profit 5 thousand per batch)"
     ]
    ]
   }
  },
  "constraints": {
   "title": "Plant hours",
   "description": "Hours per batch and hours available per plant per week.",
   "attribution": "Hillier & Lieberman, Introduction to Operations Research, the Wyndor Glass example",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "name",
     "expression"
    ],
    "rows": [
     [
      "plant_1",
      "doors <= 4"
     ],
     [
      "plant_2",
      "2 windows <= 12"
     ],
     [
      "plant_3",
      "3 doors + 2 windows <= 18"
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "product-mix",
  "title": "Product mix: linear programming",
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
    "title": "Most profitable mix",
    "inputs": {
     "variables": "v.data",
     "constraints": "c.data"
    },
    "params": {
     "direction": "maximise"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Linear programming (Dantzig 1947) maximises a linear objective under linear constraints. Wyndor Glass makes doors (x₁, profit 3 per batch) and windows (x₂, profit 5): plant 1 has 4 hours (x₁ ≤ 4), plant 2 12 hours (2x₂ ≤ 12), plant 3 18 hours (3x₁ + 2x₂ ≤ 18).\n\nThe optimum lies at a corner of the feasible region: x₁ = 2, x₂ = 6, profit 36. The shadow price of a constraint is the extra profit of one more unit of it: an hour in plant 2 is worth 1.5, in plant 3 worth 1, in plant 1 nothing, because it has hours left. Shadow prices tell a manager where extra capacity pays.\n\nReferences: Dantzig, G. B. (1963). Linear Programming and Extensions. Princeton University Press; Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill, ch. 3–4 (the Wyndor Glass example)\n\nData: The textbook's numbers (Hillier & Lieberman); facts of a published example.",
  "theory": "Linear programming (Dantzig 1947) maximises a linear objective under linear constraints. Wyndor Glass makes doors (x₁, profit 3 per batch) and windows (x₂, profit 5): plant 1 has 4 hours (x₁ ≤ 4), plant 2 12 hours (2x₂ ≤ 12), plant 3 18 hours (3x₁ + 2x₂ ≤ 18).\n\nThe optimum lies at a corner of the feasible region: x₁ = 2, x₂ = 6, profit 36. The shadow price of a constraint is the extra profit of one more unit of it: an hour in plant 2 is worth 1.5, in plant 3 worth 1, in plant 1 nothing, because it has hours left. Shadow prices tell a manager where extra capacity pays.",
  "references": [
   "Dantzig, G. B. (1963). Linear Programming and Extensions. Princeton University Press",
   "Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill, ch. 3–4 (the Wyndor Glass example)"
  ],
  "exercises": [
   "Which plants are binding, and what is one more hour in each worth?",
   "Raise the profit of doors to 8. Does the best mix change?",
   "Give plant 2 four more hours. Does the profit rise by 4 × 1.5?"
  ],
  "data": "The textbook's numbers (Hillier & Lieberman); facts of a published example."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Product mix: linear programming: a short tour",
   "steps": [
    {
     "title": "Product mix: linear programming",
     "text": "A glass factory makes doors and windows in three plants with limited hours. Which mix gives the most profit, and what is an extra hour in each plant worth? The Wyndor Glass problem from the textbook.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Linear programming (Dantzig 1947) maximises a linear objective under linear constraints. Wyndor Glass makes doors (x₁, profit 3 per batch) and windows (x₂, profit 5): plant 1 has 4 hours (x₁ ≤ 4), plant 2 12 hours (2x₂ ≤ 12), plant 3 18 hours (3x₁ + 2x₂ ≤ 18).",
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
     "text": "Try these:\n\n1. Which plants are binding, and what is one more hour in each worth?\n2. Raise the profit of doors to 8. Does the best mix change?\n3. Give plant 2 four more hours. Does the profit rise by 4 × 1.5?"
    }
   ]
  }
 }
}
