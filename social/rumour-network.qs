{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "rumour-network",
 "title": "Rumours on a small-world network",
 "version": 1,
 "field": "social",
 "description": "A rumour starts with one person in a network of 1,000 people who each know a few others. People pass it on, and lose interest when they meet others who already know. Rewiring a few links (a small world) speeds the spread enormously.",
 "data": {
  "agents": {
   "title": "Agents",
   "description": "How many agents start in each state.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "count"
    ],
    "rows": [
     [
      "ignorant",
      999
     ],
     [
      "spreader",
      1
     ],
     [
      "stifler",
      0
     ]
    ]
   }
  },
  "rules": {
   "title": "Rules",
   "description": "The chance per step to change state; with a contact state, per neighbour in that state.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability",
     "contact"
    ],
    "rows": [
     [
      "ignorant",
      "spreader",
      0.3,
      "spreader"
     ],
     [
      "spreader",
      "stifler",
      0.05,
      "spreader"
     ],
     [
      "spreader",
      "stifler",
      0.05,
      "stifler"
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "rumour-network",
  "title": "Rumours on a small-world network",
  "steps": [
   {
    "id": "ag",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "agents"
    }
   },
   {
    "id": "ru",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "rules"
    }
   },
   {
    "id": "abm",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "Rumours on a small-world network",
    "inputs": {
     "agents": "ag.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "network",
     "steps": 120,
     "neighbours": 6,
     "rewire": 0.1,
     "replications": 5,
     "seed": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Who knows the rumour",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "spreader",
      "ignorant",
      "stifler"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Daley and Kendall (1964) modelled rumours like epidemics with three groups: ignorants, spreaders and stiflers. A spreader passes the rumour to ignorant contacts and turns stifler on meeting people who already know.\n\nWatts and Strogatz (1998) showed that in a ring where each person knows only neighbours, news travels slowly, but rewiring a small share of links to random people creates shortcuts: path lengths drop while friends of friends still know each other (a small world). That is why rumours, innovations and diseases spread so fast in real social networks.\n\nReferences: Daley, D. J., & Kendall, D. G. (1964). Epidemics and rumours. Nature, 204, 1118; Watts, D. J., & Strogatz, S. H. (1998). Collective dynamics of 'small-world' networks. Nature, 393, 440–442; Easley, D., & Kleinberg, J. (2010). Networks, Crowds, and Markets, ch. 20–21. Cambridge University Press\n\nData: The model makes its own agents and draws; no observed data.",
  "theory": "Daley and Kendall (1964) modelled rumours like epidemics with three groups: ignorants, spreaders and stiflers. A spreader passes the rumour to ignorant contacts and turns stifler on meeting people who already know.\n\nWatts and Strogatz (1998) showed that in a ring where each person knows only neighbours, news travels slowly, but rewiring a small share of links to random people creates shortcuts: path lengths drop while friends of friends still know each other (a small world). That is why rumours, innovations and diseases spread so fast in real social networks.",
  "references": [
   "Daley, D. J., & Kendall, D. G. (1964). Epidemics and rumours. Nature, 204, 1118",
   "Watts, D. J., & Strogatz, S. H. (1998). Collective dynamics of 'small-world' networks. Nature, 393, 440–442",
   "Easley, D., & Kleinberg, J. (2010). Networks, Crowds, and Markets, ch. 20–21. Cambridge University Press"
  ],
  "exercises": [
   "How long does it take until half the network has heard the rumour?",
   "Set rewire to 0 (a plain ring). How much slower is the spread? And with rewire 1 (random)?",
   "Does everyone hear the rumour in the end? Why not?"
  ],
  "data": "The model makes its own agents and draws; no observed data."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Rumours on a small-world network: a short tour",
   "steps": [
    {
     "title": "Rumours on a small-world network",
     "text": "A rumour starts with one person in a network of 1,000 people who each know a few others. People pass it on, and lose interest when they meet others who already know. Rewiring a few links (a small world) speeds the spread enormously.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Daley and Kendall (1964) modelled rumours like epidemics with three groups: ignorants, spreaders and stiflers. A spreader passes the rumour to ignorant contacts and turns stifler on meeting people who already know.",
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
      "id": "abm"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How long does it take until half the network has heard the rumour?\n2. Set rewire to 0 (a plain ring). How much slower is the spread? And with rewire 1 (random)?\n3. Does everyone hear the rumour in the end? Why not?"
    }
   ]
  }
 }
}
