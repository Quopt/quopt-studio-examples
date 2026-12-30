{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "staff-rostering",
 "title": "Staff rostering: five days on, two off",
 "version": 1,
 "field": "business",
 "description": "A hospital ward needs a different number of nurses each day. Every nurse works five days in a row and then has two days off. How few nurses cover the week? An integer linear program.",
 "data": {
  "variables": {
   "title": "Start days",
   "description": "One variable per start day.",
   "licence": "LicenseRef-Facts",
   "attribution": "Winston, Operations Research, the post office problem",
   "embedded": {
    "columns": [
     "name",
     "objective",
     "lower",
     "type",
     "doc"
    ],
    "rows": [
     [
      "start_mon",
      1,
      0,
      "integer",
      "Nurses who start their five days on mon"
     ],
     [
      "start_tue",
      1,
      0,
      "integer",
      "Nurses who start their five days on tue"
     ],
     [
      "start_wed",
      1,
      0,
      "integer",
      "Nurses who start their five days on wed"
     ],
     [
      "start_thu",
      1,
      0,
      "integer",
      "Nurses who start their five days on thu"
     ],
     [
      "start_fri",
      1,
      0,
      "integer",
      "Nurses who start their five days on fri"
     ],
     [
      "start_sat",
      1,
      0,
      "integer",
      "Nurses who start their five days on sat"
     ],
     [
      "start_sun",
      1,
      0,
      "integer",
      "Nurses who start their five days on sun"
     ]
    ]
   }
  },
  "constraints": {
   "title": "Cover per day",
   "description": "On each day, the nurses who started then or in the four days before must cover the need. Number needed per day as in Winston's example.",
   "attribution": "Winston, Operations Research, the post office problem",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "name",
     "expression"
    ],
    "rows": [
     [
      "cover_mon",
      "start_mon + start_sun + start_sat + start_fri + start_thu >= 17"
     ],
     [
      "cover_tue",
      "start_tue + start_mon + start_sun + start_sat + start_fri >= 13"
     ],
     [
      "cover_wed",
      "start_wed + start_tue + start_mon + start_sun + start_sat >= 15"
     ],
     [
      "cover_thu",
      "start_thu + start_wed + start_tue + start_mon + start_sun >= 19"
     ],
     [
      "cover_fri",
      "start_fri + start_thu + start_wed + start_tue + start_mon >= 14"
     ],
     [
      "cover_sat",
      "start_sat + start_fri + start_thu + start_wed + start_tue >= 16"
     ],
     [
      "cover_sun",
      "start_sun + start_sat + start_fri + start_thu + start_wed >= 11"
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "staff-rostering",
  "title": "Staff rostering: five days on, two off",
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
    "title": "Fewest nurses that cover the week",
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
  "notes": "Let x_d be the number of nurses who start their five-day week on day d. On any day the nurses working are those who started that day or in the four days before. Minimise Σ x_d such that every day is covered; the x_d must be whole numbers, which makes it an integer program solved by branch and bound.\n\nThis is the classic post office (or nurse) scheduling problem from Winston's textbook. The LP relaxation may give fractional nurses; integrality can cost one extra person. Real rosters add preferences, weekends and labour rules, but the structure stays the same.\n\nReferences: Winston, W. L. (2004). Operations Research: Applications and Algorithms (4th ed.), ch. 3.5 (the post office problem). Brooks/Cole; Ernst, A. T., Jiang, H., Krishnamoorthy, M., & Sier, D. (2004). Staff scheduling and rostering: a review. European Journal of Operational Research, 153(1), 3–27\n\nData: The daily needs of Winston's post office example; facts of a published example.",
  "theory": "Let x_d be the number of nurses who start their five-day week on day d. On any day the nurses working are those who started that day or in the four days before. Minimise Σ x_d such that every day is covered; the x_d must be whole numbers, which makes it an integer program solved by branch and bound.\n\nThis is the classic post office (or nurse) scheduling problem from Winston's textbook. The LP relaxation may give fractional nurses; integrality can cost one extra person. Real rosters add preferences, weekends and labour rules, but the structure stays the same.",
  "references": [
   "Winston, W. L. (2004). Operations Research: Applications and Algorithms (4th ed.), ch. 3.5 (the post office problem). Brooks/Cole",
   "Ernst, A. T., Jiang, H., Krishnamoorthy, M., & Sier, D. (2004). Staff scheduling and rostering: a review. European Journal of Operational Research, 153(1), 3–27"
  ],
  "exercises": [
   "How many nurses are needed? Compare with the busiest day (19).",
   "Which days have more nurses than needed (slack)?",
   "Make the variables continuous. Is the answer fractional, and how much lower?"
  ],
  "data": "The daily needs of Winston's post office example; facts of a published example."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Staff rostering: five days on, two off: a short tour",
   "steps": [
    {
     "title": "Staff rostering: five days on, two off",
     "text": "A hospital ward needs a different number of nurses each day. Every nurse works five days in a row and then has two days off. How few nurses cover the week? An integer linear program.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Let x_d be the number of nurses who start their five-day week on day d. On any day the nurses working are those who started that day or in the four days before. Minimise Σ x_d such that every day is covered; the x_d must be whole numbers, which makes it an integer program solved by branch and bound.",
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
     "text": "Try these:\n\n1. How many nurses are needed? Compare with the busiest day (19).\n2. Which days have more nurses than needed (slack)?\n3. Make the variables continuous. Is the answer fractional, and how much lower?"
    }
   ]
  }
 }
}
