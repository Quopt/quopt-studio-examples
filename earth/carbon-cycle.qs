{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "carbon-cycle",
 "title": "The carbon cycle: where do our emissions go?",
 "version": 1,
 "field": "earth",
 "description": "Fossil carbon is emitted into the atmosphere and spreads into the ocean and the land biosphere. A three-box model shows why less than half of the emissions stay in the air and why CO₂ stays high long after emissions stop. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "co2_ppm"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Friedlingstein, P., et al. (2022). Global Carbon Budget 2022. Earth System Science Data, 14, 4811–4900",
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
      "atmosphere",
      "stock",
      "590",
      "emissions",
      "ocean_uptake,land_uptake",
      "",
      "Reservoirs",
      "GtC",
      "Carbon in the atmosphere"
     ],
     [
      "ocean",
      "stock",
      "0",
      "ocean_uptake",
      "",
      "",
      "Reservoirs",
      "GtC",
      "Extra carbon taken up by the ocean"
     ],
     [
      "land",
      "stock",
      "0",
      "land_uptake",
      "",
      "",
      "Reservoirs",
      "GtC",
      "Extra carbon taken up by the land biosphere"
     ],
     [
      "emitted",
      "stock",
      "0",
      "emissions",
      "",
      "",
      "Emissions",
      "GtC",
      "Carbon emitted since 1850"
     ],
     [
      "emissions",
      "flow",
      "emission_curve(TIME)",
      "",
      "",
      "",
      "Emissions",
      "GtC/year",
      "Fossil and land-use emissions"
     ],
     [
      "excess",
      "aux",
      "atmosphere - 590 - ocean / ocean_buffer",
      "",
      "",
      "",
      "Reservoirs",
      "GtC",
      "Excess in the air over what the ocean has absorbed"
     ],
     [
      "ocean_uptake",
      "flow",
      "ocean_rate * excess",
      "",
      "",
      "",
      "Reservoirs",
      "GtC/year",
      "Ocean uptake, driven by the excess in the air"
     ],
     [
      "land_uptake",
      "flow",
      "land_rate * (atmosphere - 590)",
      "",
      "",
      "",
      "Reservoirs",
      "GtC/year",
      "Extra plant growth with more CO₂"
     ],
     [
      "co2_ppm",
      "aux",
      "atmosphere / 2.12",
      "",
      "",
      "",
      "Reservoirs",
      "ppm",
      "CO₂ concentration"
     ],
     [
      "airborne_fraction",
      "aux",
      "(atmosphere - 590) / MAX(emitted, 1)",
      "",
      "",
      "",
      "Reservoirs",
      "",
      "Share of all emissions still in the air"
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
      "ocean_rate",
      0.012,
      "Ocean uptake per GtC of excess per year"
     ],
     [
      "ocean_buffer",
      5,
      "How much ocean carbon offsets one GtC in the air (buffer factor)"
     ],
     [
      "land_rate",
      0.008,
      "Land uptake per GtC of extra atmospheric carbon per year"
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
    "rows": [
     [
      "emission_curve",
      1850,
      0.5
     ],
     [
      "emission_curve",
      1900,
      1.5
     ],
     [
      "emission_curve",
      1950,
      3
     ],
     [
      "emission_curve",
      1970,
      5.5
     ],
     [
      "emission_curve",
      1990,
      8
     ],
     [
      "emission_curve",
      2010,
      10
     ],
     [
      "emission_curve",
      2020,
      11
     ],
     [
      "emission_curve",
      2030,
      11
     ],
     [
      "emission_curve",
      2050,
      6
     ],
     [
      "emission_curve",
      2070,
      0
     ],
     [
      "emission_curve",
      2300,
      0
     ]
    ]
   }
  }
 },
 "variants": {
  "weak_sinks": {
   "of": "constants",
   "title": "Weaker sinks",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "ocean_rate"
     },
     "column": "value",
     "value": 0.006,
     "was": 0.012
    },
    {
     "match": {
      "name": "land_rate"
     },
     "column": "value",
     "value": 0.004,
     "was": 0.008
    }
   ]
  }
 },
 "scenarios": {
  "weak_sinks": {
   "title": "Weaker sinks",
   "variants": [
    "weak_sinks"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "carbon-cycle",
  "title": "The carbon cycle: where do our emissions go?",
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
     "start": 1850,
     "stop": 2300,
     "dt": 0.25,
     "save_every": 9
    }
   },
   {
    "id": "c_boxes",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Extra carbon in the sea and on land",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "ocean",
      "land"
     ],
     "type": "lines",
     "names": [
      {
       "column": "ocean",
       "name": "In the sea"
      },
      {
       "column": "land",
       "name": "On land"
      }
     ],
     "colours": [
      {
       "name": "ocean",
       "colour": "blue"
      },
      {
       "name": "land",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Extra carbon since 1850, billion tonnes"
    }
   },
   {
    "id": "c_ppm",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "CO₂ in the air, ppm",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "co2_ppm"
     ],
     "type": "line",
     "names": [
      {
       "column": "co2_ppm",
       "name": "CO₂ in the air, ppm"
      }
     ],
     "colours": [
      {
       "name": "co2_ppm",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "CO₂ in the air, parts per million, per year"
    }
   },
   {
    "id": "c_e",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Emissions, GtC a year",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "emissions"
     ],
     "type": "area",
     "names": [
      {
       "column": "emissions",
       "name": "Emissions, GtC a year"
      }
     ],
     "colours": [
      {
       "name": "emissions",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Emissions, billion tonnes of carbon a year"
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The highest level",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "co2_ppm",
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
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "CO₂ and emissions",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "co2_ppm",
      "emissions",
      "airborne_fraction"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Carbon moves between reservoirs. The ocean takes up CO₂ in proportion to the excess in the air above its own equilibrium, and the land biosphere grows faster with more CO₂ (CO₂ fertilisation). Together they absorb a bit more than half of the emissions; the rest, the airborne fraction, about 44 %, stays in the atmosphere (Friedlingstein et al. 2022).\n\nWhen emissions stop the excess falls quickly at first and then slowly: part of it lingers for centuries to millennia because the deep ocean mixes slowly. The box model here is a teaching simplification with uptake rates tuned to the airborne fraction; 2.12 GtC equals 1 ppm CO₂.\n\nReferences: Friedlingstein, P., et al. (2022). Global Carbon Budget 2022. Earth System Science Data, 14, 4811–4900; Archer, D. (2010). The Global Carbon Cycle. Princeton University Press; Joos, F., et al. (2013). Carbon dioxide and climate impulse response functions. Atmospheric Chemistry and Physics, 13, 2793–2825\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Carbon moves between reservoirs. The ocean takes up CO₂ in proportion to the excess in the air above its own equilibrium, and the land biosphere grows faster with more CO₂ (CO₂ fertilisation). Together they absorb a bit more than half of the emissions; the rest, the airborne fraction, about 44 %, stays in the atmosphere (Friedlingstein et al. 2022).\n\nWhen emissions stop the excess falls quickly at first and then slowly: part of it lingers for centuries to millennia because the deep ocean mixes slowly. The box model here is a teaching simplification with uptake rates tuned to the airborne fraction; 2.12 GtC equals 1 ppm CO₂.",
  "references": [
   "Friedlingstein, P., et al. (2022). Global Carbon Budget 2022. Earth System Science Data, 14, 4811–4900",
   "Archer, D. (2010). The Global Carbon Cycle. Princeton University Press",
   "Joos, F., et al. (2013). Carbon dioxide and climate impulse response functions. Atmospheric Chemistry and Physics, 13, 2793–2825"
  ],
  "exercises": [
   "What is the airborne fraction in 2020? Compare with the observed 44 %. Which uptake rate would you tune?",
   "Emissions are zero from 2070. How far has CO₂ fallen by 2300?",
   "With weaker sinks, how much higher does CO₂ peak?"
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
    "id": "e2030",
    "label": "Emissions in 2030",
    "cell": {
     "data": "tables",
     "row": {
      "table": "emission_curve",
      "x": 2030
     },
     "column": "y"
    },
    "min": 0,
    "max": 20,
    "step": 0.5,
    "unit": "GtC a year",
    "note": "Now about 11."
   },
   {
    "id": "e2050",
    "label": "Emissions in 2050",
    "cell": {
     "data": "tables",
     "row": {
      "table": "emission_curve",
      "x": 2050
     },
     "column": "y"
    },
    "min": 0,
    "max": 25,
    "step": 0.5,
    "unit": "GtC a year",
    "note": "Start value 6."
   },
   {
    "id": "e2070",
    "label": "Emissions in 2070",
    "cell": {
     "data": "tables",
     "row": {
      "table": "emission_curve",
      "x": 2070
     },
     "column": "y"
    },
    "min": 0,
    "max": 25,
    "step": 0.5,
    "unit": "GtC a year",
    "note": "Start value 0. After that they go down to zero in a straight line, until 2300."
   },
   {
    "id": "land_rate",
    "label": "How well the plants take part",
    "cell": {
     "data": "constants",
     "row": {
      "name": "land_rate"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.02,
    "step": 0.001,
    "unit": "",
    "note": "Start value 0.008. Less when forests burn or dry out."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Where does our CO₂ go?\n\n*This example was made with AI. It is for educational purposes only.*\n\nHumanity emits about eleven billion tonnes of carbon a year. About half of it stays in the air. The other half disappears into the sea and into plants. And when we stop, does the air become as it was? In this model we stop in 2070. In 2300 there is still {{sim.data.co2_ppm | time = last | decimals 0 | thousands}} ppm of CO₂ in the air, against 278 in 1850.\n\n**What you learn here:** how carbon moves between air, sea and land, and why stopping is something other than going back."
   },
   {
    "type": "chart",
    "step": "c_e"
   },
   {
    "type": "chart",
    "step": "c_ppm"
   },
   {
    "type": "text",
    "text": "Compare the two charts. The emissions fall from 2030 on, but the level in the air goes on rising until {{top.time | decimals 0}}. Only when less goes in than comes out does it go down."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThink of three boxes: air, sea and land. We pour carbon into the first one.\n\n- **The sea** takes up more as there is more in the air. But it fills up too, and then takes up less.\n- **Plants** grow faster with more CO₂ and store some of it.\n\nThe air is like a bathtub. The level does not depend on how far the tap is open, but on whether more comes in than runs out. Closing the tap halfway still lets the level rise.\n\nOne tonne of carbon (C) gives 3.7 tonnes of CO₂. So eleven billion tonnes of carbon is about 40 billion tonnes of CO₂."
   },
   {
    "type": "text",
    "text": "## You decide about the emissions\n\nPredict first, then move the sliders.\n\n1. Halve the emissions in 2030, to 5.5. Does the CO₂ in the air go down at once?\n2. Keep the emissions the same: 11 in 2030, 2050 and 2070. What does the level do?\n3. Let the plants stop taking part: 0. How much more CO₂ is there in the air?"
   },
   {
    "type": "sliders",
    "text": "**Highest level:** {{top.co2_ppm | decimals 0 | thousands}} ppm, with your choices **{{top.co2_ppm | choices | decimals 0 | thousands}} ppm**\n\n**In the year:** {{top.time | decimals 0}}, with your choices **{{top.time | choices | decimals 0}}**\n\n**In 2300:** {{sim.data.co2_ppm | time = last | decimals 0 | thousands}} ppm, with your choices **{{sim.data.co2_ppm | time = last | choices | decimals 0 | thousands}} ppm**\n\n**Of all we emitted, still in the air in 2300:** {{sim.data.airborne_fraction | time = last | percent | decimals 0 | thousands}}, with your choices **{{sim.data.airborne_fraction | time = last | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_e"
   },
   {
    "type": "chart",
    "step": "c_ppm"
   },
   {
    "type": "chart",
    "step": "c_boxes"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nConstant emissions do not give a constant level. The level goes on rising. Only near zero does it come to a halt, and then it goes down slowly, over centuries. Part of what we emit today will still be there for our great-great-grandchildren."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 590 GtC in the air is how many ppm? Divide by 2.12. *(278 ppm.)*\n2. **By hand:** 11 GtC a year, of which half stays in the air. How many ppm does that add a year? *(5.5 ÷ 2.12 = 2.6.)*\n3. **Look it up:** what was the level at Mauna Loa last year? The example with the Keeling curve has the measurements."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nIn 2021 this model has {{sim.data.co2_ppm | time = 2021 | decimals 0 | thousands}} ppm in the air, and measured was about 416. Three boxes are too few for that: the real sea has layers and currents, and forests come and go. The plants here also go on storing carbon for ever. Larger models therefore leave more CO₂ in the air in 2300, about a fifth to a third of all we emitted. The model shows how it works, not what the level will be."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Friedlingstein, P. and many others (2022). [Global Carbon Budget 2022](https://essd.copernicus.org/articles/14/4811/2022/). *Earth System Science Data*, 14, 4811–4900. Every year a new edition.\n\n**The theory**\n\n- Archer, D. (2010). *The Global Carbon Cycle*. Princeton University Press. Short and clear.\n\n**Going further**\n\n- Joos, F. and others (2013). Carbon dioxide and climate impulse response functions. *Atmospheric Chemistry and Physics*, 13, 2793–2825. How long CO₂ stays in the air.\n- Sterman, J. D., & Sweeney, L. B. (2007). Understanding public complacency about climate change. *Climatic Change*, 80, 213–238. Even students of MIT get the bathtub wrong."
   }
  ],
  "questions": [
   {
    "question": "Can we plant trees to solve it?",
    "answer": "It helps, but a forest grows full. After some fifty to a hundred years it stores hardly any more, and it can burn down. The amount in coal, oil and gas is many times larger than what all forests together can hold."
   },
   {
    "question": "Is it bad for the sea?",
    "answer": "Yes. CO₂ makes sea water more acidic. Coral and shellfish have more trouble making their skeletons then."
   },
   {
    "question": "How do we know that the extra CO₂ comes from us?",
    "answer": "By adding up: we burn about twice as much as is needed to explain the rise. And carbon from coal and oil has a fingerprint of its own, because all its carbon-14 has long decayed."
   }
  ],
  "tour": {
   "title": "The carbon cycle: where do our emissions go?: a short tour",
   "steps": [
    {
     "title": "The carbon cycle: where do our emissions go?",
     "text": "Fossil carbon is emitted into the atmosphere and spreads into the ocean and the land biosphere. A three-box model shows why less than half of the emissions stay in the air and why CO₂ stays high long after emissions stop.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Carbon moves between reservoirs. The ocean takes up CO₂ in proportion to the excess in the air above its own equilibrium, and the land biosphere grows faster with more CO₂ (CO₂ fertilisation). Together they absorb a bit more than half of the emissions; the rest, the airborne fraction, about 44 %, stays in the atmosphere (Friedlingstein et al. 2022).",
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
     "ask": "Why does CO₂ concentration [ppm] change like this?",
     "object": {
      "type": "chart",
      "variable": "co2_ppm"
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
     "text": "Try these:\n\n1. What is the airborne fraction in 2020? Compare with the observed 44 %. Which uptake rate would you tune?\n2. Emissions are zero from 2070. How far has CO₂ fallen by 2300?\n3. With weaker sinks, how much higher does CO₂ peak?"
    }
   ]
  }
 }
}
