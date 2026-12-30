{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "natural-selection",
 "title": "Natural selection: the peppered moth",
 "version": 1,
 "field": "biology",
 "description": "In industrial England the dark form of the peppered moth went from rare to common in fifty years, because birds found the light moths on sooty trees. The model follows the allele for the dark form, generation by generation.",
 "assistant": {
  "main_variable": "dark_share"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Haldane, J. B. S. (1924). A mathematical theory of natural and artificial selection, part I. Transactions of the Cambridge Philosophical Society, 23, 19–41",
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
      "dark_share",
      "stock",
      "start_share",
      "selection",
      "",
      "",
      "Population",
      "",
      "Share of the dark allele p"
     ],
     [
      "selection",
      "flow",
      "s * dark_share * (1 - dark_share) / (1 + s * dark_share)",
      "",
      "",
      "",
      "Population",
      "1/generation",
      "Haldane's change per generation"
     ],
     [
      "light_share",
      "aux",
      "1 - dark_share",
      "",
      "",
      "",
      "Population",
      "",
      "Share of the light allele"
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
      "start_share",
      0.01,
      "Share of the dark allele at the start"
     ],
     [
      "s",
      0.3,
      "Selective advantage of the dark form"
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
  "weak": {
   "of": "constants",
   "title": "Weak selection (s = 0.05)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "s"
     },
     "column": "value",
     "value": 0.05,
     "was": 0.3
    }
   ]
  },
  "clean_air": {
   "of": "constants",
   "title": "Clean air: dark at a disadvantage",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_share"
     },
     "column": "value",
     "value": 0.95,
     "was": 0.01
    },
    {
     "match": {
      "name": "s"
     },
     "column": "value",
     "value": -0.2,
     "was": 0.3
    }
   ]
  }
 },
 "scenarios": {
  "weak": {
   "title": "Weak selection (s = 0.05)",
   "variants": [
    "weak"
   ]
  },
  "clean_air": {
   "title": "Clean air: dark at a disadvantage",
   "variants": [
    "clean_air"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "natural-selection",
  "title": "Natural selection: the peppered moth",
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
     "stop": 80,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Share of the dark form",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "dark_share",
      "light_share",
      "selection"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Haldane (1924) worked out how fast selection changes an allele's frequency p. If carriers of the favoured allele leave 1 + s offspring for every one of the others, then per generation Δp = s·p·(1 − p)/(1 + s·p) for a haploid trait (dominance changes the details, not the shape). The frequency follows an S-curve: slow while the allele is rare, fastest at p = ½, slow again near fixation.\n\nWith s = 0.3 the dark form spreads from 1 % to over 90 % in about forty generations, as recorded around Manchester. When the air was cleaned after 1956 the selection reversed and the light form came back (Cook 2003).\n\nReferences: Haldane, J. B. S. (1924). A mathematical theory of natural and artificial selection, part I. Transactions of the Cambridge Philosophical Society, 23, 19–41; Kettlewell, H. B. D. (1955). Selection experiments on industrial melanism in the Lepidoptera. Heredity, 9, 323–342; Cook, L. M. (2003). The rise and fall of the carbonaria form of the peppered moth. Quarterly Review of Biology, 78(4), 399–417\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Haldane (1924) worked out how fast selection changes an allele's frequency p. If carriers of the favoured allele leave 1 + s offspring for every one of the others, then per generation Δp = s·p·(1 − p)/(1 + s·p) for a haploid trait (dominance changes the details, not the shape). The frequency follows an S-curve: slow while the allele is rare, fastest at p = ½, slow again near fixation.\n\nWith s = 0.3 the dark form spreads from 1 % to over 90 % in about forty generations, as recorded around Manchester. When the air was cleaned after 1956 the selection reversed and the light form came back (Cook 2003).",
  "references": [
   "Haldane, J. B. S. (1924). A mathematical theory of natural and artificial selection, part I. Transactions of the Cambridge Philosophical Society, 23, 19–41",
   "Kettlewell, H. B. D. (1955). Selection experiments on industrial melanism in the Lepidoptera. Heredity, 9, 323–342",
   "Cook, L. M. (2003). The rise and fall of the carbonaria form of the peppered moth. Quarterly Review of Biology, 78(4), 399–417"
  ],
  "exercises": [
   "How many generations does the dark form need to go from 1 % to 50 %? And from 50 % to 99 %?",
   "With s = 0.05, how long does the same change take?",
   "Why is the change slowest when the allele is rare?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Natural selection: the peppered moth: a short tour",
   "steps": [
    {
     "title": "Natural selection: the peppered moth",
     "text": "In industrial England the dark form of the peppered moth went from rare to common in fifty years, because birds found the light moths on sooty trees. The model follows the allele for the dark form, generation by generation.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Haldane (1924) worked out how fast selection changes an allele's frequency p. If carriers of the favoured allele leave 1 + s offspring for every one of the others, then per generation Δp = s·p·(1 − p)/(1 + s·p) for a haploid trait (dominance changes the details, not the shape). The frequency follows an S-curve: slow while the allele is rare, fastest at p = ½, slow again near fixation.",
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
     "ask": "Why does Share of the dark allele p change like this?",
     "object": {
      "type": "chart",
      "variable": "dark_share"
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
     "text": "Try these:\n\n1. How many generations does the dark form need to go from 1 % to 50 %? And from 50 % to 99 %?\n2. With s = 0.05, how long does the same change take?\n3. Why is the change slowest when the allele is rare?"
    }
   ]
  }
 }
}
