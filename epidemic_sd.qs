{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "epidemic-sd",
 "title": "Epidemic with a behavioural response (system dynamics)",
 "version": 1,
 "assistant": {
  "main_variable": "infected"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model (ADR-0024).",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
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
      "population - initial_infected",
      "",
      "infection",
      "",
      "Epidemic",
      "people",
      "People who can still catch the disease"
     ],
     [
      "infected",
      "stock",
      "initial_infected",
      "infection",
      "recovery",
      "",
      "Epidemic",
      "people",
      "People who are ill and infectious"
     ],
     [
      "recovered",
      "stock",
      "0",
      "recovery",
      "",
      "",
      "Epidemic",
      "people",
      "People who recovered and are immune"
     ],
     [
      "infection",
      "flow",
      "contacts_per_day * contact_effect * infectivity * susceptible * infected / population",
      "",
      "",
      "",
      "Epidemic",
      "people/day",
      "New infections per day"
     ],
     [
      "recovery",
      "flow",
      "infected / illness_duration",
      "",
      "",
      "",
      "Epidemic",
      "people/day",
      "Recoveries per day"
     ],
     [
      "infected_fraction",
      "aux",
      "infected / population",
      "",
      "",
      "",
      "Response",
      "fraction",
      "Share of the population that is ill"
     ],
     [
      "perceived_fraction",
      "smooth",
      "SMOOTH(infected_fraction, perception_delay)",
      "",
      "",
      "",
      "Response",
      "fraction",
      "Share that people believe is ill (lags behind)"
     ],
     [
      "contact_effect",
      "table",
      "perceived_fraction",
      "",
      "",
      "contact_response",
      "Response",
      "factor",
      "Contacts compared with normal, as people respond"
     ],
     [
      "population",
      "constant",
      "10000",
      "",
      "",
      "",
      "Epidemic",
      "people",
      "Total population"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "initial_infected",
      10,
      "Infected people at the start"
     ],
     [
      "contacts_per_day",
      6,
      "Contacts per person per day without a response"
     ],
     [
      "infectivity",
      0.05,
      "Chance that a contact with an ill person infects"
     ],
     [
      "illness_duration",
      7,
      "Days a person stays ill"
     ],
     [
      "perception_delay",
      5,
      "Days before people notice how many are ill"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "description": "contact_response: contacts compared with normal, by the share people believe is ill.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": [
     [
      "contact_response",
      0,
      1
     ],
     [
      "contact_response",
      0.02,
      0.85
     ],
     [
      "contact_response",
      0.05,
      0.6
     ],
     [
      "contact_response",
      0.1,
      0.4
     ],
     [
      "contact_response",
      0.2,
      0.3
     ]
    ]
   }
  }
 },
 "variants": {
  "fast_perception": {
   "of": "constants",
   "title": "People notice within a day",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "perception_delay"
     },
     "column": "value",
     "value": 1,
     "was": 5
    }
   ]
  },
  "no_response": {
   "of": "tables",
   "title": "People do not change their behaviour",
   "key": [
    "table",
    "x"
   ],
   "changes": [
    {
     "match": {
      "table": "contact_response",
      "x": 0.02
     },
     "column": "y",
     "value": 1,
     "was": 0.85
    },
    {
     "match": {
      "table": "contact_response",
      "x": 0.05
     },
     "column": "y",
     "value": 1,
     "was": 0.6
    },
    {
     "match": {
      "table": "contact_response",
      "x": 0.1
     },
     "column": "y",
     "value": 1,
     "was": 0.4
    },
    {
     "match": {
      "table": "contact_response",
      "x": 0.2
     },
     "column": "y",
     "value": 1,
     "was": 0.3
    }
   ]
  }
 },
 "scenarios": {
  "fast_response": {
   "title": "fast response",
   "variants": [
    "fast_perception"
   ]
  },
  "no_response": {
   "title": "no behaviour change",
   "variants": [
    "no_response"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "epidemic",
  "title": "Epidemic, 200 days",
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
     "stop": 200,
     "dt": 0.25,
     "save_every": 4,
     "dominance": "all"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "susceptible",
      "infected",
      "recovered",
      "contact_effect"
     ],
     "title": "Epidemic over 200 days"
    }
   }
  ]
 },
 "analyses": [],
 "notebook": {
  "cells": [],
  "tour": {
   "title": "The epidemic in 10 steps",
   "steps": [
    {
     "title": "An epidemic that people react to",
     "text": "This model follows a contagious illness through a town of people who are susceptible, infected or recovered. What makes it interesting: people change their behaviour when they see many others fall ill.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "Equations are data",
     "text": "The model is three tables: equations, constants and lookup tables. The pipeline reads them and the system dynamics step solves them. Nothing is hidden in code.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Stocks and flows",
     "text": "Susceptible, infected and recovered are stocks: they hold people. Infection and recovery are flows between them. A stock only changes through its flows.\n\nThe ⓘ on the simulation step explains the theory from the ground up.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "sim"
     }
    },
    {
     "title": "Run it",
     "text": "Press Run: the step computes 200 days, a quarter of a day at a time. The result lands in the notebook as a cell with charts.",
     "action": "run"
    },
    {
     "title": "The curve",
     "text": "The number of infected people rises, peaks and falls. Why? The app traces the causes back through the equations; it does not guess.",
     "action": "ask",
     "ask": "Why does People who are ill and infectious [people] change like this?",
     "object": {
      "type": "chart",
      "variable": "infected"
     },
     "needs_run": true
    },
    {
     "title": "Which loop is in charge",
     "text": "Early on a reinforcing loop drives growth: more infected people infect more people. Later balancing loops take over: fewer susceptible people left, and people keep their distance. Loop dominance shows when each loop drives the curve.",
     "action": "ask",
     "ask": "Which feedback loops dominate when?",
     "object": {
      "type": "dominance"
     },
     "needs_run": true
    },
    {
     "title": "How people react",
     "text": "The contact response is a lookup table: the more people are ill, the fewer contacts people make. People notice with a delay of a few days.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "lk"
     }
    },
    {
     "title": "What if",
     "text": "Two scenarios change the reaction: people notice within a day, or people do not change their behaviour at all. Each scenario is a variant of a table; the base stays as it is.",
     "action": "goto",
     "goto": "#scenarios"
    },
    {
     "title": "Compare the scenarios",
     "text": "Running the model runs the base and every scenario. Compare them: how much higher is the peak without a behavioural response, and how much earlier?",
     "action": "ask",
     "ask": "Compare the scenarios with the base",
     "object": {
      "type": "scenarios"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Change a constant on the Data page, for example the perception delay, and run again. Ask anything in the command bar; every answer is computed from this model. Close the tour with ✕; Home can start it again.",
     "action": "goto",
     "goto": "#data"
    }
   ]
  }
 },
 "provenance": {
  "notes": "A small textbook-style SIR model with a behavioural response, written for Quopt Studio as the first model on the generic system dynamics step (ROADMAP 7i). The numbers are illustrative, not calibrated to any disease."
 }
}
