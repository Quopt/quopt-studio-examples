{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "logistic-growth",
 "title": "Population growth: exponential and logistic",
 "version": 1,
 "field": "biology",
 "description": "Two populations start with ten individuals. One grows without limit, the other runs into the carrying capacity of its environment and levels off in an S-curve. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "logistic"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Malthus, T. R. (1798). An Essay on the Principle of Population. London",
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
      "exponential",
      "stock",
      "start",
      "growth_exponential",
      "",
      "",
      "Exponential",
      "individuals",
      "Population without limits"
     ],
     [
      "growth_exponential",
      "flow",
      "r * exponential",
      "",
      "",
      "",
      "Exponential",
      "individuals/day",
      "Growth proportional to the population"
     ],
     [
      "logistic",
      "stock",
      "start",
      "growth_logistic",
      "",
      "",
      "Logistic",
      "individuals",
      "Population with a carrying capacity"
     ],
     [
      "growth_logistic",
      "flow",
      "r * logistic * (1 - logistic / capacity)",
      "",
      "",
      "",
      "Logistic",
      "individuals/day",
      "Growth that slows near the carrying capacity"
     ],
     [
      "doubling_time",
      "aux",
      "0.693147 / r",
      "",
      "",
      "",
      "Exponential",
      "days",
      "Doubling time of exponential growth"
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
      "start",
      10,
      "Starting population"
     ],
     [
      "r",
      0.5,
      "Growth rate per day"
     ],
     [
      "capacity",
      500,
      "Carrying capacity K"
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
  "slow": {
   "of": "constants",
   "title": "Half the growth rate",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "r"
     },
     "column": "value",
     "value": 0.25,
     "was": 0.5
    }
   ]
  },
  "bigger_dish": {
   "of": "constants",
   "title": "Twice the carrying capacity",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "capacity"
     },
     "column": "value",
     "value": 1000,
     "was": 500
    }
   ]
  }
 },
 "scenarios": {
  "slow": {
   "title": "Half the growth rate",
   "variants": [
    "slow"
   ]
  },
  "bigger_dish": {
   "title": "Twice the carrying capacity",
   "variants": [
    "bigger_dish"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "logistic-growth",
  "title": "Population growth: exponential and logistic",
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
     "stop": 25,
     "dt": 0.05,
     "save_every": 2
    }
   },
   {
    "id": "c_growth",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "New individuals a day",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "growth_logistic"
     ],
     "type": "area",
     "names": [
      {
       "column": "growth_logistic",
       "name": "New individuals a day"
      }
     ],
     "colours": [
      {
       "name": "growth_logistic",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Growth of the population with a limit"
    }
   },
   {
    "id": "c_logistic",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Individuals",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "logistic"
     ],
     "type": "line",
     "names": [
      {
       "column": "logistic",
       "name": "Individuals"
      }
     ],
     "colours": [
      {
       "name": "logistic",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Population with a limit"
    }
   },
   {
    "id": "early",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The first nine days",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": "<=",
       "value": 9
      }
     ]
    }
   },
   {
    "id": "c_early",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The first nine days",
    "inputs": {
     "data": "early.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "exponential",
      "logistic"
     ],
     "type": "lines",
     "names": [
      {
       "column": "exponential",
       "name": "Without limits"
      },
      {
       "column": "logistic",
       "name": "With a limit"
      }
     ],
     "colours": [
      {
       "name": "exponential",
       "colour": "orange"
      },
      {
       "name": "logistic",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Individuals, the first nine days"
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
    "title": "Exponential and logistic growth",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "logistic",
      "exponential",
      "growth_logistic"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "With plenty of food every individual has the same chance to reproduce, so the growth is proportional to the population: dN/dt = r·N, exponential growth with doubling time ln 2 / r (Malthus 1798).\n\nVerhulst (1838) added that growth slows as the population nears the carrying capacity K: dN/dt = r·N·(1 − N/K). The result is an S-shaped (logistic) curve whose growth is fastest at N = K/2. Gause (1934) confirmed it with yeast and Paramecium in the lab. The model runs both curves side by side.\n\nReferences: Malthus, T. R. (1798). An Essay on the Principle of Population. London; Verhulst, P.-F. (1838). Notice sur la loi que la population suit dans son accroissement. Correspondance mathématique et physique, 10, 113–121; Gause, G. F. (1934). The Struggle for Existence. Williams & Wilkins; Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 1–2\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "With plenty of food every individual has the same chance to reproduce, so the growth is proportional to the population: dN/dt = r·N, exponential growth with doubling time ln 2 / r (Malthus 1798).\n\nVerhulst (1838) added that growth slows as the population nears the carrying capacity K: dN/dt = r·N·(1 − N/K). The result is an S-shaped (logistic) curve whose growth is fastest at N = K/2. Gause (1934) confirmed it with yeast and Paramecium in the lab. The model runs both curves side by side.",
  "references": [
   "Malthus, T. R. (1798). An Essay on the Principle of Population. London",
   "Verhulst, P.-F. (1838). Notice sur la loi que la population suit dans son accroissement. Correspondance mathématique et physique, 10, 113–121",
   "Gause, G. F. (1934). The Struggle for Existence. Williams & Wilkins",
   "Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 1–2"
  ],
  "exercises": [
   "When is the logistic population half the carrying capacity? Is the growth fastest then?",
   "How long does the exponential population take to double? Compare with ln 2 / r.",
   "With twice the carrying capacity, does the population take twice as long to fill it?"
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
    "id": "r",
    "label": "Growth rate",
    "cell": {
     "data": "constants",
     "row": {
      "name": "r"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 1,
    "step": 0.05,
    "unit": "a day",
    "note": "Bacteria grow fast, elephants slowly."
   },
   {
    "id": "capacity",
    "label": "Carrying capacity",
    "cell": {
     "data": "constants",
     "row": {
      "name": "capacity"
     },
     "column": "value"
    },
    "min": 100,
    "max": 1000,
    "step": 50,
    "unit": "individuals",
    "note": "How many the place can feed."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why does nothing grow for ever?\n\n*This example was made with AI. It is for educational purposes only.*\n\nTen individuals land in a place with plenty of food. In one world the food never runs out. In the other there is room for {{k_row.capacity | decimals 0 | thousands}}. After {{at_end.time | decimals 0 | thousands}} days the first population counts {{sim.data.exponential | time = last | decimals 0 | thousands}} and the second {{sim.data.logistic | time = last | decimals 0 | thousands}}.\n\n**What you learn here:** the difference between exponential and logistic growth, what a growth rate and a carrying capacity are, and when growth is fastest."
   },
   {
    "type": "chart",
    "step": "c_early"
   },
   {
    "type": "text",
    "text": "At first you cannot tell the two apart. That is why a limit often comes as a surprise."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach individual has the same chance to have young, so more individuals have more young.\n\n- **Without limits:** growth = r × population. The population doubles again and again, every {{sim.data.doubling_time | time = last | decimals 1 | thousands}} days.\n- **With a limit:** growth = r × population × (1 − population ÷ capacity). The last part is the share of the room that is still free. It starts near 1 and ends at 0.\n\nHere r, the **growth rate**, is {{k_row.r | decimals 1 | thousands}} a day. The **carrying capacity** is {{k_row.capacity | decimals 0 | thousands}}: the number that the place can feed."
   },
   {
    "type": "text",
    "text": "## Change the place and the species\n\nPredict first, then move the sliders.\n\n1. Make the place twice as large. Does it take twice as long to fill?\n2. Halve the growth rate. What changes: where the curve ends, or when it gets there?"
   },
   {
    "type": "sliders",
    "text": "**After 10 days:** {{sim.data.logistic | time = 10 | decimals 0 | thousands}}, with your choices **{{sim.data.logistic | time = 10 | choices | decimals 0 | thousands}}**\n\n**At the end:** {{sim.data.logistic | time = last | decimals 0 | thousands}}, with your choices **{{sim.data.logistic | time = last | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_logistic"
   },
   {
    "type": "chart",
    "step": "c_growth"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe capacity decides **where** the curve ends, the growth rate decides **how fast** it gets there. A place twice as large fills only a little later, because the population keeps doubling. The growth is fastest when the place is half full."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the doubling time is 0.693 ÷ r. Work it out for r = 0.25 and check it with the first chart. *(2.8 days.)*\n2. **By hand:** at which number does this population grow fastest? *(Half of the capacity, 250.)*\n3. **Together:** find something that grew fast and then levelled off, such as phones per household. What was the limit?"
   },
   {
    "type": "calculation",
    "notes": {
     "sim": "Adds the growth of every small step in time to both populations."
    }
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThere are no ages, no seasons, no enemies and no chance. Every individual is the same, and the place stays the same."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Verhulst, P.-F. (1838). Notice sur la loi que la population suit dans son accroissement. *Correspondance mathématique et physique*, 10, 113–121. The first logistic curve.\n- Malthus, T. R. (1798). *An Essay on the Principle of Population*. London. Growth without limits, and why it cannot last.\n\n**The theory**\n\n- OpenStax Biology 2e, [Environmental limits to population growth](https://openstax.org/books/biology-2e/pages/45-3-environmental-limits-to-population-growth). A free textbook section with pictures.\n\n**Going further**\n\n- Gause, G. F. (1934). [The Struggle for Existence](https://archive.org/stream/struggleforexist00gauz/struggleforexist00gauz_djvu.txt). Williams & Wilkins. The experiments, free to read.\n- Gotelli, N. J. (2008). *A Primer of Ecology* (4th ed.), chapters 1 and 2. Sinauer."
   }
  ],
  "questions": [
   {
    "question": "Why is growth fastest halfway?",
    "answer": "Growth needs two things: parents and room. At the start there is room but there are few parents. At the end there are many parents but no room. Halfway the product of the two is largest."
   },
   {
    "question": "Does real life follow this curve?",
    "answer": "Sometimes, in a laboratory. Gause (1934) grew yeast and single-celled animals in tubes and found this S-shape. In nature the capacity changes with the seasons, and populations often shoot past it and fall back."
   },
   {
    "question": "Can a population grow above the capacity?",
    "answer": "In this model only if it starts there. Then the part between brackets is negative and the population shrinks to the capacity. With a delay between birth and eating it can shoot past: see the Kaibab deer."
   }
  ],
  "tour": {
   "title": "Population growth: exponential and logistic: a short tour",
   "steps": [
    {
     "title": "Population growth: exponential and logistic",
     "text": "Two populations start with ten individuals. One grows without limit, the other runs into the carrying capacity of its environment and levels off in an S-curve.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "With plenty of food every individual has the same chance to reproduce, so the growth is proportional to the population: dN/dt = r·N, exponential growth with doubling time ln 2 / r (Malthus 1798).",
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
     "ask": "Why does Population with a carrying capacity [individuals] change like this?",
     "object": {
      "type": "chart",
      "variable": "logistic"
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
     "text": "Try these:\n\n1. When is the logistic population half the carrying capacity? Is the growth fastest then?\n2. How long does the exponential population take to double? Compare with ln 2 / r.\n3. With twice the carrying capacity, does the population take twice as long to fill it?"
    }
   ]
  }
 }
}
