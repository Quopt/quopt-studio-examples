{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "sir-epidemic",
 "title": "SIR epidemic: Kermack and McKendrick",
 "version": 1,
 "field": "medicine",
 "description": "The classic epidemic model: susceptible people become infected, infected people recover. The epidemic peaks when too few susceptible people are left, and some people are never infected.",
 "assistant": {
  "main_variable": "infected"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Kermack, W. O., & McKendrick, A. G. (1927). A contribution to the mathematical theory of epidemics. Proceedings of the Royal Society A, 115(772), 700–721",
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
      "susceptible",
      "stock",
      "population - 1",
      "",
      "infection",
      "",
      "Population",
      "people",
      "Susceptible"
     ],
     [
      "infected",
      "stock",
      "1",
      "infection",
      "recovery",
      "",
      "Population",
      "people",
      "Infected and infectious"
     ],
     [
      "recovered",
      "stock",
      "0",
      "recovery",
      "",
      "",
      "Population",
      "people",
      "Recovered and immune"
     ],
     [
      "infection",
      "flow",
      "beta * susceptible * infected / population",
      "",
      "",
      "",
      "Population",
      "people/day",
      "New infections"
     ],
     [
      "recovery",
      "flow",
      "infected / infectious_days",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Recoveries"
     ],
     [
      "beta",
      "aux",
      "r0 / infectious_days",
      "",
      "",
      "",
      "Parameters",
      "1/day",
      "Transmission rate β = R₀·γ"
     ],
     [
      "effective_r",
      "aux",
      "r0 * susceptible / population",
      "",
      "",
      "",
      "Parameters",
      "",
      "Effective reproduction number R₀·S/N"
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
      "population",
      10000,
      "People in the town"
     ],
     [
      "r0",
      2.5,
      "Basic reproduction number"
     ],
     [
      "infectious_days",
      7,
      "Days a person is infectious (1/γ)"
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
  "mild": {
   "of": "constants",
   "title": "R₀ = 1.5",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "r0"
     },
     "column": "value",
     "value": 1.5,
     "was": 2.5
    }
   ]
  },
  "measles_like": {
   "of": "constants",
   "title": "R₀ = 12",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "r0"
     },
     "column": "value",
     "value": 12,
     "was": 2.5
    }
   ]
  }
 },
 "scenarios": {
  "mild": {
   "title": "R₀ = 1.5",
   "variants": [
    "mild"
   ]
  },
  "measles_like": {
   "title": "R₀ = 12",
   "variants": [
    "measles_like"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "sir-epidemic",
  "title": "SIR epidemic: Kermack and McKendrick",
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
     "stop": 180,
     "dt": 0.1,
     "save_every": 9
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "SIR epidemic",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "infected",
      "susceptible",
      "recovered",
      "effective_r"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Kermack and McKendrick (1927) split a population into Susceptible, Infected and Recovered. New infections are β·S·I/N, recoveries γ·I. The basic reproduction number R₀ = β/γ is the number of people one case infects in a fully susceptible population.\n\nAn epidemic grows only if R₀ > 1. It peaks when the susceptible share falls to 1/R₀, and it ends before everyone is infected: the final share infected solves z = 1 − e^(−R₀·z) (about 80 % for R₀ = 2). This is the base of every compartment model; the epidemic example with a behavioural response builds on it.\n\nReferences: Kermack, W. O., & McKendrick, A. G. (1927). A contribution to the mathematical theory of epidemics. Proceedings of the Royal Society A, 115(772), 700–721; Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 2; Vynnycky, E., & White, R. G. (2010). An Introduction to Infectious Disease Modelling. Oxford University Press, ch. 2–4\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Kermack and McKendrick (1927) split a population into Susceptible, Infected and Recovered. New infections are β·S·I/N, recoveries γ·I. The basic reproduction number R₀ = β/γ is the number of people one case infects in a fully susceptible population.\n\nAn epidemic grows only if R₀ > 1. It peaks when the susceptible share falls to 1/R₀, and it ends before everyone is infected: the final share infected solves z = 1 − e^(−R₀·z) (about 80 % for R₀ = 2). This is the base of every compartment model; the epidemic example with a behavioural response builds on it.",
  "references": [
   "Kermack, W. O., & McKendrick, A. G. (1927). A contribution to the mathematical theory of epidemics. Proceedings of the Royal Society A, 115(772), 700–721",
   "Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 2",
   "Vynnycky, E., & White, R. G. (2010). An Introduction to Infectious Disease Modelling. Oxford University Press, ch. 2–4"
  ],
  "exercises": [
   "At the peak, what is the effective reproduction number? Why exactly that value?",
   "What share of the town is never infected with R₀ = 2.5? Compare with z = 1 − e^(−R₀·z).",
   "Set R₀ to 0.9. What happens, and why?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "SIR epidemic: Kermack and McKendrick: a short tour",
   "steps": [
    {
     "title": "SIR epidemic: Kermack and McKendrick",
     "text": "The classic epidemic model: susceptible people become infected, infected people recover. The epidemic peaks when too few susceptible people are left, and some people are never infected.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Kermack and McKendrick (1927) split a population into Susceptible, Infected and Recovered. New infections are β·S·I/N, recoveries γ·I. The basic reproduction number R₀ = β/γ is the number of people one case infects in a fully susceptible population.",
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
     "ask": "Why does Infected and infectious [people] change like this?",
     "object": {
      "type": "chart",
      "variable": "infected"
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
     "text": "Try these:\n\n1. At the peak, what is the effective reproduction number? Why exactly that value?\n2. What share of the town is never infected with R₀ = 2.5? Compare with z = 1 − e^(−R₀·z).\n3. Set R₀ to 0.9. What happens, and why?"
    }
   ]
  }
 }
}
