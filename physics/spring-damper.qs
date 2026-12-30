{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "spring-damper",
 "title": "Mass on a spring: oscillation and damping",
 "version": 1,
 "field": "physics",
 "description": "A mass on a spring bounces up and down, and a damper makes the swing die out. The model shows harmonic motion, the role of damping and how Euler's method can add energy that should not be there.",
 "assistant": {
  "main_variable": "position"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Hooke, R. (1678). Lectures de Potentia Restitutiva, or of Spring. London",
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
      "position",
      "stock",
      "start_position",
      "move",
      "",
      "",
      "Motion",
      "m",
      "Position of the mass (0 = rest)"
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
      "Velocity of the mass"
     ],
     [
      "move",
      "flow",
      "velocity",
      "",
      "",
      "",
      "Motion",
      "m/s",
      "The position moves by the velocity"
     ],
     [
      "acceleration",
      "flow",
      "(- k * position - c * velocity) / mass",
      "",
      "",
      "",
      "Motion",
      "m/s²",
      "Spring and damper force per kg"
     ],
     [
      "energy",
      "aux",
      "0.5 * mass * velocity ^ 2 + 0.5 * k * position ^ 2",
      "",
      "",
      "",
      "Energy",
      "J",
      "Kinetic plus spring energy"
     ],
     [
      "critical_damping",
      "aux",
      "2 * SQRT(k * mass)",
      "",
      "",
      "",
      "Energy",
      "N·s/m",
      "Damping that returns fastest without overshoot"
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
      "mass",
      1,
      "Mass (kg)"
     ],
     [
      "k",
      4,
      "Spring constant (N/m): period 2π/√(k/m) = 3.14 s"
     ],
     [
      "c",
      0.4,
      "Damping (N·s/m)"
     ],
     [
      "start_position",
      0.5,
      "Pulled down at the start (m)"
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
  "undamped": {
   "of": "constants",
   "title": "No damping",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "c"
     },
     "column": "value",
     "value": 0,
     "was": 0.4
    }
   ]
  },
  "critical": {
   "of": "constants",
   "title": "Critical damping",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "c"
     },
     "column": "value",
     "value": 4,
     "was": 0.4
    }
   ]
  },
  "heavy": {
   "of": "constants",
   "title": "Over-damped",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "c"
     },
     "column": "value",
     "value": 10,
     "was": 0.4
    }
   ]
  }
 },
 "scenarios": {
  "undamped": {
   "title": "No damping",
   "variants": [
    "undamped"
   ]
  },
  "critical": {
   "title": "Critical damping",
   "variants": [
    "critical"
   ]
  },
  "heavy": {
   "title": "Over-damped",
   "variants": [
    "heavy"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "spring-damper",
  "title": "Mass on a spring: oscillation and damping",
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
     "stop": 20,
     "dt": 0.005,
     "save_every": 20
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Position, velocity and energy",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "position",
      "velocity",
      "energy"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Hooke's law gives a spring force −k·x; a damper gives −c·v. Newton: m·dv/dt = −k·x − c·v, dx/dt = v. Without damping the mass oscillates with angular frequency ω = √(k/m), period T = 2π/ω.\n\nDamping sets the character: under-damped (c < 2√(k·m)) swings that shrink, critically damped (c = 2√(k·m)) the fastest return without overshoot, over-damped a slow creep back. Two stocks that feed each other with a minus sign make an oscillator; the same structure appears in inventories, predator and prey and business cycles.\n\nEuler's method adds a little energy every step to an undamped oscillator, so without damping the swing slowly grows. Watch the energy line; a smaller dt makes the drift smaller.\n\nReferences: Hooke, R. (1678). Lectures de Potentia Restitutiva, or of Spring. London; Taylor, J. R. (2005). Classical Mechanics, ch. 5 (oscillations). University Science Books; Sterman, J. D. (2000). Business Dynamics, ch. 4.3 (oscillation from two stocks). McGraw-Hill\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Hooke's law gives a spring force −k·x; a damper gives −c·v. Newton: m·dv/dt = −k·x − c·v, dx/dt = v. Without damping the mass oscillates with angular frequency ω = √(k/m), period T = 2π/ω.\n\nDamping sets the character: under-damped (c < 2√(k·m)) swings that shrink, critically damped (c = 2√(k·m)) the fastest return without overshoot, over-damped a slow creep back. Two stocks that feed each other with a minus sign make an oscillator; the same structure appears in inventories, predator and prey and business cycles.\n\nEuler's method adds a little energy every step to an undamped oscillator, so without damping the swing slowly grows. Watch the energy line; a smaller dt makes the drift smaller.",
  "references": [
   "Hooke, R. (1678). Lectures de Potentia Restitutiva, or of Spring. London",
   "Taylor, J. R. (2005). Classical Mechanics, ch. 5 (oscillations). University Science Books",
   "Sterman, J. D. (2000). Business Dynamics, ch. 4.3 (oscillation from two stocks). McGraw-Hill"
  ],
  "exercises": [
   "Measure the period between two peaks and compare with 2π·√(m/k).",
   "In the scenario without damping the energy should stay constant. Does it? What happens when you halve dt?",
   "Which scenario returns to rest fastest?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Mass on a spring: oscillation and damping: a short tour",
   "steps": [
    {
     "title": "Mass on a spring: oscillation and damping",
     "text": "A mass on a spring bounces up and down, and a damper makes the swing die out. The model shows harmonic motion, the role of damping and how Euler's method can add energy that should not be there.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Hooke's law gives a spring force −k·x; a damper gives −c·v. Newton: m·dv/dt = −k·x − c·v, dx/dt = v. Without damping the mass oscillates with angular frequency ω = √(k/m), period T = 2π/ω.",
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
     "ask": "Why does Position of the mass (0 = rest) [m] change like this?",
     "object": {
      "type": "chart",
      "variable": "position"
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
     "text": "Try these:\n\n1. Measure the period between two peaks and compare with 2π·√(m/k).\n2. In the scenario without damping the energy should stay constant. Does it? What happens when you halve dt?\n3. Which scenario returns to rest fastest?"
    }
   ]
  }
 }
}
