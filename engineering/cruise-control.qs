{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "cruise-control",
 "title": "Cruise control: PI feedback on a hill",
 "version": 1,
 "field": "engineering",
 "description": "A car keeps 25 m/s on cruise control and meets a hill after 20 seconds. A proportional controller loses speed for good; adding integral action brings the car back to the set speed.",
 "assistant": {
  "main_variable": "speed"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Åström, K. J., & Murray, R. M. (2021). Feedback Systems: An Introduction for Scientists and Engineers (2nd ed.). Princeton University Press, ch. 4.1 and 11 (cruise control, PID)",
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
      "speed",
      "stock",
      "set_speed",
      "acceleration",
      "",
      "",
      "Car",
      "m/s",
      "Speed of the car"
     ],
     [
      "integral",
      "stock",
      "0",
      "error_flow",
      "",
      "",
      "Controller",
      "m",
      "Accumulated speed error"
     ],
     [
      "error",
      "aux",
      "set_speed - speed",
      "",
      "",
      "",
      "Controller",
      "m/s",
      "Speed error"
     ],
     [
      "error_flow",
      "flow",
      "error",
      "",
      "",
      "",
      "Controller",
      "m/s",
      "The integral grows by the error"
     ],
     [
      "engine_force",
      "aux",
      "MIN(max_force, MAX(0, base_force + kp * error + ki * integral))",
      "",
      "",
      "",
      "Controller",
      "N",
      "Engine force asked by the controller, within the engine's limits"
     ],
     [
      "slope",
      "aux",
      "IF TIME >= 20 THEN hill ELSE 0",
      "",
      "",
      "",
      "Road",
      "",
      "Road slope (sin of the angle)"
     ],
     [
      "drag",
      "aux",
      "0.5 * 1.2 * cd_area * speed ^ 2 + rolling * mass * 9.81",
      "",
      "",
      "",
      "Car",
      "N",
      "Air drag and rolling resistance"
     ],
     [
      "acceleration",
      "flow",
      "(engine_force - drag - mass * 9.81 * slope) / mass",
      "",
      "",
      "",
      "Car",
      "m/s²",
      "Net force per kg"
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
      "set_speed",
      25,
      "Speed the driver set (m/s)"
     ],
     [
      "mass",
      1500,
      "Mass of the car (kg)"
     ],
     [
      "cd_area",
      0.7,
      "Drag coefficient times frontal area (m²)"
     ],
     [
      "rolling",
      0.01,
      "Rolling resistance coefficient"
     ],
     [
      "base_force",
      410,
      "Force that holds the set speed on flat road (N)"
     ],
     [
      "kp",
      500,
      "Proportional gain (N per m/s)"
     ],
     [
      "ki",
      50,
      "Integral gain (N per m)"
     ],
     [
      "max_force",
      4000,
      "Largest engine force (N)"
     ],
     [
      "hill",
      0.05,
      "Slope of the hill (5 %)"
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
  "p_only": {
   "of": "constants",
   "title": "Proportional only",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "ki"
     },
     "column": "value",
     "value": 0,
     "was": 50
    }
   ]
  },
  "aggressive": {
   "of": "constants",
   "title": "High integral gain",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "ki"
     },
     "column": "value",
     "value": 400,
     "was": 50
    }
   ]
  }
 },
 "scenarios": {
  "p_only": {
   "title": "Proportional only",
   "variants": [
    "p_only"
   ]
  },
  "aggressive": {
   "title": "High integral gain",
   "variants": [
    "aggressive"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "cruise-control",
  "title": "Cruise control: PI feedback on a hill",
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
     "stop": 120,
     "dt": 0.01,
     "save_every": 60
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Speed and engine force on the hill",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "speed",
      "engine_force",
      "error"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The car obeys m·dv/dt = F_engine − F_drag − m·g·sin(slope). The controller sets the force from the speed error e: F = K_p·e + K_i·∫e dt. The proportional part reacts at once; the integral part keeps adding force as long as an error remains, so the steady-state error is zero.\n\nToo much integral gain makes the car overshoot and oscillate. Åström and Murray use this very example to introduce PI control. The engine force is limited, as a real engine is (saturation).\n\nReferences: Åström, K. J., & Murray, R. M. (2021). Feedback Systems: An Introduction for Scientists and Engineers (2nd ed.). Princeton University Press, ch. 4.1 and 11 (cruise control, PID); Ogata, K. (2010). Modern Control Engineering (5th ed.), ch. 8. Prentice Hall\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The car obeys m·dv/dt = F_engine − F_drag − m·g·sin(slope). The controller sets the force from the speed error e: F = K_p·e + K_i·∫e dt. The proportional part reacts at once; the integral part keeps adding force as long as an error remains, so the steady-state error is zero.\n\nToo much integral gain makes the car overshoot and oscillate. Åström and Murray use this very example to introduce PI control. The engine force is limited, as a real engine is (saturation).",
  "references": [
   "Åström, K. J., & Murray, R. M. (2021). Feedback Systems: An Introduction for Scientists and Engineers (2nd ed.). Princeton University Press, ch. 4.1 and 11 (cruise control, PID)",
   "Ogata, K. (2010). Modern Control Engineering (5th ed.), ch. 8. Prentice Hall"
  ],
  "exercises": [
   "How much speed does the car lose for good with the proportional controller only?",
   "With integral action, how long until the speed is back within 0.1 m/s?",
   "Raise the integral gain: when does it start to overshoot?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Cruise control: PI feedback on a hill: a short tour",
   "steps": [
    {
     "title": "Cruise control: PI feedback on a hill",
     "text": "A car keeps 25 m/s on cruise control and meets a hill after 20 seconds. A proportional controller loses speed for good; adding integral action brings the car back to the set speed.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The car obeys m·dv/dt = F_engine − F_drag − m·g·sin(slope). The controller sets the force from the speed error e: F = K_p·e + K_i·∫e dt. The proportional part reacts at once; the integral part keeps adding force as long as an error remains, so the steady-state error is zero.",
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
     "ask": "Why does Speed of the car [m/s] change like this?",
     "object": {
      "type": "chart",
      "variable": "speed"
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
     "text": "Try these:\n\n1. How much speed does the car lose for good with the proportional controller only?\n2. With integral action, how long until the speed is back within 0.1 m/s?\n3. Raise the integral gain: when does it start to overshoot?"
    }
   ]
  }
 }
}
