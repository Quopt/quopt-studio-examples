{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "vaccination",
 "title": "Vaccination and herd immunity",
 "version": 1,
 "field": "medicine",
 "description": "A measles-like infection spreads through a town where part of the children are vaccinated at birth. Over fifty years: Above the herd immunity threshold the infection cannot take hold; below it, it comes back in waves.",
 "assistant": {
  "main_variable": "infectious"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 5 (vaccination)",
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
      "population * 0.1",
      "births_susceptible",
      "infection,deaths_s",
      "",
      "Population",
      "people",
      "Susceptible"
     ],
     [
      "exposed",
      "stock",
      "10",
      "infection",
      "onset,deaths_e",
      "",
      "Population",
      "people",
      "Exposed, not yet infectious"
     ],
     [
      "infectious",
      "stock",
      "10",
      "onset",
      "recovery,deaths_i",
      "",
      "Population",
      "people",
      "Infectious"
     ],
     [
      "immune",
      "stock",
      "population * 0.9 - 20",
      "births_vaccinated,recovery",
      "deaths_r",
      "",
      "Population",
      "people",
      "Immune by infection or vaccine"
     ],
     [
      "births_susceptible",
      "flow",
      "birth_rate * population * (1 - coverage)",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Births without vaccination"
     ],
     [
      "births_vaccinated",
      "flow",
      "birth_rate * population * coverage",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Births, vaccinated"
     ],
     [
      "infection",
      "flow",
      "r0 / infectious_days * susceptible * infectious / population",
      "",
      "",
      "",
      "Population",
      "people/day",
      "New infections"
     ],
     [
      "onset",
      "flow",
      "exposed / latent_days",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Becoming infectious"
     ],
     [
      "recovery",
      "flow",
      "infectious / infectious_days",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Recoveries"
     ],
     [
      "deaths_s",
      "flow",
      "birth_rate * susceptible",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Deaths among susceptible"
     ],
     [
      "deaths_e",
      "flow",
      "birth_rate * exposed",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Deaths among exposed"
     ],
     [
      "deaths_i",
      "flow",
      "birth_rate * infectious",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Deaths among infectious"
     ],
     [
      "deaths_r",
      "flow",
      "birth_rate * immune",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Deaths among immune"
     ],
     [
      "herd_threshold",
      "aux",
      "1 - 1 / r0",
      "",
      "",
      "",
      "Parameters",
      "",
      "Herd immunity threshold 1 − 1/R₀"
     ],
     [
      "susceptible_share",
      "aux",
      "susceptible / population",
      "",
      "",
      "",
      "Population",
      "",
      "Share susceptible"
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
      100000,
      "People in the town"
     ],
     [
      "r0",
      15,
      "Basic reproduction number (measles-like)"
     ],
     [
      "latent_days",
      8,
      "Days infected but not yet infectious"
     ],
     [
      "infectious_days",
      7,
      "Days infectious"
     ],
     [
      "birth_rate",
      8.2e-05,
      "Births (and deaths) per person per day, about 3 % a year"
     ],
     [
      "coverage",
      0.85,
      "Share of newborns vaccinated"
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
  "high_coverage": {
   "of": "constants",
   "title": "95 % coverage",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "coverage"
     },
     "column": "value",
     "value": 0.95,
     "was": 0.85
    }
   ]
  },
  "no_vaccine": {
   "of": "constants",
   "title": "No vaccination",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "coverage"
     },
     "column": "value",
     "value": 0,
     "was": 0.85
    }
   ]
  }
 },
 "scenarios": {
  "high_coverage": {
   "title": "95 % coverage",
   "variants": [
    "high_coverage"
   ]
  },
  "no_vaccine": {
   "title": "No vaccination",
   "variants": [
    "no_vaccine"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "vaccination",
  "title": "Vaccination and herd immunity",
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
     "stop": 18250,
     "dt": 0.5,
     "save_every": 182
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Infections over 50 years",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "infectious",
      "susceptible_share",
      "herd_threshold"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The SEIR model adds an Exposed stage (infected, not yet infectious) and births and deaths, so new susceptible people keep arriving and the infection can become endemic.\n\nIf a share v of newborns is immune, the infection dies out when R₀·(1 − v) < 1: the herd immunity threshold v_c = 1 − 1/R₀. For measles (R₀ about 15) that is 93 %, which is why high coverage matters. Below the threshold the infection returns in damped waves as susceptible people pile up between epidemics.\n\nReferences: Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 5 (vaccination); Fine, P., Eames, K., & Heymann, D. L. (2011). Herd immunity: a rough guide. Clinical Infectious Diseases, 52(7), 911–916; Vynnycky, E., & White, R. G. (2010). An Introduction to Infectious Disease Modelling. Oxford University Press, ch. 5\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The SEIR model adds an Exposed stage (infected, not yet infectious) and births and deaths, so new susceptible people keep arriving and the infection can become endemic.\n\nIf a share v of newborns is immune, the infection dies out when R₀·(1 − v) < 1: the herd immunity threshold v_c = 1 − 1/R₀. For measles (R₀ about 15) that is 93 %, which is why high coverage matters. Below the threshold the infection returns in damped waves as susceptible people pile up between epidemics.",
  "references": [
   "Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 5 (vaccination)",
   "Fine, P., Eames, K., & Heymann, D. L. (2011). Herd immunity: a rough guide. Clinical Infectious Diseases, 52(7), 911–916",
   "Vynnycky, E., & White, R. G. (2010). An Introduction to Infectious Disease Modelling. Oxford University Press, ch. 5"
  ],
  "exercises": [
   "With 85 % coverage, how many years lie between the epidemics?",
   "With 95 % coverage, does the infection die out? Compare with the threshold 1 − 1/R₀.",
   "Without vaccination, what share of the town is susceptible between epidemics?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Vaccination and herd immunity: a short tour",
   "steps": [
    {
     "title": "Vaccination and herd immunity",
     "text": "A measles-like infection spreads through a town where part of the children are vaccinated at birth. Over fifty years: Above the herd immunity threshold the infection cannot take hold; below it, it comes back in waves.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The SEIR model adds an Exposed stage (infected, not yet infectious) and births and deaths, so new susceptible people keep arriving and the infection can become endemic.",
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
     "ask": "Why does Infectious [people] change like this?",
     "object": {
      "type": "chart",
      "variable": "infectious"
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
     "text": "Try these:\n\n1. With 85 % coverage, how many years lie between the epidemics?\n2. With 95 % coverage, does the infection die out? Compare with the threshold 1 − 1/R₀.\n3. Without vaccination, what share of the town is susceptible between epidemics?"
    }
   ]
  }
 }
}
