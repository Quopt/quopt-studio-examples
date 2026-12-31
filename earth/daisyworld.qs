{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "daisyworld",
 "title": "Daisyworld: life that regulates its planet",
 "version": 1,
 "field": "earth",
 "description": "A planet is covered by black and white daisies. As its sun grows brighter, the daisies change the planet's colour and keep its temperature almost constant for a long time. Lovelock and Watson's parable of planetary self-regulation. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "planet_temp"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Watson, A. J., & Lovelock, J. E. (1983). Biological homeostasis of the global environment: the parable of Daisyworld. Tellus B, 35(4), 284–289",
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
      "black",
      "stock",
      "0.01",
      "growth_black",
      "",
      "",
      "Daisies",
      "share",
      "Share of the planet with black daisies"
     ],
     [
      "white",
      "stock",
      "0.01",
      "growth_white",
      "",
      "",
      "Daisies",
      "share",
      "Share of the planet with white daisies"
     ],
     [
      "luminosity",
      "stock",
      "0.6",
      "brightening",
      "",
      "",
      "Sun",
      "",
      "Solar luminosity relative to today"
     ],
     [
      "brightening",
      "flow",
      "lum_rate",
      "",
      "",
      "",
      "Sun",
      "1/time",
      "The sun slowly brightens"
     ],
     [
      "bare",
      "aux",
      "MAX(1 - black - white, 0)",
      "",
      "",
      "",
      "Daisies",
      "share",
      "Bare ground"
     ],
     [
      "albedo",
      "aux",
      "bare * 0.5 + black * 0.25 + white * 0.75",
      "",
      "",
      "",
      "Planet",
      "",
      "Planetary albedo"
     ],
     [
      "planet_temp",
      "aux",
      "SQRT(SQRT(flux * luminosity * (1 - albedo) / 5.670374e-8)) - 273",
      "",
      "",
      "",
      "Planet",
      "°C",
      "Planet temperature"
     ],
     [
      "bare_planet_temp",
      "aux",
      "SQRT(SQRT(flux * luminosity * 0.5 / 5.670374e-8)) - 273",
      "",
      "",
      "",
      "Planet",
      "°C",
      "Temperature of a planet without daisies"
     ],
     [
      "temp_black",
      "aux",
      "planet_temp + q * (albedo - 0.25)",
      "",
      "",
      "",
      "Daisies",
      "°C",
      "Local temperature of black daisies"
     ],
     [
      "temp_white",
      "aux",
      "planet_temp + q * (albedo - 0.75)",
      "",
      "",
      "",
      "Daisies",
      "°C",
      "Local temperature of white daisies"
     ],
     [
      "growth_rate_black",
      "aux",
      "MAX(1 - 0.003265 * (22.5 - temp_black) ^ 2, 0)",
      "",
      "",
      "",
      "Daisies",
      "1/time",
      "Growth rate of black daisies: best at 22.5 °C"
     ],
     [
      "growth_rate_white",
      "aux",
      "MAX(1 - 0.003265 * (22.5 - temp_white) ^ 2, 0)",
      "",
      "",
      "",
      "Daisies",
      "1/time",
      "Growth rate of white daisies"
     ],
     [
      "growth_black",
      "flow",
      "black * (bare * growth_rate_black - death) + 0.001 * bare",
      "",
      "",
      "",
      "Daisies",
      "1/time",
      "Spread minus death, plus a few seeds"
     ],
     [
      "growth_white",
      "flow",
      "white * (bare * growth_rate_white - death) + 0.001 * bare",
      "",
      "",
      "",
      "Daisies",
      "1/time",
      "Spread minus death, plus a few seeds"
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
      "flux",
      917,
      "Solar flux at luminosity 1 (W/m²)"
     ],
     [
      "q",
      20,
      "How much warmer a dark patch is than the planet (°C per unit albedo)"
     ],
     [
      "death",
      0.3,
      "Death rate of daisies"
     ],
     [
      "lum_rate",
      0.0012,
      "Brightening of the sun per time unit"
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
  "fast_sun": {
   "of": "constants",
   "title": "Sun brightens three times faster",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "lum_rate"
     },
     "column": "value",
     "value": 0.0036,
     "was": 0.0012
    }
   ]
  }
 },
 "scenarios": {
  "fast_sun": {
   "title": "Sun brightens three times faster",
   "variants": [
    "fast_sun"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "daisyworld",
  "title": "Daisyworld: life that regulates its planet",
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
     "stop": 1000,
     "dt": 0.1,
     "save_every": 50
    }
   },
   {
    "id": "ok",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Moments between 15 and 30 °C",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "mild",
     "expr": "5 if planet_temp >= 15 and planet_temp <= 30 else 0"
    }
   },
   {
    "id": "ok_bare",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The same without daisies",
    "inputs": {
     "data": "ok.data"
    },
    "params": {
     "name": "mild_bare",
     "expr": "5 if bare_planet_temp >= 15 and bare_planet_temp <= 30 else 0"
    }
   },
   {
    "id": "mild",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Time with a mild temperature",
    "inputs": {
     "data": "ok_bare.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "mild",
       "name": "with"
      },
      {
       "fn": "sum",
       "column": "mild_bare",
       "name": "without"
      }
     ]
    }
   },
   {
    "id": "c_w",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "White daisies",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "white"
     ],
     "type": "area",
     "names": [
      {
       "column": "white",
       "name": "White daisies"
      }
     ],
     "colours": [
      {
       "name": "white",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Share with white daisies"
    }
   },
   {
    "id": "c_b",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Black daisies",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "black"
     ],
     "type": "area",
     "names": [
      {
       "column": "black",
       "name": "Black daisies"
      }
     ],
     "colours": [
      {
       "name": "black",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Share with black daisies"
    }
   },
   {
    "id": "c_temp",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Temperature, °C",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "planet_temp"
     ],
     "type": "line",
     "names": [
      {
       "column": "planet_temp",
       "name": "Temperature, °C"
      }
     ],
     "colours": [
      {
       "name": "planet_temp",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Temperature of the planet with daisies, °C"
    }
   },
   {
    "id": "c_d",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Daisies",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "black",
      "white"
     ],
     "type": "lines",
     "names": [
      {
       "column": "black",
       "name": "Black daisies"
      },
      {
       "column": "white",
       "name": "White daisies"
      }
     ],
     "colours": [
      {
       "name": "black",
       "colour": "purple"
      },
      {
       "name": "white",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Share of the planet with black and with white daisies"
    }
   },
   {
    "id": "c_t",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Temperature",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "planet_temp",
      "bare_planet_temp"
     ],
     "type": "lines",
     "names": [
      {
       "column": "planet_temp",
       "name": "With daisies"
      },
      {
       "column": "bare_planet_temp",
       "name": "Bare planet"
      }
     ],
     "colours": [
      {
       "name": "planet_temp",
       "colour": "green"
      },
      {
       "name": "bare_planet_temp",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Temperature of the planet, °C"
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
    "title": "Planet temperature and daisy cover as the sun brightens",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "planet_temp",
      "bare_planet_temp",
      "black",
      "white"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Watson and Lovelock (1983) imagined a planet with two daisy species. Black daisies absorb more light and warm their surroundings; white daisies reflect it and cool them. Both grow best at 22.5 °C.\n\nAs the sun brightens, black daisies thrive first and warm the planet; later white daisies take over and cool it. Over a wide range of luminosity the temperature stays near the optimum, far flatter than on a bare planet. Daisyworld shows how feedback between life and environment can regulate a system without any purpose, the core idea of the Gaia hypothesis.\n\nReferences: Watson, A. J., & Lovelock, J. E. (1983). Biological homeostasis of the global environment: the parable of Daisyworld. Tellus B, 35(4), 284–289; Wood, A. J., Ackland, G. J., Dyke, J. G., Williams, H. T. P., & Lenton, T. M. (2008). Daisyworld: a review. Reviews of Geophysics, 46(1), RG1001; Lenton, T. M. (1998). Gaia and natural selection. Nature, 394, 439–447\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Watson and Lovelock (1983) imagined a planet with two daisy species. Black daisies absorb more light and warm their surroundings; white daisies reflect it and cool them. Both grow best at 22.5 °C.\n\nAs the sun brightens, black daisies thrive first and warm the planet; later white daisies take over and cool it. Over a wide range of luminosity the temperature stays near the optimum, far flatter than on a bare planet. Daisyworld shows how feedback between life and environment can regulate a system without any purpose, the core idea of the Gaia hypothesis.",
  "references": [
   "Watson, A. J., & Lovelock, J. E. (1983). Biological homeostasis of the global environment: the parable of Daisyworld. Tellus B, 35(4), 284–289",
   "Wood, A. J., Ackland, G. J., Dyke, J. G., Williams, H. T. P., & Lenton, T. M. (2008). Daisyworld: a review. Reviews of Geophysics, 46(1), RG1001",
   "Lenton, T. M. (1998). Gaia and natural selection. Nature, 394, 439–447"
  ],
  "exercises": [
   "Over which range of luminosity does the temperature stay between 15 and 30 °C, with and without daisies?",
   "Which daisy dominates when the sun is faint, and which when it is bright?",
   "What happens at the end, when even white daisies cannot keep the planet cool?"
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
    "id": "lum_rate",
    "label": "How fast the sun gets brighter",
    "cell": {
     "data": "constants",
     "row": {
      "name": "lum_rate"
     },
     "column": "value"
    },
    "min": 0.0003,
    "max": 0.003,
    "step": 0.0001,
    "unit": "",
    "note": "Start value 0.0012."
   },
   {
    "id": "death",
    "label": "Share of the daisies that dies each time",
    "cell": {
     "data": "constants",
     "row": {
      "name": "death"
     },
     "column": "value"
    },
    "min": 0.05,
    "max": 0.6,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.3."
   },
   {
    "id": "q",
    "label": "Difference in warmth between black and white",
    "cell": {
     "data": "constants",
     "row": {
      "name": "q"
     },
     "column": "value"
    },
    "min": 0,
    "max": 40,
    "step": 5,
    "unit": "°C",
    "note": "Start value 20. At 0 every daisy has the temperature of the planet."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# A planet that cools itself with flowers\n\n*This example was made with AI. It is for educational purposes only.*\n\nAn empty planet with only daisies: black ones and white ones. The sun slowly gets brighter. On a bare planet it would become warmer all the time. But here the temperature stays around 22 °C for ages, while no daisy knows what a temperature is. Who is at the controls?\n\n**What you learn here:** how something can stay in balance without anyone in charge, and that such a balance can also suddenly end."
   },
   {
    "type": "chart",
    "step": "c_t"
   },
   {
    "type": "chart",
    "step": "c_d"
   },
   {
    "type": "text",
    "text": "First come the black daisies, later the white ones. Look at the temperature in the meantime. It even falls a little, while the sun gets brighter all the time. Until it goes wrong."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nBlack absorbs light and gets warm, white reflects light and stays cool. Everyone knows that from a T-shirt in summer. That is all you need:\n\n- When it is **cold**, black daisies do better, because they are a bit warmer than the rest. So there will be more of them. They make the whole planet warmer.\n- When it is **hot**, white daisies do better. There will be more of them, and they make the planet cooler.\n\nSo the temperature is pushed back each time. Nobody plans that. Each daisy only grows where it does well, best at 22.5 °C."
   },
   {
    "type": "text",
    "text": "## Change the rules of the planet\n\nPredict first, then move the sliders.\n\n1. Let more daisies die, 0.5. How long does the planet hold out now?\n2. Set the difference in warmth to 0. Do black and white still have a different task? What does the temperature do?\n3. What happens at the end, when the white daisies cannot keep up? Does it go slowly or all at once?"
   },
   {
    "type": "sliders",
    "text": "**Time with a mild temperature (15 to 30 °C):** {{mild.with | decimals 0 | thousands}}, with your choices **{{mild.with | choices | decimals 0 | thousands}}**\n\n**On a bare planet:** {{mild.without | decimals 0 | thousands}}, with your choices **{{mild.without | choices | decimals 0 | thousands}}**\n\n**Temperature at the end:** {{sim.data.planet_temp | time = last | decimals 0 | thousands}} °C, with your choices **{{sim.data.planet_temp | time = last | choices | decimals 0 | thousands}} °C**"
   },
   {
    "type": "chart",
    "step": "c_temp"
   },
   {
    "type": "chart",
    "step": "c_b"
   },
   {
    "type": "chart",
    "step": "c_w"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe daisies keep the planet mild for much longer than the sun alone would. But the balance has a limit. If the white ones have the whole planet and it still gets warmer, there is nothing left to push back. Then they die, the ground becomes dark, it gets warmer still, and it is over in no time."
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
    "text": "## Work it out yourself\n\n1. **By hand:** half the planet is white (reflects 75%), a quarter black (25%), a quarter bare (50%). How much light is reflected? *(0.5 × 0.75 + 0.25 × 0.25 + 0.25 × 0.5 = 56%.)*\n2. **Draw it:** make the two loops with arrows: warm, more white daisies, more reflection, cooler.\n3. **Measure it:** put a black and a white sheet of paper in the sun and feel them after ten minutes."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nAnimals that eat daisies, oceans, clouds, an atmosphere: nothing of the kind. And the daisies cannot adapt to a higher temperature. With evolution the outcome is less neat."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Watson, A. J., & Lovelock, J. E. (1983). [Biological homeostasis of the global environment: the parable of Daisyworld](https://www.iai.ga.a.u-tokyo.ac.jp/mizo/iwata/edumaterial/Biological%20homeostasis%20of.pdf). *Tellus B*, 35(4), 284–289.\n\n**The theory**\n\n- Wood, A. J. and others (2008). [Daisyworld: a review](https://research-portal.uea.ac.uk/en/publications/daisyworld-a-review/). *Reviews of Geophysics*, 46(1). All variants since then.\n\n**Going further**\n\n- Lenton, T. M., & Lovelock, J. E. (2001). [Daisyworld revisited](https://courses.seas.harvard.edu/climate/eli/Courses/EPS281r/Sources/Gaia/more/Lenton-Lovelock-2001.pdf). *Tellus B*, 53(3), 288–305."
   }
  ],
  "questions": [
   {
    "question": "Do the daisies want to save the planet?",
    "answer": "No, they want nothing at all. That was the point of James Lovelock. People accused him of making the Earth into a being with a will. With this model he showed that you do not need a will for it."
   },
   {
    "question": "Does the real Earth work like this?",
    "answer": "Partly. There are processes that push back, such as rocks that bind more CO₂ when it gets warmer. That takes hundreds of thousands of years. And there are processes that push further, such as ice that melts and makes the Earth darker."
   },
   {
    "question": "What do scientists think of the Gaia idea?",
    "answer": "That life influences the climate a great deal is no longer in dispute. Whether life in general also makes the Earth suitable for itself is. Most see no reason why that should always work out well."
   }
  ],
  "tour": {
   "title": "Daisyworld: life that regulates its planet: a short tour",
   "steps": [
    {
     "title": "Daisyworld: life that regulates its planet",
     "text": "A planet is covered by black and white daisies. As its sun grows brighter, the daisies change the planet's colour and keep its temperature almost constant for a long time. Lovelock and Watson's parable of planetary self-regulation.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Watson and Lovelock (1983) imagined a planet with two daisy species. Black daisies absorb more light and warm their surroundings; white daisies reflect it and cool them. Both grow best at 22.5 °C.",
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
     "ask": "Why does Planet temperature [°C] change like this?",
     "object": {
      "type": "chart",
      "variable": "planet_temp"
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
     "text": "Try these:\n\n1. Over which range of luminosity does the temperature stay between 15 and 30 °C, with and without daisies?\n2. Which daisy dominates when the sun is faint, and which when it is bright?\n3. What happens at the end, when even white daisies cannot keep the planet cool?"
    }
   ]
  }
 }
}
