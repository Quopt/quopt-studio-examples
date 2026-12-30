{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "carbon-cycle",
 "title": "The carbon cycle: where do our emissions go?",
 "version": 1,
 "field": "earth",
 "description": "Fossil carbon is emitted into the atmosphere and spreads into the ocean and the land biosphere. A three-box model shows why less than half of the emissions stay in the air and why CO₂ stays high long after emissions stop.",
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
