{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "energy-balance",
 "title": "Earth's energy balance and the greenhouse effect",
 "version": 1,
 "field": "earth",
 "description": "The Earth warms until the heat it radiates to space equals the sunlight it absorbs. More CO₂ traps heat and raises that balance point. A one-box climate model with the real constants.",
 "assistant": {
  "main_variable": "celsius"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Arrhenius, S. (1896). On the influence of carbonic acid in the air upon the temperature of the ground. Philosophical Magazine, 41, 237–276",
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
      "temperature",
      "stock",
      "288.0",
      "warming",
      "",
      "",
      "Climate",
      "K",
      "Global mean surface temperature"
     ],
     [
      "co2",
      "stock",
      "280",
      "co2_rise",
      "",
      "",
      "Carbon",
      "ppm",
      "CO₂ concentration"
     ],
     [
      "co2_rise",
      "flow",
      "IF TIME >= 1850 AND co2 < co2_target THEN co2_growth ELSE 0",
      "",
      "",
      "",
      "Carbon",
      "ppm/year",
      "CO₂ rises until the target"
     ],
     [
      "absorbed",
      "aux",
      "solar * (1 - albedo) / 4",
      "",
      "",
      "",
      "Climate",
      "W/m²",
      "Sunlight absorbed per m²"
     ],
     [
      "forcing",
      "aux",
      "5.35 * LN(co2 / 280)",
      "",
      "",
      "",
      "Climate",
      "W/m²",
      "Extra forcing by CO₂ since 1850"
     ],
     [
      "emitted",
      "aux",
      "emissivity * 5.670374e-8 * temperature ^ 4",
      "",
      "",
      "",
      "Climate",
      "W/m²",
      "Heat radiated to space"
     ],
     [
      "warming",
      "flow",
      "(absorbed + forcing - emitted) / heat_capacity * 31557600",
      "",
      "",
      "",
      "Climate",
      "K/year",
      "Net heating divided by the heat capacity"
     ],
     [
      "celsius",
      "aux",
      "temperature - 273.15",
      "",
      "",
      "",
      "Climate",
      "°C",
      "Temperature in °C"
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
      "solar",
      1361,
      "Solar constant (W/m²)"
     ],
     [
      "albedo",
      0.3,
      "Share of sunlight reflected"
     ],
     [
      "emissivity",
      0.6105,
      "Effective emissivity (greenhouse effect)"
     ],
     [
      "heat_capacity",
      400000000,
      "Heat capacity of the ocean mixed layer per m² (J/(m²·K)), about 100 m of water"
     ],
     [
      "co2_growth",
      2,
      "CO₂ rise per year (ppm)"
     ],
     [
      "co2_target",
      560,
      "CO₂ level at which the rise stops (ppm)"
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
  "stop_at_420": {
   "of": "constants",
   "title": "CO₂ stops at today's 420 ppm",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "co2_target"
     },
     "column": "value",
     "value": 420,
     "was": 560
    }
   ]
  },
  "no_greenhouse": {
   "of": "constants",
   "title": "No greenhouse effect",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "emissivity"
     },
     "column": "value",
     "value": 1,
     "was": 0.6105
    }
   ]
  }
 },
 "scenarios": {
  "stop_at_420": {
   "title": "CO₂ stops at today's 420 ppm",
   "variants": [
    "stop_at_420"
   ]
  },
  "no_greenhouse": {
   "title": "No greenhouse effect",
   "variants": [
    "no_greenhouse"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "energy-balance",
  "title": "Earth's energy balance and the greenhouse effect",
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
     "start": 1800,
     "stop": 2200,
     "dt": 0.05,
     "save_every": 40
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Temperature and CO₂",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "celsius",
      "co2",
      "forcing"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The planet absorbs S·(1 − α)/4 of sunlight per square metre (S = 1361 W/m², albedo α ≈ 0.3) and radiates ε·σ·T⁴ (Stefan–Boltzmann). Without a greenhouse effect (ε = 1) the balance is −18 °C; an effective emissivity of about 0.61 gives today's 15 °C.\n\nExtra CO₂ adds a radiative forcing of 5.35·ln(C/C₀) W/m² (Myhre et al. 1998), 3.7 W/m² for a doubling. The heat capacity of the ocean mixed layer makes the warming lag the forcing by a few years; the deep ocean, left out here, adds decades. This zero-dimensional model leaves out feedbacks such as water vapour and ice, so its warming for a doubling (about 1.1 °C) is the no-feedback response; the IPCC's best estimate with feedbacks is about 3 °C.\n\nReferences: Arrhenius, S. (1896). On the influence of carbonic acid in the air upon the temperature of the ground. Philosophical Magazine, 41, 237–276; Myhre, G., Highwood, E. J., Shine, K. P., & Stordal, F. (1998). New estimates of radiative forcing due to well mixed greenhouse gases. Geophysical Research Letters, 25(14), 2715–2718; Hartmann, D. L. (2016). Global Physical Climatology (2nd ed.), ch. 2. Elsevier; IPCC (2021). Climate Change 2021: The Physical Science Basis, ch. 7. Cambridge University Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The planet absorbs S·(1 − α)/4 of sunlight per square metre (S = 1361 W/m², albedo α ≈ 0.3) and radiates ε·σ·T⁴ (Stefan–Boltzmann). Without a greenhouse effect (ε = 1) the balance is −18 °C; an effective emissivity of about 0.61 gives today's 15 °C.\n\nExtra CO₂ adds a radiative forcing of 5.35·ln(C/C₀) W/m² (Myhre et al. 1998), 3.7 W/m² for a doubling. The heat capacity of the ocean mixed layer makes the warming lag the forcing by a few years; the deep ocean, left out here, adds decades. This zero-dimensional model leaves out feedbacks such as water vapour and ice, so its warming for a doubling (about 1.1 °C) is the no-feedback response; the IPCC's best estimate with feedbacks is about 3 °C.",
  "references": [
   "Arrhenius, S. (1896). On the influence of carbonic acid in the air upon the temperature of the ground. Philosophical Magazine, 41, 237–276",
   "Myhre, G., Highwood, E. J., Shine, K. P., & Stordal, F. (1998). New estimates of radiative forcing due to well mixed greenhouse gases. Geophysical Research Letters, 25(14), 2715–2718",
   "Hartmann, D. L. (2016). Global Physical Climatology (2nd ed.), ch. 2. Elsevier",
   "IPCC (2021). Climate Change 2021: The Physical Science Basis, ch. 7. Cambridge University Press"
  ],
  "exercises": [
   "How much warmer is the Earth when CO₂ has doubled to 560 ppm? Why is that less than the IPCC's 3 °C?",
   "How many years after CO₂ stops rising does the temperature stop rising?",
   "Without a greenhouse effect, where does the temperature settle? Compare with −18 °C."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Earth's energy balance and the greenhouse effect: a short tour",
   "steps": [
    {
     "title": "Earth's energy balance and the greenhouse effect",
     "text": "The Earth warms until the heat it radiates to space equals the sunlight it absorbs. More CO₂ traps heat and raises that balance point. A one-box climate model with the real constants.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The planet absorbs S·(1 − α)/4 of sunlight per square metre (S = 1361 W/m², albedo α ≈ 0.3) and radiates ε·σ·T⁴ (Stefan–Boltzmann). Without a greenhouse effect (ε = 1) the balance is −18 °C; an effective emissivity of about 0.61 gives today's 15 °C.",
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
     "ask": "Why does Temperature in °C [°C] change like this?",
     "object": {
      "type": "chart",
      "variable": "celsius"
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
     "text": "Try these:\n\n1. How much warmer is the Earth when CO₂ has doubled to 560 ppm? Why is that less than the IPCC's 3 °C?\n2. How many years after CO₂ stops rising does the temperature stop rising?\n3. Without a greenhouse effect, where does the temperature settle? Compare with −18 °C."
    }
   ]
  }
 }
}
