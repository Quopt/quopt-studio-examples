{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "planet-orbit",
 "title": "Planet in orbit: Newton's gravity and Kepler's laws",
 "version": 1,
 "field": "physics",
 "description": "The Earth circles the Sun under Newton's law of gravity. Change the starting speed and the circle becomes an ellipse. The model also shows how a numerical method slowly drifts.",
 "assistant": {
  "main_variable": "r"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Kepler, J. (1609). Astronomia Nova. Prague",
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
      "1",
      "move_x",
      "",
      "",
      "Position",
      "AU",
      "Position along x"
     ],
     [
      "y",
      "stock",
      "0",
      "move_y",
      "",
      "",
      "Position",
      "AU",
      "Position along y"
     ],
     [
      "vx",
      "stock",
      "0",
      "ax",
      "",
      "",
      "Velocity",
      "AU/year",
      "Velocity along x"
     ],
     [
      "vy",
      "stock",
      "start_speed",
      "ay",
      "",
      "",
      "Velocity",
      "AU/year",
      "Velocity along y"
     ],
     [
      "r",
      "aux",
      "SQRT(x ^ 2 + y ^ 2)",
      "",
      "",
      "",
      "Position",
      "AU",
      "Distance to the Sun"
     ],
     [
      "move_x",
      "flow",
      "vx",
      "",
      "",
      "",
      "Position",
      "AU/year",
      "x changes by vx"
     ],
     [
      "move_y",
      "flow",
      "vy",
      "",
      "",
      "",
      "Position",
      "AU/year",
      "y changes by vy"
     ],
     [
      "ax",
      "flow",
      "- gm * x / r ^ 3",
      "",
      "",
      "",
      "Velocity",
      "AU/year²",
      "Gravity along x"
     ],
     [
      "ay",
      "flow",
      "- gm * y / r ^ 3",
      "",
      "",
      "",
      "Velocity",
      "AU/year²",
      "Gravity along y"
     ],
     [
      "energy",
      "aux",
      "0.5 * (vx ^ 2 + vy ^ 2) - gm / r",
      "",
      "",
      "",
      "Energy",
      "AU²/year²",
      "Energy per unit mass: constant in the exact orbit"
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
      "gm",
      39.478,
      "G times the Sun's mass: 4π² AU³/year²"
     ],
     [
      "start_speed",
      6.2832,
      "Starting speed (AU/year); 2π gives a circle"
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
  "ellipse": {
   "of": "constants",
   "title": "Ellipse: 20 % slower start",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_speed"
     },
     "column": "value",
     "value": 5.0265,
     "was": 6.2832
    }
   ]
  },
  "escape": {
   "of": "constants",
   "title": "Escape speed",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_speed"
     },
     "column": "value",
     "value": 8.9,
     "was": 6.2832
    }
   ]
  }
 },
 "scenarios": {
  "ellipse": {
   "title": "Ellipse: 20 % slower start",
   "variants": [
    "ellipse"
   ]
  },
  "escape": {
   "title": "Escape speed",
   "variants": [
    "escape"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "planet-orbit",
  "title": "Planet in orbit: Newton's gravity and Kepler's laws",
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
     "stop": 3,
     "dt": 0.0002,
     "save_every": 75
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Distance to the Sun over three years",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "r",
      "x",
      "y",
      "energy"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Newton's law of gravitation gives an acceleration −GM·r/|r|³ towards the Sun. In astronomical units and years GM = 4π², so a circular orbit at 1 AU needs a speed of 2π AU per year.\n\nKepler's laws follow from it: orbits are ellipses with the Sun in one focus, a planet sweeps equal areas in equal times, and the period squared is proportional to the semi-major axis cubed. With a lower starting speed the orbit becomes an ellipse with the start as the farthest point.\n\nEuler's method does not conserve energy: the orbit slowly spirals outward. The energy line shows the drift, a good reason why astronomers use better integrators.\n\nReferences: Kepler, J. (1609). Astronomia Nova. Prague; Newton, I. (1687). Philosophiae Naturalis Principia Mathematica, book I. London; Feynman, R. P., Leighton, R. B., & Sands, M. (1963). The Feynman Lectures on Physics, vol. I, ch. 9 (planetary motion computed step by step). Addison-Wesley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Newton's law of gravitation gives an acceleration −GM·r/|r|³ towards the Sun. In astronomical units and years GM = 4π², so a circular orbit at 1 AU needs a speed of 2π AU per year.\n\nKepler's laws follow from it: orbits are ellipses with the Sun in one focus, a planet sweeps equal areas in equal times, and the period squared is proportional to the semi-major axis cubed. With a lower starting speed the orbit becomes an ellipse with the start as the farthest point.\n\nEuler's method does not conserve energy: the orbit slowly spirals outward. The energy line shows the drift, a good reason why astronomers use better integrators.",
  "references": [
   "Kepler, J. (1609). Astronomia Nova. Prague",
   "Newton, I. (1687). Philosophiae Naturalis Principia Mathematica, book I. London",
   "Feynman, R. P., Leighton, R. B., & Sands, M. (1963). The Feynman Lectures on Physics, vol. I, ch. 9 (planetary motion computed step by step). Addison-Wesley"
  ],
  "exercises": [
   "Read the period of the ellipse from x. Does Kepler's third law hold (T² = a³ in years and AU)?",
   "Is the energy constant? How much does it drift in three years?",
   "Find the starting speed at which the Earth escapes; compare with √2·2π."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Planet in orbit: Newton's gravity and Kepler's laws: a short tour",
   "steps": [
    {
     "title": "Planet in orbit: Newton's gravity and Kepler's laws",
     "text": "The Earth circles the Sun under Newton's law of gravity. Change the starting speed and the circle becomes an ellipse. The model also shows how a numerical method slowly drifts.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Newton's law of gravitation gives an acceleration −GM·r/|r|³ towards the Sun. In astronomical units and years GM = 4π², so a circular orbit at 1 AU needs a speed of 2π AU per year.",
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
     "ask": "Why does Distance to the Sun [AU] change like this?",
     "object": {
      "type": "chart",
      "variable": "r"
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
     "text": "Try these:\n\n1. Read the period of the ellipse from x. Does Kepler's third law hold (T² = a³ in years and AU)?\n2. Is the energy constant? How much does it drift in three years?\n3. Find the starting speed at which the Earth escapes; compare with √2·2π."
    }
   ]
  }
 }
}
