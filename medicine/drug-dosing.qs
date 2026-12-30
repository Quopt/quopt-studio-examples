{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "drug-dosing",
 "title": "Drug dosing: half-life and steady state",
 "version": 1,
 "field": "medicine",
 "description": "A patient takes a tablet every eight hours. The drug level in the blood rises with each dose and falls between doses until it saws between a steady low and high. The model shows the one-compartment model of pharmacokinetics.",
 "assistant": {
  "main_variable": "concentration"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Rowland, M., & Tozer, T. N. (2011). Clinical Pharmacokinetics and Pharmacodynamics (4th ed.), ch. 3 and 11. Lippincott Williams & Wilkins",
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
      "gut",
      "stock",
      "0",
      "dosing",
      "absorption",
      "",
      "Body",
      "mg",
      "Drug in the gut, not yet absorbed"
     ],
     [
      "body",
      "stock",
      "0",
      "absorption",
      "elimination",
      "",
      "Body",
      "mg",
      "Drug in the body"
     ],
     [
      "since_dose",
      "stock",
      "interval",
      "tick",
      "reset",
      "",
      "Dosing",
      "hours",
      "Hours since the last dose"
     ],
     [
      "tick",
      "flow",
      "1",
      "",
      "",
      "",
      "Dosing",
      "hours/hour",
      "The clock runs"
     ],
     [
      "dose_due",
      "aux",
      "IF since_dose >= interval - DT / 2 AND TIME < course_hours THEN 1 ELSE 0",
      "",
      "",
      "",
      "Dosing",
      "",
      "1 when a dose is due"
     ],
     [
      "reset",
      "flow",
      "IF since_dose >= interval - DT / 2 THEN since_dose / DT ELSE 0",
      "",
      "",
      "",
      "Dosing",
      "hours/hour",
      "The clock restarts at a dose"
     ],
     [
      "dosing",
      "flow",
      "dose_due * dose / DT",
      "",
      "",
      "",
      "Dosing",
      "mg/hour",
      "A dose every interval, taken at once"
     ],
     [
      "absorption",
      "flow",
      "ka * gut",
      "",
      "",
      "",
      "Body",
      "mg/hour",
      "Absorption from the gut"
     ],
     [
      "elimination",
      "flow",
      "0.693147 / half_life * body",
      "",
      "",
      "",
      "Body",
      "mg/hour",
      "Elimination by liver and kidneys"
     ],
     [
      "concentration",
      "aux",
      "body / volume",
      "",
      "",
      "",
      "Body",
      "mg/L",
      "Concentration in the blood"
     ],
     [
      "steady_average",
      "aux",
      "dose / (0.693147 / half_life * volume * interval)",
      "",
      "",
      "",
      "Theory",
      "mg/L",
      "Average concentration at steady state"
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
      "dose",
      500,
      "Dose per tablet (mg)"
     ],
     [
      "interval",
      8,
      "Hours between doses"
     ],
     [
      "course_hours",
      120,
      "Length of the course (hours)"
     ],
     [
      "ka",
      1.0,
      "Absorption rate (1/hour)"
     ],
     [
      "half_life",
      12,
      "Elimination half-life (hours)"
     ],
     [
      "volume",
      50,
      "Volume of distribution (L)"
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
  "twice_daily": {
   "of": "constants",
   "title": "1000 mg twice a day",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "dose"
     },
     "column": "value",
     "value": 1000,
     "was": 500
    },
    {
     "match": {
      "name": "interval"
     },
     "column": "value",
     "value": 12,
     "was": 8
    }
   ]
  },
  "short_half_life": {
   "of": "constants",
   "title": "Half-life of 3 hours",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "half_life"
     },
     "column": "value",
     "value": 3,
     "was": 12
    }
   ]
  }
 },
 "scenarios": {
  "twice_daily": {
   "title": "1000 mg twice a day",
   "variants": [
    "twice_daily"
   ]
  },
  "short_half_life": {
   "title": "Half-life of 3 hours",
   "variants": [
    "short_half_life"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "drug-dosing",
  "title": "Drug dosing: half-life and steady state",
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
     "stop": 168,
     "dt": 0.01,
     "save_every": 20
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Drug concentration in the blood",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "concentration",
      "steady_average"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In the one-compartment model the body is one well-mixed volume V. Each dose D is absorbed from the gut with rate k_a and eliminated with rate k_e = ln 2 / t½. The concentration is the amount divided by V.\n\nWith repeated doses every τ hours the level builds up until the elimination per interval equals the dose: steady state, reached after about four to five half-lives whatever the dose. The average steady level is D/(k_e·V·τ). A loading dose reaches it at once. Keeping the level inside the therapeutic window, above the effective and below the toxic level, is the dosing problem.\n\nReferences: Rowland, M., & Tozer, T. N. (2011). Clinical Pharmacokinetics and Pharmacodynamics (4th ed.), ch. 3 and 11. Lippincott Williams & Wilkins; Gabrielsson, J., & Weiner, D. (2016). Pharmacokinetic and Pharmacodynamic Data Analysis (5th ed.), ch. 2. Swedish Pharmaceutical Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "In the one-compartment model the body is one well-mixed volume V. Each dose D is absorbed from the gut with rate k_a and eliminated with rate k_e = ln 2 / t½. The concentration is the amount divided by V.\n\nWith repeated doses every τ hours the level builds up until the elimination per interval equals the dose: steady state, reached after about four to five half-lives whatever the dose. The average steady level is D/(k_e·V·τ). A loading dose reaches it at once. Keeping the level inside the therapeutic window, above the effective and below the toxic level, is the dosing problem.",
  "references": [
   "Rowland, M., & Tozer, T. N. (2011). Clinical Pharmacokinetics and Pharmacodynamics (4th ed.), ch. 3 and 11. Lippincott Williams & Wilkins",
   "Gabrielsson, J., & Weiner, D. (2016). Pharmacokinetic and Pharmacodynamic Data Analysis (5th ed.), ch. 2. Swedish Pharmaceutical Press"
  ],
  "exercises": [
   "After how many doses is the level within 10 % of steady state? Compare with four to five half-lives.",
   "Twice a day with double the dose gives the same average. What happens to the highs and lows?",
   "With a half-life of 3 hours, why does the level sink to almost zero between doses?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Drug dosing: half-life and steady state: a short tour",
   "steps": [
    {
     "title": "Drug dosing: half-life and steady state",
     "text": "A patient takes a tablet every eight hours. The drug level in the blood rises with each dose and falls between doses until it saws between a steady low and high. The model shows the one-compartment model of pharmacokinetics.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In the one-compartment model the body is one well-mixed volume V. Each dose D is absorbed from the gut with rate k_a and eliminated with rate k_e = ln 2 / t½. The concentration is the amount divided by V.",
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
     "ask": "Why does Concentration in the blood [mg/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "concentration"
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
     "text": "Try these:\n\n1. After how many doses is the level within 10 % of steady state? Compare with four to five half-lives.\n2. Twice a day with double the dose gives the same average. What happens to the highs and lows?\n3. With a half-life of 3 hours, why does the level sink to almost zero between doses?"
    }
   ]
  }
 }
}
