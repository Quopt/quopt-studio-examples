{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "birthday-problem",
 "title": "The birthday problem",
 "version": 1,
 "field": "statistics",
 "description": "How many people must be in a room before two of them probably share a birthday? Only 23. The model adds people one by one and tracks the chance that all birthdays are still different.",
 "assistant": {
  "main_variable": "shared"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "von Mises, R. (1939). Über Aufteilungs- und Besetzungswahrscheinlichkeiten. Revue de la Faculté des Sciences de l'Université d'Istanbul, 4, 145–163",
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
      "all_different",
      "stock",
      "1",
      "",
      "new_match",
      "",
      "Room",
      "",
      "Chance that all birthdays in the room differ"
     ],
     [
      "people",
      "aux",
      "TIME + 1",
      "",
      "",
      "",
      "Room",
      "people",
      "People in the room"
     ],
     [
      "new_match",
      "flow",
      "all_different * people / days",
      "",
      "",
      "",
      "Room",
      "1/person",
      "The next person must miss all birthdays already taken"
     ],
     [
      "shared",
      "aux",
      "1 - all_different",
      "",
      "",
      "",
      "Room",
      "",
      "Chance that at least two share a birthday"
     ],
     [
      "pairs",
      "aux",
      "people * (people - 1) / 2",
      "",
      "",
      "",
      "Room",
      "pairs",
      "Pairs of people in the room"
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
      "days",
      365,
      "Days in the year"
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
  "mars": {
   "of": "constants",
   "title": "A year of 687 days (Mars)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "days"
     },
     "column": "value",
     "value": 687,
     "was": 365
    }
   ]
  }
 },
 "scenarios": {
  "mars": {
   "title": "A year of 687 days (Mars)",
   "variants": [
    "mars"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "birthday-problem",
  "title": "The birthday problem",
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
     "stop": 70,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chance of a shared birthday by number of people",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "shared",
      "all_different"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "With n people the chance that all birthdays differ is (365/365)·(364/365)·…·((365 − n + 1)/365). Each new person must miss all the birthdays already taken. The chance of a shared birthday passes 50 % at n = 23 and 99 % at n = 57.\n\nIt feels too small because we think of matches with our own birthday, while the number of pairs grows as n(n − 1)/2: 23 people make 253 pairs. The same reasoning sets the 'birthday bound' in cryptography: hash collisions appear after about √N tries.\n\nReferences: von Mises, R. (1939). Über Aufteilungs- und Besetzungswahrscheinlichkeiten. Revue de la Faculté des Sciences de l'Université d'Istanbul, 4, 145–163; Feller, W. (1968). An Introduction to Probability Theory and Its Applications, vol. 1 (3rd ed.), ch. II.3. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "With n people the chance that all birthdays differ is (365/365)·(364/365)·…·((365 − n + 1)/365). Each new person must miss all the birthdays already taken. The chance of a shared birthday passes 50 % at n = 23 and 99 % at n = 57.\n\nIt feels too small because we think of matches with our own birthday, while the number of pairs grows as n(n − 1)/2: 23 people make 253 pairs. The same reasoning sets the 'birthday bound' in cryptography: hash collisions appear after about √N tries.",
  "references": [
   "von Mises, R. (1939). Über Aufteilungs- und Besetzungswahrscheinlichkeiten. Revue de la Faculté des Sciences de l'Université d'Istanbul, 4, 145–163",
   "Feller, W. (1968). An Introduction to Probability Theory and Its Applications, vol. 1 (3rd ed.), ch. II.3. Wiley"
  ],
  "exercises": [
   "At how many people does the chance of a shared birthday pass 50 %? And 90 %?",
   "How many pairs do 23 people make?",
   "On Mars, with 687 days, how many people do you need for 50 %? Compare with √687 × 1.18."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "The birthday problem: a short tour",
   "steps": [
    {
     "title": "The birthday problem",
     "text": "How many people must be in a room before two of them probably share a birthday? Only 23. The model adds people one by one and tracks the chance that all birthdays are still different.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "With n people the chance that all birthdays differ is (365/365)·(364/365)·…·((365 − n + 1)/365). Each new person must miss all the birthdays already taken. The chance of a shared birthday passes 50 % at n = 23 and 99 % at n = 57.",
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
     "ask": "Why does Chance that at least two share a birthday change like this?",
     "object": {
      "type": "chart",
      "variable": "shared"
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
     "text": "Try these:\n\n1. At how many people does the chance of a shared birthday pass 50 %? And 90 %?\n2. How many pairs do 23 people make?\n3. On Mars, with 687 days, how many people do you need for 50 %? Compare with √687 × 1.18."
    }
   ]
  }
 }
}
