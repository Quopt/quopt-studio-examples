{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "spaced-repetition",
 "title": "Spaced repetition: when to review",
 "version": 1,
 "field": "psychology",
 "description": "A student learns 100 words and reviews them on day 1, 3, 7 and 14, or crams them all on day 1. Each review makes memory last longer. The model shows why spacing beats cramming.",
 "assistant": {
  "main_variable": "retention"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Pimsleur, P. (1967). A memory schedule. Modern Language Journal, 51(2), 73–75",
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
      "retention",
      "stock",
      "100",
      "relearn",
      "forgetting",
      "",
      "Memory",
      "words",
      "Words remembered"
     ],
     [
      "stability",
      "stock",
      "1",
      "strengthen",
      "",
      "",
      "Memory",
      "days",
      "Memory stability S"
     ],
     [
      "forgetting",
      "flow",
      "retention / stability",
      "",
      "",
      "",
      "Memory",
      "words/day",
      "Exponential forgetting at the current stability"
     ],
     [
      "review_now",
      "aux",
      "IF spaced = 1 THEN (IF (TIME >= 1 AND TIME < 1 + DT) OR (TIME >= 3 AND TIME < 3 + DT) OR (TIME >= 7 AND TIME < 7 + DT) OR (TIME >= 14 AND TIME < 14 + DT) THEN 1 ELSE 0) ELSE (IF TIME >= 1 AND TIME < 1 + 4 * DT THEN 1 ELSE 0)",
      "",
      "",
      "",
      "Reviews",
      "",
      "1 at a review moment"
     ],
     [
      "relearn",
      "flow",
      "review_now * (100 - retention) / DT",
      "",
      "",
      "",
      "Memory",
      "words/day",
      "A review brings every word back"
     ],
     [
      "strengthen",
      "flow",
      "review_now * gain * stability * (1 - retention / 100 + 0.1) / DT",
      "",
      "",
      "",
      "Memory",
      "days/day",
      "Stability grows more when more was forgotten"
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
      "spaced",
      1,
      "1 = reviews on day 1, 3, 7 and 14; 0 = four reviews crammed on day 1"
     ],
     [
      "gain",
      3,
      "How strongly a review raises stability"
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
  "cramming": {
   "of": "constants",
   "title": "Four reviews crammed on day 1",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "spaced"
     },
     "column": "value",
     "value": 0,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "cramming": {
   "title": "Four reviews crammed on day 1",
   "variants": [
    "cramming"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "spaced-repetition",
  "title": "Spaced repetition: when to review",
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
     "stop": 40,
     "dt": 0.05,
     "save_every": 4
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Words remembered",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "retention",
      "stability"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Memory of an item decays roughly exponentially, R = e^(−t/S), where S is its stability. Every successful review raises the stability, more so when the review comes after some forgetting (the spacing effect).\n\nReviews spread over expanding intervals keep retention high with few reviews; the same reviews crammed on one day leave stability low, so retention collapses afterwards. Pimsleur (1967) proposed graduated intervals for language learning; Leitner's flash-card box and today's apps follow the same idea. Cepeda et al. (2006) reviewed 184 studies on spacing.\n\nReferences: Pimsleur, P. (1967). A memory schedule. Modern Language Journal, 51(2), 73–75; Cepeda, N. J., Pashler, H., Vul, E., Wixted, J. T., & Rohrer, D. (2006). Distributed practice in verbal recall tasks. Psychological Bulletin, 132(3), 354–380; Ebbinghaus, H. (1885). Über das Gedächtnis. Duncker & Humblot\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Memory of an item decays roughly exponentially, R = e^(−t/S), where S is its stability. Every successful review raises the stability, more so when the review comes after some forgetting (the spacing effect).\n\nReviews spread over expanding intervals keep retention high with few reviews; the same reviews crammed on one day leave stability low, so retention collapses afterwards. Pimsleur (1967) proposed graduated intervals for language learning; Leitner's flash-card box and today's apps follow the same idea. Cepeda et al. (2006) reviewed 184 studies on spacing.",
  "references": [
   "Pimsleur, P. (1967). A memory schedule. Modern Language Journal, 51(2), 73–75",
   "Cepeda, N. J., Pashler, H., Vul, E., Wixted, J. T., & Rohrer, D. (2006). Distributed practice in verbal recall tasks. Psychological Bulletin, 132(3), 354–380",
   "Ebbinghaus, H. (1885). Über das Gedächtnis. Duncker & Humblot"
  ],
  "exercises": [
   "How many words are remembered on day 30 with spaced reviews, and with cramming?",
   "Which review raises the stability most, and why?",
   "Try a smaller gain. Does spacing still win?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Spaced repetition: when to review: a short tour",
   "steps": [
    {
     "title": "Spaced repetition: when to review",
     "text": "A student learns 100 words and reviews them on day 1, 3, 7 and 14, or crams them all on day 1. Each review makes memory last longer. The model shows why spacing beats cramming.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Memory of an item decays roughly exponentially, R = e^(−t/S), where S is its stability. Every successful review raises the stability, more so when the review comes after some forgetting (the spacing effect).",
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
     "ask": "Why does Words remembered [words] change like this?",
     "object": {
      "type": "chart",
      "variable": "retention"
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
     "text": "Try these:\n\n1. How many words are remembered on day 30 with spaced reviews, and with cramming?\n2. Which review raises the stability most, and why?\n3. Try a smaller gain. Does spacing still win?"
    }
   ]
  }
 }
}
