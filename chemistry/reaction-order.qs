{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "reaction-order",
 "title": "Reaction kinetics: first and second order",
 "version": 1,
 "field": "chemistry",
 "description": "The same starting concentration reacts away by a first-order and a second-order rate law. The model shows half-lives, why order matters, and how to tell the order from data.",
 "assistant": {
  "main_variable": "a_first"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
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
      "a_first",
      "stock",
      "a0",
      "",
      "rate_first",
      "",
      "First order",
      "mol/L",
      "[A], first order"
     ],
     [
      "rate_first",
      "flow",
      "k1 * a_first",
      "",
      "",
      "",
      "First order",
      "mol/(L·min)",
      "Rate k₁·[A]"
     ],
     [
      "ln_a_first",
      "aux",
      "LN(a_first)",
      "",
      "",
      "",
      "First order",
      "",
      "ln[A]: straight for first order"
     ],
     [
      "a_second",
      "stock",
      "a0",
      "",
      "rate_second",
      "",
      "Second order",
      "mol/L",
      "[A], second order"
     ],
     [
      "rate_second",
      "flow",
      "k2 * a_second ^ 2",
      "",
      "",
      "",
      "Second order",
      "mol/(L·min)",
      "Rate k₂·[A]²"
     ],
     [
      "inverse_a_second",
      "aux",
      "1 / a_second",
      "",
      "",
      "",
      "Second order",
      "L/mol",
      "1/[A]: straight for second order"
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
      "a0",
      1.0,
      "Starting concentration (mol/L)"
     ],
     [
      "k1",
      0.1,
      "First-order rate constant (1/min)"
     ],
     [
      "k2",
      0.1,
      "Second-order rate constant (L/(mol·min))"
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
  "dilute": {
   "of": "constants",
   "title": "Start at 0.2 mol/L",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "a0"
     },
     "column": "value",
     "value": 0.2,
     "was": 1.0
    }
   ]
  }
 },
 "scenarios": {
  "dilute": {
   "title": "Start at 0.2 mol/L",
   "variants": [
    "dilute"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "reaction-order",
  "title": "Reaction kinetics: first and second order",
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
     "stop": 60,
     "dt": 0.05,
     "save_every": 6
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "First- and second-order decay",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a_first",
      "a_second",
      "ln_a_first",
      "inverse_a_second"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A rate law says how fast a reactant disappears. First order: rate = k₁·[A], so [A] falls exponentially and the half-life ln 2 / k₁ is the same at every concentration (radioactive decay, many decompositions). Second order: rate = k₂·[A]², so 1/[A] grows linearly and every half-life is twice as long as the one before (2 A → products, many gas reactions).\n\nIn the lab the order is found by plotting ln[A] or 1/[A] against time: the straight one wins. The model computes both transforms so you can check.\n\nReferences: Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press; Arrhenius, S. (1889). Über die Reaktionsgeschwindigkeit bei der Inversion von Rohrzucker durch Säuren. Zeitschrift für physikalische Chemie, 4, 226–248; Houston, P. L. (2001). Chemical Kinetics and Reaction Dynamics, ch. 2. McGraw-Hill\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "A rate law says how fast a reactant disappears. First order: rate = k₁·[A], so [A] falls exponentially and the half-life ln 2 / k₁ is the same at every concentration (radioactive decay, many decompositions). Second order: rate = k₂·[A]², so 1/[A] grows linearly and every half-life is twice as long as the one before (2 A → products, many gas reactions).\n\nIn the lab the order is found by plotting ln[A] or 1/[A] against time: the straight one wins. The model computes both transforms so you can check.",
  "references": [
   "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
   "Arrhenius, S. (1889). Über die Reaktionsgeschwindigkeit bei der Inversion von Rohrzucker durch Säuren. Zeitschrift für physikalische Chemie, 4, 226–248",
   "Houston, P. L. (2001). Chemical Kinetics and Reaction Dynamics, ch. 2. McGraw-Hill"
  ],
  "exercises": [
   "Read the first two half-lives of each reaction. Which stays the same?",
   "Start at 0.2 mol/L. Which reaction slows down most, and why?",
   "Which of ln[A] and 1/[A] is a straight line for each order?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Reaction kinetics: first and second order: a short tour",
   "steps": [
    {
     "title": "Reaction kinetics: first and second order",
     "text": "The same starting concentration reacts away by a first-order and a second-order rate law. The model shows half-lives, why order matters, and how to tell the order from data.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A rate law says how fast a reactant disappears. First order: rate = k₁·[A], so [A] falls exponentially and the half-life ln 2 / k₁ is the same at every concentration (radioactive decay, many decompositions). Second order: rate = k₂·[A]², so 1/[A] grows linearly and every half-life is twice as long as the one before (2 A → products, many gas reactions).",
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
     "ask": "Why does [A], first order [mol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "a_first"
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
     "text": "Try these:\n\n1. Read the first two half-lives of each reaction. Which stays the same?\n2. Start at 0.2 mol/L. Which reaction slows down most, and why?\n3. Which of ln[A] and 1/[A] is a straight line for each order?"
    }
   ]
  }
 }
}
