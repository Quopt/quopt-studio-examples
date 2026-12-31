{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "competition",
 "title": "Competition: two species, one niche",
 "version": 1,
 "field": "biology",
 "description": "Two species compete for the same food. Depending on how strongly each hinders the other, one wins and the other dies out, or both live on together. The model shows Gause's competitive exclusion principle. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "species_1"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Lotka, A. J. (1925). Elements of Physical Biology. Williams & Wilkins",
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
      "species_1",
      "stock",
      "10",
      "growth_1",
      "",
      "",
      "Species 1",
      "individuals",
      "Species 1"
     ],
     [
      "species_2",
      "stock",
      "10",
      "growth_2",
      "",
      "",
      "Species 2",
      "individuals",
      "Species 2"
     ],
     [
      "growth_1",
      "flow",
      "r1 * species_1 * (k1 - species_1 - alpha * species_2) / k1",
      "",
      "",
      "",
      "Species 1",
      "individuals/day",
      "Growth of species 1, hindered by both"
     ],
     [
      "growth_2",
      "flow",
      "r2 * species_2 * (k2 - species_2 - beta * species_1) / k2",
      "",
      "",
      "",
      "Species 2",
      "individuals/day",
      "Growth of species 2, hindered by both"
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
      "r1",
      0.8,
      "Growth rate of species 1 per day"
     ],
     [
      "r2",
      0.6,
      "Growth rate of species 2 per day"
     ],
     [
      "k1",
      500,
      "Carrying capacity of species 1 alone"
     ],
     [
      "k2",
      400,
      "Carrying capacity of species 2 alone"
     ],
     [
      "alpha",
      0.5,
      "Effect of one individual of species 2 on species 1"
     ],
     [
      "beta",
      0.5,
      "Effect of one individual of species 1 on species 2"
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
  "exclusion": {
   "of": "constants",
   "title": "Strong competition: species 1 wins",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "alpha"
     },
     "column": "value",
     "value": 0.7,
     "was": 0.5
    },
    {
     "match": {
      "name": "beta"
     },
     "column": "value",
     "value": 1.4,
     "was": 0.5
    }
   ]
  },
  "equal": {
   "of": "constants",
   "title": "Complete competitors",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "alpha"
     },
     "column": "value",
     "value": 1,
     "was": 0.5
    },
    {
     "match": {
      "name": "beta"
     },
     "column": "value",
     "value": 1,
     "was": 0.5
    }
   ]
  }
 },
 "scenarios": {
  "exclusion": {
   "title": "Strong competition: species 1 wins",
   "variants": [
    "exclusion"
   ]
  },
  "equal": {
   "title": "Complete competitors",
   "variants": [
    "equal"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "competition",
  "title": "Competition: two species, one niche",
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
    "id": "k_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The constants in one row",
    "inputs": {
     "data": "k.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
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
     "dt": 0.05,
     "save_every": 8
    }
   },
   {
    "id": "at_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last moment",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two competing species",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "species_1",
      "species_2"
     ]
    }
   },
   {
    "id": "c_2",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Species 2",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "species_2"
     ],
     "type": "line",
     "names": [
      {
       "column": "species_2",
       "name": "Species 2"
      }
     ],
     "colours": [
      {
       "name": "species_2",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Species 2"
    }
   },
   {
    "id": "c_1",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Species 1",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "species_1"
     ],
     "type": "line",
     "names": [
      {
       "column": "species_1",
       "name": "Species 1"
      }
     ],
     "colours": [
      {
       "name": "species_1",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Species 1"
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Both species",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "species_1",
      "species_2"
     ],
     "type": "lines",
     "names": [
      {
       "column": "species_1",
       "name": "Species 1"
      },
      {
       "column": "species_2",
       "name": "Species 2"
      }
     ],
     "colours": [
      {
       "name": "species_1",
       "colour": "blue"
      },
      {
       "name": "species_2",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Individuals of each species"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The Lotka–Volterra competition model gives each species logistic growth in which the other species also uses up capacity: dN₁/dt = r₁·N₁·(K₁ − N₁ − α·N₂)/K₁ and the same for N₂ with β. α says how much one individual of species 2 counts against species 1.\n\nWhen each species hinders itself more than the other (α < K₁/K₂ and β < K₂/K₁) they coexist; otherwise one wins. Gause (1934) showed it with two Paramecium species: in one tube one always drove the other out. Complete competitors cannot coexist.\n\nReferences: Lotka, A. J. (1925). Elements of Physical Biology. Williams & Wilkins; Volterra, V. (1926). Variazioni e fluttuazioni del numero d'individui in specie animali conviventi. Memorie della Regia Accademia dei Lincei, 2, 31–113; Gause, G. F. (1934). The Struggle for Existence. Williams & Wilkins; Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 5\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The Lotka–Volterra competition model gives each species logistic growth in which the other species also uses up capacity: dN₁/dt = r₁·N₁·(K₁ − N₁ − α·N₂)/K₁ and the same for N₂ with β. α says how much one individual of species 2 counts against species 1.\n\nWhen each species hinders itself more than the other (α < K₁/K₂ and β < K₂/K₁) they coexist; otherwise one wins. Gause (1934) showed it with two Paramecium species: in one tube one always drove the other out. Complete competitors cannot coexist.",
  "references": [
   "Lotka, A. J. (1925). Elements of Physical Biology. Williams & Wilkins",
   "Volterra, V. (1926). Variazioni e fluttuazioni del numero d'individui in specie animali conviventi. Memorie della Regia Accademia dei Lincei, 2, 31–113",
   "Gause, G. F. (1934). The Struggle for Existence. Williams & Wilkins",
   "Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 5"
  ],
  "exercises": [
   "Where do the two species settle when they coexist? Solve the two equilibrium equations and compare.",
   "In the strong competition scenario, how long does species 2 last?",
   "Find the value of β at which species 2 can no longer survive."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "alpha",
    "label": "How much species 2 hinders species 1 (α)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "alpha"
     },
     "column": "value"
    },
    "min": 0,
    "max": 2,
    "step": 0.05,
    "unit": "",
    "note": "0: they eat different things. 1: an individual of species 2 counts as one of your own.",
    "min_text": "not at all",
    "max_text": "very much"
   },
   {
    "id": "beta",
    "label": "How much species 1 hinders species 2 (β)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "beta"
     },
     "column": "value"
    },
    "min": 0,
    "max": 2,
    "step": 0.05,
    "unit": "",
    "note": "The same the other way round.",
    "min_text": "not at all",
    "max_text": "very much"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Two species, one meal\n\n*This example was made with AI. It is for educational purposes only.*\n\nTwo species eat the same food. Each could fill the place alone: species 1 with {{k_row.k1 | decimals 0 | thousands}} individuals, species 2 with {{k_row.k2 | decimals 0 | thousands}}. Together they settle at {{sim.data.species_1 | time = last | decimals 0 | thousands}} and {{sim.data.species_2 | time = last | decimals 0 | thousands}}. When can they share, and when does one push the other out?\n\n**What you learn here:** what competition between species is, what decides who wins, and why two species cannot live on exactly the same thing."
   },
   {
    "type": "chart",
    "step": "c_both"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach species grows until its place is full. The other species takes part of that place.\n\n- Room for species 1 = capacity 1 − species 1 − **α** × species 2\n- Room for species 2 = capacity 2 − species 2 − **β** × species 1\n\nα says how much one individual of species 2 counts for species 1. With α = 0 they do not meet at all. With α = 1 the other eats as much of your food as your own kind does. Here α is {{k_row.alpha | decimals 1 | thousands}} and β is {{k_row.beta | decimals 1 | thousands}}."
   },
   {
    "type": "text",
    "text": "## Let them compete harder\n\nPredict first, then move the sliders.\n\n1. Raise β until species 2 cannot survive. At which value does that happen?\n2. Set both to 1.5. Who wins, and why not the other?\n3. Set both to 0. What do you see?"
   },
   {
    "type": "sliders",
    "text": "**Species 1 at the end:** {{sim.data.species_1 | time = last | decimals 0 | thousands}}, with your choices **{{sim.data.species_1 | time = last | choices | decimals 0 | thousands}}**\n\n**Species 2 at the end:** {{sim.data.species_2 | time = last | decimals 0 | thousands}}, with your choices **{{sim.data.species_2 | time = last | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_1"
   },
   {
    "type": "chart",
    "step": "c_2"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nSpecies 2 dies out when β is above 0.8: that is capacity 2 divided by capacity 1. Just above 0.8 it goes slowly. The two live together only when each species hinders **itself** more than it hinders the other. That is the **competitive exclusion principle**: two species that live on exactly the same thing cannot stay together."
   },
   {
    "type": "text",
    "text": "## Questions\n\nThink of your own answer first. Then open the question."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Work it out yourself\n\n1. **By hand:** at the end nothing changes, so the room is 0 for both. Solve N1 = 500 − 0.5 × N2 and N2 = 400 − 0.5 × N1. *(N1 = 400 and N2 = 200.)*\n2. **Together:** name two animals in your neighbourhood that eat nearly the same. What do they do differently?\n3. **Try:** what if species 2 is a new, invasive species? Which slider describes a strong invader?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThere are two species and one kind of place. A real landscape has corners where the weaker species can hide, enemies that eat the stronger one, and bad years that mix things up."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Lotka, A. J. (1925). *Elements of Physical Biology*. Williams & Wilkins.\n- Volterra, V. (1926). Variazioni e fluttuazioni del numero d'individui in specie animali conviventi. *Memorie della Regia Accademia dei Lincei*, 2, 31–113.\n- Gause, G. F. (1934). [The Struggle for Existence](https://archive.org/stream/struggleforexist00gauz/struggleforexist00gauz_djvu.txt). Williams & Wilkins. Two species in one tube, free to read.\n\n**The theory**\n\n- OpenStax Biology 2e, [Community ecology](https://openstax.org/books/biology-2e/pages/45-6-community-ecology). Competition, niches and enemies in a free textbook.\n\n**Going further**\n\n- Gotelli, N. J. (2008). *A Primer of Ecology* (4th ed.), chapter 5. Sinauer. How to see the outcome in a drawing."
   }
  ],
  "questions": [
   {
    "question": "Then why are there so many species?",
    "answer": "Because they are not after exactly the same thing. They eat at another height, another time or another size of seed. Ecologists call that a niche. Every difference makes α and β smaller."
   },
   {
    "question": "What happens when both hinder each other strongly?",
    "answer": "One of them wins, and which one can depend on the start. The species that is ahead keeps the other down. Both species start at 10 here, so the one that grows faster or has more room gets ahead."
   },
   {
    "question": "Does growing faster help?",
    "answer": "Not when they can live together: then the end depends only on the capacities, α and β. Growing faster only helps to get ahead."
   }
  ],
  "tour": {
   "title": "Competition: two species, one niche: a short tour",
   "steps": [
    {
     "title": "Competition: two species, one niche",
     "text": "Two species compete for the same food. Depending on how strongly each hinders the other, one wins and the other dies out, or both live on together. The model shows Gause's competitive exclusion principle.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The Lotka–Volterra competition model gives each species logistic growth in which the other species also uses up capacity: dN₁/dt = r₁·N₁·(K₁ − N₁ − α·N₂)/K₁ and the same for N₂ with β. α says how much one individual of species 2 counts against species 1.",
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
     "ask": "Why does Species 1 [individuals] change like this?",
     "object": {
      "type": "chart",
      "variable": "species_1"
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
     "text": "Try these:\n\n1. Where do the two species settle when they coexist? Solve the two equilibrium equations and compare.\n2. In the strong competition scenario, how long does species 2 last?\n3. Find the value of β at which species 2 can no longer survive."
    }
   ]
  }
 }
}
