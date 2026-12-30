{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "falling-skydiver",
 "title": "Skydiver: falling with air resistance",
 "version": 1,
 "field": "physics",
 "description": "A skydiver jumps from a plane. Gravity pulls, air resistance grows with the square of the speed, and the speed levels off at the terminal velocity. Opening the parachute changes the drag and the terminal velocity.",
 "assistant": {
  "main_variable": "speed"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Newton, I. (1687). Philosophiae Naturalis Principia Mathematica, book II (resistance of fluids)",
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
      "0",
      "acceleration",
      "",
      "",
      "Motion",
      "m/s",
      "Falling speed"
     ],
     [
      "distance",
      "stock",
      "0",
      "fall",
      "",
      "",
      "Motion",
      "m",
      "Distance fallen"
     ],
     [
      "acceleration",
      "flow",
      "g - drag / mass",
      "",
      "",
      "",
      "Motion",
      "m/s²",
      "Change of speed: gravity minus drag per kg"
     ],
     [
      "fall",
      "flow",
      "speed",
      "",
      "",
      "",
      "Motion",
      "m/s",
      "The distance grows by the speed"
     ],
     [
      "drag",
      "aux",
      "c * speed ^ 2",
      "",
      "",
      "",
      "Forces",
      "N",
      "Air resistance: grows with the square of the speed"
     ],
     [
      "weight",
      "aux",
      "mass * g",
      "",
      "",
      "",
      "Forces",
      "N",
      "Gravity on the skydiver"
     ],
     [
      "terminal_velocity",
      "aux",
      "SQRT(mass * g / c)",
      "",
      "",
      "",
      "Forces",
      "m/s",
      "Speed at which drag equals weight"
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
      "mass",
      80,
      "Skydiver and gear (kg)"
     ],
     [
      "c",
      0.25,
      "Drag constant ½·ρ·Cd·A, belly down (kg/m)"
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
  "parachute": {
   "of": "constants",
   "title": "Parachute open",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "c"
     },
     "column": "value",
     "value": 15,
     "was": 0.25
    }
   ]
  },
  "head_down": {
   "of": "constants",
   "title": "Head down (less drag)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "c"
     },
     "column": "value",
     "value": 0.1,
     "was": 0.25
    }
   ]
  }
 },
 "scenarios": {
  "parachute": {
   "title": "Parachute open",
   "variants": [
    "parachute"
   ]
  },
  "head_down": {
   "title": "Head down (less drag)",
   "variants": [
    "head_down"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "falling-skydiver",
  "title": "Skydiver: falling with air resistance",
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
     "stop": 30,
     "dt": 0.01,
     "save_every": 15
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Speed and distance in free fall",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "speed",
      "terminal_velocity",
      "distance",
      "drag"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Newton's second law says the acceleration is the net force divided by the mass. Gravity gives a constant force m·g; air resistance at speed v is about c·v², with c = ½·ρ·Cd·A (air density, drag coefficient, frontal area).\n\nSo dv/dt = g − (c/m)·v². The speed rises until drag equals weight: the terminal velocity v_t = √(m·g/c). It is approached, never exceeded, and it is reached faster with more drag. The distance fallen is the stock of speed: dx/dt = v.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.\n\nReferences: Newton, I. (1687). Philosophiae Naturalis Principia Mathematica, book II (resistance of fluids); Halliday, D., Resnick, R., & Walker, J. (2014). Fundamentals of Physics (10th ed.), ch. 6 (drag force and terminal speed). Wiley; Taylor, J. R. (2005). Classical Mechanics, ch. 2 (projectiles and charged particles). University Science Books\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Newton's second law says the acceleration is the net force divided by the mass. Gravity gives a constant force m·g; air resistance at speed v is about c·v², with c = ½·ρ·Cd·A (air density, drag coefficient, frontal area).\n\nSo dv/dt = g − (c/m)·v². The speed rises until drag equals weight: the terminal velocity v_t = √(m·g/c). It is approached, never exceeded, and it is reached faster with more drag. The distance fallen is the stock of speed: dx/dt = v.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.",
  "references": [
   "Newton, I. (1687). Philosophiae Naturalis Principia Mathematica, book II (resistance of fluids)",
   "Halliday, D., Resnick, R., & Walker, J. (2014). Fundamentals of Physics (10th ed.), ch. 6 (drag force and terminal speed). Wiley",
   "Taylor, J. R. (2005). Classical Mechanics, ch. 2 (projectiles and charged particles). University Science Books"
  ],
  "exercises": [
   "How long does it take to reach 95 % of the terminal velocity? Is that the same with the parachute open?",
   "Double the mass. Does the terminal velocity double? Check with the formula √(m·g/c).",
   "Set c to 0: what happens, and why is that unrealistic?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Skydiver: falling with air resistance: a short tour",
   "steps": [
    {
     "title": "Skydiver: falling with air resistance",
     "text": "A skydiver jumps from a plane. Gravity pulls, air resistance grows with the square of the speed, and the speed levels off at the terminal velocity. Opening the parachute changes the drag and the terminal velocity.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Newton's second law says the acceleration is the net force divided by the mass. Gravity gives a constant force m·g; air resistance at speed v is about c·v², with c = ½·ρ·Cd·A (air density, drag coefficient, frontal area).",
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
     "ask": "Why does Falling speed [m/s] change like this?",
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
     "text": "Try these:\n\n1. How long does it take to reach 95 % of the terminal velocity? Is that the same with the parachute open?\n2. Double the mass. Does the terminal velocity double? Check with the formula √(m·g/c).\n3. Set c to 0: what happens, and why is that unrealistic?"
    }
   ]
  }
 }
}
