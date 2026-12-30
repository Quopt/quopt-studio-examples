{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "screening-test",
 "title": "Screening test: why a positive result is often wrong",
 "version": 1,
 "field": "medicine",
 "description": "A good test (95 % sensitive, 95 % specific) screens 100,000 people for a disease that 1 in 100 has. The model counts true and false positives and shows why most positives are false.",
 "assistant": {
  "main_variable": "ppv"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Bayes, T. (1763). An essay towards solving a problem in the doctrine of chances. Philosophical Transactions of the Royal Society, 53, 370–418",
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
      "screened",
      "stock",
      "0",
      "screening",
      "",
      "",
      "Screening",
      "people",
      "People screened"
     ],
     [
      "screening",
      "flow",
      "people",
      "",
      "",
      "",
      "Screening",
      "people/round",
      "People screened in one round"
     ],
     [
      "sick",
      "aux",
      "screened * prevalence",
      "",
      "",
      "",
      "Counts",
      "people",
      "Screened people who have the disease"
     ],
     [
      "true_positives",
      "aux",
      "sick * sensitivity",
      "",
      "",
      "",
      "Counts",
      "people",
      "Sick and positive"
     ],
     [
      "false_positives",
      "aux",
      "(screened - sick) * (1 - specificity)",
      "",
      "",
      "",
      "Counts",
      "people",
      "Healthy but positive"
     ],
     [
      "false_negatives",
      "aux",
      "sick * (1 - sensitivity)",
      "",
      "",
      "",
      "Counts",
      "people",
      "Sick but negative"
     ],
     [
      "ppv",
      "aux",
      "true_positives / MAX(true_positives + false_positives, 1)",
      "",
      "",
      "",
      "Predictive values",
      "",
      "Chance of being ill after a positive test"
     ],
     [
      "npv",
      "aux",
      "(screened - sick) * specificity / MAX((screened - sick) * specificity + false_negatives, 1)",
      "",
      "",
      "",
      "Predictive values",
      "",
      "Chance of being healthy after a negative test"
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
      "people",
      100000,
      "People screened"
     ],
     [
      "prevalence",
      0.01,
      "Share who have the disease"
     ],
     [
      "sensitivity",
      0.95,
      "Chance a sick person tests positive"
     ],
     [
      "specificity",
      0.95,
      "Chance a healthy person tests negative"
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
  "common": {
   "of": "constants",
   "title": "Prevalence 20 % (a clinic)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "prevalence"
     },
     "column": "value",
     "value": 0.2,
     "was": 0.01
    }
   ]
  },
  "better_test": {
   "of": "constants",
   "title": "Specificity 99.5 %",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "specificity"
     },
     "column": "value",
     "value": 0.995,
     "was": 0.95
    }
   ]
  }
 },
 "scenarios": {
  "common": {
   "title": "Prevalence 20 % (a clinic)",
   "variants": [
    "common"
   ]
  },
  "better_test": {
   "title": "Specificity 99.5 %",
   "variants": [
    "better_test"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "screening-test",
  "title": "Screening test: why a positive result is often wrong",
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
     "stop": 1,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Positives after one screening round",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "ppv",
      "true_positives",
      "false_positives",
      "npv"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Sensitivity is the chance a sick person tests positive, specificity the chance a healthy person tests negative. What a patient wants to know is the positive predictive value: the chance of being ill after a positive test. Bayes' theorem gives PPV = sens·prev / (sens·prev + (1 − spec)·(1 − prev)).\n\nWith a rare disease the many healthy people produce more false positives than the few sick people produce true ones: at 1 % prevalence the PPV is only 16 %. Gigerenzer showed that natural frequencies (counts out of 100,000) make this far easier to understand than percentages; the model computes both.\n\nReferences: Bayes, T. (1763). An essay towards solving a problem in the doctrine of chances. Philosophical Transactions of the Royal Society, 53, 370–418; Gigerenzer, G., & Hoffrage, U. (1995). How to improve Bayesian reasoning without instruction: frequency formats. Psychological Review, 102(4), 684–704; Altman, D. G., & Bland, J. M. (1994). Diagnostic tests 2: predictive values. BMJ, 309, 102\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Sensitivity is the chance a sick person tests positive, specificity the chance a healthy person tests negative. What a patient wants to know is the positive predictive value: the chance of being ill after a positive test. Bayes' theorem gives PPV = sens·prev / (sens·prev + (1 − spec)·(1 − prev)).\n\nWith a rare disease the many healthy people produce more false positives than the few sick people produce true ones: at 1 % prevalence the PPV is only 16 %. Gigerenzer showed that natural frequencies (counts out of 100,000) make this far easier to understand than percentages; the model computes both.",
  "references": [
   "Bayes, T. (1763). An essay towards solving a problem in the doctrine of chances. Philosophical Transactions of the Royal Society, 53, 370–418",
   "Gigerenzer, G., & Hoffrage, U. (1995). How to improve Bayesian reasoning without instruction: frequency formats. Psychological Review, 102(4), 684–704",
   "Altman, D. G., & Bland, J. M. (1994). Diagnostic tests 2: predictive values. BMJ, 309, 102"
  ],
  "exercises": [
   "Out of 100,000 people, how many test positive, and how many of them are ill?",
   "In a clinic where 20 % have the disease, what is the PPV of the same test?",
   "Which helps the PPV more here: a more sensitive or a more specific test?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Screening test: why a positive result is often wrong: a short tour",
   "steps": [
    {
     "title": "Screening test: why a positive result is often wrong",
     "text": "A good test (95 % sensitive, 95 % specific) screens 100,000 people for a disease that 1 in 100 has. The model counts true and false positives and shows why most positives are false.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Sensitivity is the chance a sick person tests positive, specificity the chance a healthy person tests negative. What a patient wants to know is the positive predictive value: the chance of being ill after a positive test. Bayes' theorem gives PPV = sens·prev / (sens·prev + (1 − spec)·(1 − prev)).",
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
     "ask": "Why does Chance of being ill after a positive test change like this?",
     "object": {
      "type": "chart",
      "variable": "ppv"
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
     "text": "Try these:\n\n1. Out of 100,000 people, how many test positive, and how many of them are ill?\n2. In a clinic where 20 % have the disease, what is the PPV of the same test?\n3. Which helps the PPV more here: a more sensitive or a more specific test?"
    }
   ]
  }
 }
}
