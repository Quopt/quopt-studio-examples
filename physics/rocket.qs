{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "rocket",
 "title": "Rocket: the rocket equation",
 "version": 1,
 "field": "physics",
 "description": "A rocket burns fuel and gets lighter, so the same thrust accelerates it ever faster. The model shows Tsiolkovsky's rocket equation and why rockets have stages.",
 "assistant": {
  "main_variable": "velocity"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Tsiolkovsky, K. E. (1903). Exploration of outer space by means of reaction devices. Nauchnoye Obozreniye, 5",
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
      "fuel",
      "stock",
      "start_fuel",
      "",
      "burn",
      "",
      "Mass",
      "kg",
      "Fuel left"
     ],
     [
      "velocity",
      "stock",
      "0",
      "acceleration",
      "",
      "",
      "Motion",
      "m/s",
      "Upward speed"
     ],
     [
      "altitude",
      "stock",
      "0",
      "climb",
      "",
      "",
      "Motion",
      "m",
      "Height above the launch pad"
     ],
     [
      "burn",
      "flow",
      "IF fuel > 0 THEN burn_rate ELSE 0",
      "",
      "",
      "",
      "Mass",
      "kg/s",
      "Fuel burned per second, until the tank is empty"
     ],
     [
      "mass",
      "aux",
      "dry_mass + fuel",
      "",
      "",
      "",
      "Mass",
      "kg",
      "Rocket and the fuel still on board"
     ],
     [
      "thrust",
      "aux",
      "exhaust_speed * burn",
      "",
      "",
      "",
      "Motion",
      "N",
      "Thrust: exhaust speed times fuel burned per second"
     ],
     [
      "acceleration",
      "flow",
      "IF altitude >= 0 THEN thrust / mass - g ELSE 0",
      "",
      "",
      "",
      "Motion",
      "m/s²",
      "Thrust per kg minus gravity"
     ],
     [
      "climb",
      "flow",
      "velocity",
      "",
      "",
      "",
      "Motion",
      "m/s",
      "Altitude changes by the velocity"
     ],
     [
      "ideal_delta_v",
      "aux",
      "exhaust_speed * LN((dry_mass + start_fuel) / dry_mass)",
      "",
      "",
      "",
      "Motion",
      "m/s",
      "Tsiolkovsky: speed gained without gravity"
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
      "g",
      9.81,
      "Acceleration of gravity (m/s²)"
     ],
     [
      "dry_mass",
      1000,
      "Rocket without fuel (kg)"
     ],
     [
      "start_fuel",
      9000,
      "Fuel at launch (kg)"
     ],
     [
      "burn_rate",
      90,
      "Fuel burned per second (kg/s)"
     ],
     [
      "exhaust_speed",
      2500,
      "Speed of the exhaust gas (m/s)"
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
  "double_fuel": {
   "of": "constants",
   "title": "Twice the fuel",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_fuel"
     },
     "column": "value",
     "value": 18000,
     "was": 9000
    },
    {
     "match": {
      "name": "burn_rate"
     },
     "column": "value",
     "value": 180,
     "was": 90
    }
   ]
  },
  "slow_burn": {
   "of": "constants",
   "title": "Half the burn rate",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "burn_rate"
     },
     "column": "value",
     "value": 45,
     "was": 90
    }
   ]
  }
 },
 "scenarios": {
  "double_fuel": {
   "title": "Twice the fuel",
   "variants": [
    "double_fuel"
   ]
  },
  "slow_burn": {
   "title": "Half the burn rate",
   "variants": [
    "slow_burn"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "rocket",
  "title": "Rocket: the rocket equation",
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
     "stop": 200,
     "dt": 0.05,
     "save_every": 20
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Speed, height and mass of the rocket",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "velocity",
      "altitude",
      "mass",
      "ideal_delta_v"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Thrust is the exhaust speed times the mass of fuel burned per second: F = u·ṁ. With gravity: dv/dt = u·ṁ/m − g, while the mass m falls by ṁ every second.\n\nWithout gravity this integrates to Tsiolkovsky's equation Δv = u·ln(m₀/m₁): the speed gained depends on the logarithm of the mass ratio. Doubling the fuel does not double the speed, which is why rockets drop empty tanks (stages). Gravity costs g·t of speed during the burn, so a fast burn wastes less.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.\n\nReferences: Tsiolkovsky, K. E. (1903). Exploration of outer space by means of reaction devices. Nauchnoye Obozreniye, 5; Sutton, G. P., & Biblarz, O. (2016). Rocket Propulsion Elements (9th ed.), ch. 4. Wiley; Taylor, J. R. (2005). Classical Mechanics, ch. 3.2 (rockets). University Science Books\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Thrust is the exhaust speed times the mass of fuel burned per second: F = u·ṁ. With gravity: dv/dt = u·ṁ/m − g, while the mass m falls by ṁ every second.\n\nWithout gravity this integrates to Tsiolkovsky's equation Δv = u·ln(m₀/m₁): the speed gained depends on the logarithm of the mass ratio. Doubling the fuel does not double the speed, which is why rockets drop empty tanks (stages). Gravity costs g·t of speed during the burn, so a fast burn wastes less.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.",
  "references": [
   "Tsiolkovsky, K. E. (1903). Exploration of outer space by means of reaction devices. Nauchnoye Obozreniye, 5",
   "Sutton, G. P., & Biblarz, O. (2016). Rocket Propulsion Elements (9th ed.), ch. 4. Wiley",
   "Taylor, J. R. (2005). Classical Mechanics, ch. 3.2 (rockets). University Science Books"
  ],
  "exercises": [
   "Compare the speed at burn-out with the ideal Δv. How much did gravity cost?",
   "With twice the fuel, is the final speed twice as high? Explain with the logarithm.",
   "Why does the slow burn reach a lower speed with the same fuel?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Rocket: the rocket equation: a short tour",
   "steps": [
    {
     "title": "Rocket: the rocket equation",
     "text": "A rocket burns fuel and gets lighter, so the same thrust accelerates it ever faster. The model shows Tsiolkovsky's rocket equation and why rockets have stages.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Thrust is the exhaust speed times the mass of fuel burned per second: F = u·ṁ. With gravity: dv/dt = u·ṁ/m − g, while the mass m falls by ṁ every second.",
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
     "ask": "Why does Upward speed [m/s] change like this?",
     "object": {
      "type": "chart",
      "variable": "velocity"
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
     "text": "Try these:\n\n1. Compare the speed at burn-out with the ideal Δv. How much did gravity cost?\n2. With twice the fuel, is the final speed twice as high? Explain with the logarithm.\n3. Why does the slow burn reach a lower speed with the same fuel?"
    }
   ]
  }
 }
}
