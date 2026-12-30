{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "daisyworld",
 "title": "Daisyworld: life that regulates its planet",
 "version": 1,
 "field": "earth",
 "description": "A planet is covered by black and white daisies. As its sun grows brighter, the daisies change the planet's colour and keep its temperature almost constant for a long time. Lovelock and Watson's parable of planetary self-regulation.",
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
