{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "island-biogeography",
 "title": "Island biogeography: how many species?",
 "version": 1,
 "field": "biology",
 "description": "New species reach an island from the mainland and species on the island die out. The number of species settles where the two balance, and that number depends on the island's size and distance. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "species"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "MacArthur, R. H., & Wilson, E. O. (1967). The Theory of Island Biogeography. Princeton University Press",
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
      "species",
      "stock",
      "0",
      "immigration",
      "extinction",
      "",
      "Island",
      "species",
      "Species on the island"
     ],
     [
      "immigration",
      "flow",
      "immigration_max * (1 - species / pool)",
      "",
      "",
      "",
      "Island",
      "species/year",
      "New species arriving"
     ],
     [
      "extinction",
      "flow",
      "extinction_max * species / pool",
      "",
      "",
      "",
      "Island",
      "species/year",
      "Species dying out"
     ],
     [
      "equilibrium",
      "aux",
      "pool * immigration_max / (immigration_max + extinction_max)",
      "",
      "",
      "",
      "Island",
      "species",
      "Equilibrium number S*"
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
      "pool",
      100,
      "Species on the mainland"
     ],
     [
      "immigration_max",
      10,
      "Arrivals per year on an empty island (near: high)"
     ],
     [
      "extinction_max",
      15,
      "Extinctions per year if every species were present (small: high)"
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
  "far": {
   "of": "constants",
   "title": "Far island",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "immigration_max"
     },
     "column": "value",
     "value": 3,
     "was": 10
    }
   ]
  },
  "large": {
   "of": "constants",
   "title": "Large island",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "extinction_max"
     },
     "column": "value",
     "value": 5,
     "was": 15
    }
   ]
  }
 },
 "scenarios": {
  "far": {
   "title": "Far island",
   "variants": [
    "far"
   ]
  },
  "large": {
   "title": "Large island",
   "variants": [
    "large"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "island-biogeography",
  "title": "Island biogeography: how many species?",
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
     "stop": 50,
     "dt": 0.05,
     "save_every": 5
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
    "title": "Species on the island",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "species",
      "immigration",
      "extinction",
      "equilibrium"
     ]
    }
   },
   {
    "id": "c_rates",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Arrive and die out",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "immigration",
      "extinction"
     ],
     "type": "lines",
     "names": [
      {
       "column": "immigration",
       "name": "Arrive"
      },
      {
       "column": "extinction",
       "name": "Die out"
      }
     ],
     "colours": [
      {
       "name": "immigration",
       "colour": "blue"
      },
      {
       "name": "extinction",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Species a year"
    }
   },
   {
    "id": "c_species",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Species on the island",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "species"
     ],
     "type": "area",
     "names": [
      {
       "column": "species",
       "name": "Species on the island"
      }
     ],
     "colours": [
      {
       "name": "species",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Species on the island"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "MacArthur and Wilson (1963, 1967) explained species numbers on islands by a balance. Immigration falls as the island fills: I = I₀·(1 − S/P), with P the mainland pool. Extinction rises with the number of species: E = E₀·S/P. The equilibrium S* = P·I₀/(I₀ + E₀) has a steady turnover: species keep changing while the number stays.\n\nNear islands get more immigrants (higher I₀) and large islands fewer extinctions (lower E₀), so large, near islands hold the most species. Simberloff and Wilson (1969) tested it by fumigating small mangrove islands and watching the insects come back to the old number.\n\nReferences: MacArthur, R. H., & Wilson, E. O. (1967). The Theory of Island Biogeography. Princeton University Press; Simberloff, D. S., & Wilson, E. O. (1969). Experimental zoogeography of islands: the colonization of empty islands. Ecology, 50(2), 278–296; Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 7\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "MacArthur and Wilson (1963, 1967) explained species numbers on islands by a balance. Immigration falls as the island fills: I = I₀·(1 − S/P), with P the mainland pool. Extinction rises with the number of species: E = E₀·S/P. The equilibrium S* = P·I₀/(I₀ + E₀) has a steady turnover: species keep changing while the number stays.\n\nNear islands get more immigrants (higher I₀) and large islands fewer extinctions (lower E₀), so large, near islands hold the most species. Simberloff and Wilson (1969) tested it by fumigating small mangrove islands and watching the insects come back to the old number.",
  "references": [
   "MacArthur, R. H., & Wilson, E. O. (1967). The Theory of Island Biogeography. Princeton University Press",
   "Simberloff, D. S., & Wilson, E. O. (1969). Experimental zoogeography of islands: the colonization of empty islands. Ecology, 50(2), 278–296",
   "Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 7"
  ],
  "exercises": [
   "Where does the number settle? Compare with S* = P·I₀/(I₀ + E₀).",
   "Which matters more here: being near or being large?",
   "At equilibrium, how many species arrive and die out per year?"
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
    "id": "immigration_max",
    "label": "Arrivals on an empty island",
    "cell": {
     "data": "constants",
     "row": {
      "name": "immigration_max"
     },
     "column": "value"
    },
    "min": 1,
    "max": 40,
    "step": 1,
    "unit": "a year",
    "note": "Near the coast many species find the island.",
    "min_text": "far away",
    "max_text": "near the coast"
   },
   {
    "id": "extinction_max",
    "label": "Losses on a full island",
    "cell": {
     "data": "constants",
     "row": {
      "name": "extinction_max"
     },
     "column": "value"
    },
    "min": 1,
    "max": 40,
    "step": 1,
    "unit": "a year",
    "note": "On a small island a population is small, and one bad year can end it.",
    "min_text": "large island",
    "max_text": "small island"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How many species fit on an island?\n\n*This example was made with AI. It is for educational purposes only.*\n\nAn island rises from the sea, empty. Birds, seeds and beetles arrive from the mainland, where {{k_row.pool | decimals 0 | thousands}} species live. After {{at_end.time | decimals 0 | thousands}} years {{sim.data.species | time = last | decimals 0 | thousands}} species live on the island. Species keep arriving, so why does the number stop there?\n\n**What you learn here:** what a dynamic balance is, and why large islands near the coast have the most species."
   },
   {
    "type": "chart",
    "step": "c_species"
   },
   {
    "type": "chart",
    "step": "c_rates"
   },
   {
    "type": "text",
    "text": "The two lines meet. From then on as many species arrive as die out. The number stays the same, but the names on the list keep changing. That is a **dynamic balance**."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n- **Arrivals** = most arrivals × share of the mainland species that are not there yet. On a full island nobody new can arrive.\n- **Losses** = most losses × share of the mainland species that are there. More species, more that can disappear.\n\nNear the coast the most arrivals are high. On a large island populations are large, so few die out and the most losses are low. Here they are {{k_row.immigration_max | decimals 0 | thousands}} and {{k_row.extinction_max | decimals 0 | thousands}} species a year."
   },
   {
    "type": "text",
    "text": "## Move and stretch the island\n\nPredict first, then move the sliders.\n\n1. Move the island far away. Does it end with fewer species, does it take longer, or both?\n2. Make it both far and large. Can size make up for distance?\n3. Set both sliders to the same value. Which number do you always get?"
   },
   {
    "type": "sliders",
    "text": "**Species at the end:** {{sim.data.species | time = last | decimals 0 | thousands}}, with your choices **{{sim.data.species | time = last | choices | decimals 0 | thousands}}**\n\n**New species a year at the end:** {{sim.data.immigration | time = last | decimals 1 | thousands}}, with your choices **{{sim.data.immigration | time = last | choices | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_species"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe number of species depends only on the **ratio** of arrivals and losses. When they are equal, half of the mainland species live on the island. How fast the island fills depends on their sum."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the balance is pool × arrivals ÷ (arrivals + losses). Work it out for this island. *(100 × 10 ÷ 25 = 40.)*\n2. **On the map:** find two islands of the same size at different distances from the coast. Look up how many kinds of birds breed there.\n3. **Discuss:** one large nature area or ten small ones with the same total surface. What does the model say, and what does it leave out?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nAll species are the same here. In reality good flyers come first, some species need others, and new species can arise on the island itself."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- MacArthur, R. H., & Wilson, E. O. (1967). *The Theory of Island Biogeography*. Princeton University Press.\n- Simberloff, D. S., & Wilson, E. O. (1969). [Experimental zoogeography of islands: the colonization of empty islands](https://is.muni.cz/el/sci/podzim2016/Bi8710/um/65297276/Simberloff_Wilson_colonisation.pdf). *Ecology*, 50(2), 278–296.\n\n**The theory**\n\n- OpenStax Biology 2e, [Community ecology](https://openstax.org/books/biology-2e/pages/45-6-community-ecology). How communities of species are built up.\n\n**Going further**\n\n- Gotelli, N. J. (2008). *A Primer of Ecology* (4th ed.), chapter 7. Sinauer."
   }
  ],
  "questions": [
   {
    "question": "Did anyone test this?",
    "answer": "Yes. Simberloff and Wilson covered six tiny mangrove islands in Florida, removed all insects and spiders with gas and counted the return. Within about a year the numbers were near the old level, often with other species."
   },
   {
    "question": "Is this only about islands in the sea?",
    "answer": "No. A forest between fields, a pond or a mountain top is an island for the species that live there. That is why nature areas are connected by corridors: a corridor raises the arrivals."
   }
  ],
  "tour": {
   "title": "Island biogeography: how many species?: a short tour",
   "steps": [
    {
     "title": "Island biogeography: how many species?",
     "text": "New species reach an island from the mainland and species on the island die out. The number of species settles where the two balance, and that number depends on the island's size and distance.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "MacArthur and Wilson (1963, 1967) explained species numbers on islands by a balance. Immigration falls as the island fills: I = I₀·(1 − S/P), with P the mainland pool. Extinction rises with the number of species: E = E₀·S/P. The equilibrium S* = P·I₀/(I₀ + E₀) has a steady turnover: species keep changing while the number stays.",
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
     "ask": "Why does Species on the island [species] change like this?",
     "object": {
      "type": "chart",
      "variable": "species"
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
     "text": "Try these:\n\n1. Where does the number settle? Compare with S* = P·I₀/(I₀ + E₀).\n2. Which matters more here: being near or being large?\n3. At equilibrium, how many species arrive and die out per year?"
    }
   ]
  }
 }
}
