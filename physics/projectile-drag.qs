{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "projectile-drag",
 "title": "Projectile: a throw with and without air",
 "version": 1,
 "field": "physics",
 "description": "A ball is launched at 50 m/s and 45°. Without air it flies a symmetric parabola; with air resistance it falls shorter and steeper. The model follows x and y step by step.",
 "assistant": {
  "main_variable": "y"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze, fourth day. Leiden",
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
      "x",
      "stock",
      "0",
      "move_x",
      "",
      "",
      "Position",
      "m",
      "Horizontal distance"
     ],
     [
      "y",
      "stock",
      "0.001",
      "move_y",
      "",
      "",
      "Position",
      "m",
      "Height"
     ],
     [
      "vx",
      "stock",
      "v0 * cos_angle",
      "ax",
      "",
      "",
      "Velocity",
      "m/s",
      "Horizontal velocity"
     ],
     [
      "vy",
      "stock",
      "v0 * sin_angle",
      "ay",
      "",
      "",
      "Velocity",
      "m/s",
      "Vertical velocity"
     ],
     [
      "flying",
      "aux",
      "IF y > 0 THEN 1 ELSE 0",
      "",
      "",
      "",
      "Position",
      "",
      "1 while the ball is in the air"
     ],
     [
      "speed",
      "aux",
      "SQRT(vx ^ 2 + vy ^ 2)",
      "",
      "",
      "",
      "Velocity",
      "m/s",
      "Speed along the path"
     ],
     [
      "move_x",
      "flow",
      "flying * vx",
      "",
      "",
      "",
      "Position",
      "m/s",
      "x changes by vx while flying"
     ],
     [
      "move_y",
      "flow",
      "flying * vy",
      "",
      "",
      "",
      "Position",
      "m/s",
      "y changes by vy while flying"
     ],
     [
      "ax",
      "flow",
      "flying * (- k * speed * vx)",
      "",
      "",
      "",
      "Velocity",
      "m/s²",
      "Drag slows the horizontal motion"
     ],
     [
      "ay",
      "flow",
      "flying * (- g - k * speed * vy)",
      "",
      "",
      "",
      "Velocity",
      "m/s²",
      "Gravity and drag on the vertical motion"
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
      "v0",
      50,
      "Launch speed (m/s)"
     ],
     [
      "cos_angle",
      0.7071,
      "cos of the launch angle (45°)"
     ],
     [
      "sin_angle",
      0.7071,
      "sin of the launch angle (45°)"
     ],
     [
      "k",
      0.002,
      "Drag per kg, c/m (1/m), roughly a baseball"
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
  "vacuum": {
   "of": "constants",
   "title": "No air",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "k"
     },
     "column": "value",
     "value": 0,
     "was": 0.002
    }
   ]
  },
  "flat": {
   "of": "constants",
   "title": "Launched at 35°",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "cos_angle"
     },
     "column": "value",
     "value": 0.8192,
     "was": 0.7071
    },
    {
     "match": {
      "name": "sin_angle"
     },
     "column": "value",
     "value": 0.5736,
     "was": 0.7071
    }
   ]
  }
 },
 "scenarios": {
  "vacuum": {
   "title": "No air",
   "variants": [
    "vacuum"
   ]
  },
  "flat": {
   "title": "Launched at 35°",
   "variants": [
    "flat"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "projectile-drag",
  "title": "Projectile: a throw with and without air",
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
     "stop": 8,
     "dt": 0.002,
     "save_every": 20
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Height and distance of the throw",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "y",
      "x",
      "speed"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Without air the horizontal speed stays constant and the vertical speed falls by g every second, so the path is a parabola with range v₀²·sin(2α)/g (255 m here) and the best angle is 45°.\n\nAir resistance F = c·v² points against the motion, so per kg it is −k·|v|·vx and −k·|v|·vy with k = c/m. It couples the two directions, the path becomes asymmetric and the best angle drops below 45°. There is no closed formula; a simulation is the natural tool. The flows stop when the ball lands (y = 0).\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.\n\nReferences: Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze, fourth day. Leiden; Taylor, J. R. (2005). Classical Mechanics, ch. 2.4 (quadratic air resistance). University Science Books; Giordano, N. J., & Nakanishi, H. (2006). Computational Physics (2nd ed.), ch. 2 (realistic projectile motion). Pearson\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Without air the horizontal speed stays constant and the vertical speed falls by g every second, so the path is a parabola with range v₀²·sin(2α)/g (255 m here) and the best angle is 45°.\n\nAir resistance F = c·v² points against the motion, so per kg it is −k·|v|·vx and −k·|v|·vy with k = c/m. It couples the two directions, the path becomes asymmetric and the best angle drops below 45°. There is no closed formula; a simulation is the natural tool. The flows stop when the ball lands (y = 0).\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.",
  "references": [
   "Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze, fourth day. Leiden",
   "Taylor, J. R. (2005). Classical Mechanics, ch. 2.4 (quadratic air resistance). University Science Books",
   "Giordano, N. J., & Nakanishi, H. (2006). Computational Physics (2nd ed.), ch. 2 (realistic projectile motion). Pearson"
  ],
  "exercises": [
   "Without air, does the ball land at 255 m after 7.2 s, as the formulas say?",
   "With air, compare the throw at 45° with the throw at 35°: which goes further?",
   "Where is the speed lowest, and why is it not zero there?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Projectile: a throw with and without air: a short tour",
   "steps": [
    {
     "title": "Projectile: a throw with and without air",
     "text": "A ball is launched at 50 m/s and 45°. Without air it flies a symmetric parabola; with air resistance it falls shorter and steeper. The model follows x and y step by step.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Without air the horizontal speed stays constant and the vertical speed falls by g every second, so the path is a parabola with range v₀²·sin(2α)/g (255 m here) and the best angle is 45°.",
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
     "ask": "Why does Height [m] change like this?",
     "object": {
      "type": "chart",
      "variable": "y"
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
     "text": "Try these:\n\n1. Without air, does the ball land at 255 m after 7.2 s, as the formulas say?\n2. With air, compare the throw at 45° with the throw at 35°: which goes further?\n3. Where is the speed lowest, and why is it not zero there?"
    }
   ]
  }
 }
}
