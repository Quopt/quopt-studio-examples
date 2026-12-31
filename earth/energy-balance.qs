{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "energy-balance",
 "title": "Earth's energy balance and the greenhouse effect",
 "version": 1,
 "field": "earth",
 "description": "The Earth warms until the heat it radiates to space equals the sunlight it absorbs. More CO₂ traps heat and raises that balance point. A one-box climate model with the real constants. This example was made with AI. It is for educational purposes only.",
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
     "start": 1800,
     "stop": 2200,
     "dt": 0.05,
     "save_every": 40
    }
   },
   {
    "id": "c_flux",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "In and out",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "absorbed",
      "emitted"
     ],
     "type": "lines",
     "names": [
      {
       "column": "absorbed",
       "name": "From the sun"
      },
      {
       "column": "emitted",
       "name": "Out to space"
      }
     ],
     "colours": [
      {
       "name": "absorbed",
       "colour": "orange"
      },
      {
       "name": "emitted",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Watts per square metre, in and out"
    }
   },
   {
    "id": "c_co2",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "CO₂, ppm",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "co2"
     ],
     "type": "area",
     "names": [
      {
       "column": "co2",
       "name": "CO₂, ppm"
      }
     ],
     "colours": [
      {
       "name": "co2",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "CO₂ in the air, ppm, per year"
    }
   },
   {
    "id": "c_t",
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
      "celsius"
     ],
     "type": "line",
     "names": [
      {
       "column": "celsius",
       "name": "Temperature, °C"
      }
     ],
     "colours": [
      {
       "name": "celsius",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Average temperature of the Earth, °C, per year"
    }
   },
   {
    "id": "start",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The start",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": "<=",
       "value": 1849
      }
     ]
    }
   },
   {
    "id": "before",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Just before the CO₂ rises",
    "inputs": {
     "data": "start.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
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
    "id": "two",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Before and after",
    "inputs": {
     "left": "at_end.data",
     "right": "before.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_before"
    }
   },
   {
    "id": "warmer",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Warming by the CO₂",
    "inputs": {
     "data": "two.data"
    },
    "params": {
     "name": "rise",
     "expr": "celsius - celsius_before"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "co2_target",
    "label": "CO₂ at which the rise stops",
    "cell": {
     "data": "constants",
     "row": {
      "name": "co2_target"
     },
     "column": "value"
    },
    "min": 280,
    "max": 1120,
    "step": 20,
    "unit": "ppm",
    "note": "280 is before industry. It is now about 425.",
    "min_text": "no rise",
    "max_text": "four times as much"
   },
   {
    "id": "albedo",
    "label": "Sunlight that is reflected",
    "cell": {
     "data": "constants",
     "row": {
      "name": "albedo"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 0.6,
    "step": 0.01,
    "unit": "",
    "note": "Fresh snow 0.8, sea 0.06. The Earth as a whole 0.30."
   },
   {
    "id": "emissivity",
    "label": "Heat that the air lets through",
    "cell": {
     "data": "constants",
     "row": {
      "name": "emissivity"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 1,
    "step": 0.0005,
    "unit": "",
    "note": "1 is an Earth without a greenhouse effect."
   },
   {
    "id": "solar",
    "label": "Strength of the sun",
    "cell": {
     "data": "constants",
     "row": {
      "name": "solar"
     },
     "column": "value"
    },
    "min": 1300,
    "max": 1420,
    "step": 1,
    "unit": "W/m²",
    "note": "In eleven years it varies by about 1."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Calculate the temperature of the Earth\n\n*This example was made with AI. It is for educational purposes only.*\n\nThe Earth floats in empty space. It gets warmth from only one place, the sun, and can lose it in only one way: by radiating it out. With that alone you can work out how warm it is here. You arrive at {{start.data.celsius | time = 1800 | decimals 1 | thousands}} °C, and that is about right. And what if there is twice as much CO₂?\n\n**What you learn here:** why the Earth has the temperature it has, what the greenhouse effect does, and how much CO₂ matters on its own."
   },
   {
    "type": "chart",
    "step": "c_co2"
   },
   {
    "type": "chart",
    "step": "c_t"
   },
   {
    "type": "text",
    "text": "The temperature follows the CO₂ with a small delay. The sea has to warm up first."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThree numbers are enough:\n\n- **In.** The sun gives {{k_row.solar | decimals 0 | thousands}} watts per square metre. A share of {{k_row.albedo | percent | decimals 0 | thousands}} is reflected by clouds, ice and sand. And because the Earth is a sphere that turns, you divide by four. That leaves {{sim.data.absorbed | time = last | decimals 0 | thousands}} watts per square metre.\n- **Out.** Everything that is warm radiates. The warmer, the more, and it goes fast: with the fourth power of the temperature.\n- **The blanket.** The air lets only {{k_row.emissivity | percent | decimals 0 | thousands}} of that heat through. That is the **greenhouse effect**.\n\nThe Earth warms up or cools down until in and out are equal. More CO₂ makes the blanket a bit thicker. A little less goes out, and the Earth gets warmer until the balance is right again."
   },
   {
    "type": "text",
    "text": "## Turn the knobs of the planet\n\nPredict first, then move the sliders.\n\n1. Set the blanket to 1. How cold would it be here without a greenhouse effect?\n2. Double the CO₂ from 280 to 560. Then double it again, to 1,120. Does the second step add as much as the first?\n3. Suppose the clouds decrease and the reflection drops from 0.30 to 0.29. Compare that with a doubling of CO₂."
   },
   {
    "type": "sliders",
    "text": "**Temperature before 1850:** {{before.celsius | decimals 1 | thousands}} °C, with your choices **{{before.celsius | choices | decimals 1 | thousands}} °C**\n\n**Temperature in the end:** {{sim.data.celsius | time = last | decimals 1 | thousands}} °C, with your choices **{{sim.data.celsius | time = last | choices | decimals 1 | thousands}} °C**\n\n**Warming by the CO₂ alone:** {{warmer.rise | decimals 2 | thousands}} °C, with your choices **{{warmer.rise | choices | decimals 2 | thousands}} °C**"
   },
   {
    "type": "chart",
    "step": "c_t"
   },
   {
    "type": "chart",
    "step": "c_co2"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWithout a greenhouse effect the Earth would be a ball of ice of about −18 °C. So the greenhouse effect is good news. The trouble is in the extra. Every **doubling** adds the same amount, about 1.1 °C here. It is not the extra ppm that count, but how many times more there is."
   },
   {
    "type": "chart",
    "step": "c_flux"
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
    "text": "## Work it out yourself\n\n1. **By hand:** the sunlight that stays: 1,361 × 0.7 ÷ 4. *(238 W/m².)*\n2. **By hand:** T = (238 ÷ 0.0000000567) to the power ¼. Press the root key twice. *(254.5 kelvin, −18.6 °C.)*\n3. **By hand:** the extra heat of a doubling: 5.35 × ln 2. *(3.7 W/m².)*\n4. **Look it up:** Venus reflects 76% of the sunlight. Why is it still 460 °C there?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nOne temperature for the whole Earth, no seasons, no wind, no deep sea. The reactions of water vapour, clouds and ice are missing. In the model the CO₂ rises 2 ppm a year from 1850, and that is faster than it went in reality."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Arrhenius, S. (1896). On the influence of carbonic acid in the air upon the temperature of the ground. *Philosophical Magazine*, 41, 237–276.\n- Myhre, G., Highwood, E. J., Shine, K. P., & Stordal, F. (1998). New estimates of radiative forcing due to well mixed greenhouse gases. *Geophysical Research Letters*, 25(14), 2715–2718. The number 5.35.\n\n**The theory**\n\n- NASA Earth Observatory, [Climate and Earth's energy budget](https://earthobservatory.nasa.gov/Features/EnergyBalance). With clear drawings.\n- Penn State, [One-layer energy balance model](https://courses.ems.psu.edu/meteo469/node/198).\n\n**Going further**\n\n- American Institute of Physics, [Basic radiation calculations](https://history.aip.org/climate/Radmath.htm). How scientists found this out in a hundred years.\n- IPCC (2021). *Climate Change 2021: The Physical Science Basis*, chapter 7. Cambridge University Press."
   }
  ],
  "questions": [
   {
    "question": "I always hear three degrees for a doubling. Why is it one here?",
    "answer": "Because this model leaves out the consequences. Warmer air holds more water vapour, and that is a greenhouse gas too. Ice melts and the Earth gets darker. Together these amplify the warming to about 3 °C. Arrhenius already worked that out by hand in 1896."
   },
   {
    "question": "Does the sun cause it?",
    "answer": "The brightness of the sun has been measured from space since 1978. It goes up and down by 0.1% and shows no rise. Try it: one watt more hardly makes a difference."
   },
   {
    "question": "If there is already so much CO₂, does more still matter?",
    "answer": "Yes, but less and less. That is why you count in doublings. High in the air, where it is thin, extra CO₂ still makes a difference."
   }
  ],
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
