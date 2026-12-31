{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "planet-orbit",
 "title": "Planet in orbit: Newton's gravity and Kepler's laws",
 "version": 1,
 "field": "physics",
 "description": "The Earth circles the Sun under Newton's law of gravity. Change the starting speed and the circle becomes an ellipse. The model also shows how a numerical method slowly drifts. This example was made with AI. It is for educational purposes only.",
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
     "start": 0,
     "stop": 3,
     "dt": 0.0002,
     "save_every": 75
    }
   },
   {
    "id": "reach",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Nearest and farthest",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "r",
       "name": "near"
      },
      {
       "fn": "max",
       "column": "r",
       "name": "far"
      }
     ]
    }
   },
   {
    "id": "c_orbit_small",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Small dots for the way",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "size",
     "expr": "1"
    }
   },
   {
    "id": "c_orbit_end",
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
    "id": "c_orbit_dot",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "One large dot",
    "inputs": {
     "data": "c_orbit_end.data"
    },
    "params": {
     "name": "size",
     "expr": "25"
    }
   },
   {
    "id": "c_orbit_dx",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where the large dot stands",
    "inputs": {
     "data": "c_orbit_dot.data"
    },
    "params": {
     "name": "x",
     "expr": "0"
    }
   },
   {
    "id": "c_orbit_dy",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where the large dot stands",
    "inputs": {
     "data": "c_orbit_dx.data"
    },
    "params": {
     "name": "y",
     "expr": "0"
    }
   },
   {
    "id": "c_orbit_all",
    "module": "data.stack",
    "version": "1.0.0",
    "title": "Chart only: the way and the large dot",
    "inputs": {
     "data": "c_orbit_small.data",
     "data2": "c_orbit_dy.data"
    },
    "params": {}
   },
   {
    "id": "c_orbit_const",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Chart only: the way and the large dot, with the constants",
    "inputs": {
     "left": "c_orbit_all.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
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
   },
   {
    "id": "c_x",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Sideways",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "x"
     ],
     "type": "line",
     "names": [
      {
       "column": "x",
       "name": "Sideways"
      }
     ],
     "colours": [
      {
       "name": "x",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Position to the left and right, per year"
    }
   },
   {
    "id": "c_r",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Distance",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "r"
     ],
     "type": "line",
     "names": [
      {
       "column": "r",
       "name": "Distance"
      }
     ],
     "colours": [
      {
       "name": "r",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Distance to the Sun (the Earth is at 1), per year"
    }
   },
   {
    "id": "c_orbit",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Seen from above",
    "inputs": {
     "data": "c_orbit_const.data"
    },
    "params": {
     "x": "x",
     "primary": [
      "y"
     ],
     "type": "bubble",
     "size": "size",
     "moment": "start_speed",
     "axis_start": "data",
     "legend": "hide",
     "chart_size": "medium",
     "colours": [
      {
       "name": "y",
       "colour": "blue"
      }
     ],
     "names": [
      {
       "column": "y",
       "name": "Seen from above"
      }
     ],
     "title": "Orbit seen from above, starting speed"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "start_speed",
    "label": "Speed at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "start_speed"
     },
     "column": "value"
    },
    "min": 4.5,
    "max": 9,
    "step": 0.1,
    "unit": "",
    "note": "6.28 is the Earth. The planet starts at distance 1 and moves sideways.",
    "min_text": "slower than the Earth",
    "max_text": "too fast to stay"
   },
   {
    "id": "gm",
    "label": "Pull of the Sun",
    "cell": {
     "data": "constants",
     "row": {
      "name": "gm"
     },
     "column": "value"
    },
    "min": 10,
    "max": 80,
    "step": 1,
    "unit": "",
    "note": "39.5 is our Sun. A star twice as heavy has 79.",
    "min_text": "light star",
    "max_text": "heavy star"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why the Earth does not fall into the Sun\n\n*This example was made with AI. It is for educational purposes only.*\n\nThe Earth is falling. The Sun pulls at it all the time. But it also moves sideways, at about thirty kilometres a second, and so it keeps missing the Sun. After one year it is back where it started.\n\n**What you learn here:** how gravity and speed together make an orbit, what Kepler found, and why a computer must take small steps."
   },
   {
    "type": "chart",
    "step": "c_orbit"
   },
   {
    "type": "text",
    "text": "The large dot is the Sun. Each small dot is the planet, about five days further on. Dots that lie far apart mean that it moves fast. The picture is wider than it is high, so a circle looks flattened: read the numbers along the sides."
   },
   {
    "type": "chart",
    "step": "c_r"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nAt every moment the model does two things.\n\n- **Pull:** the Sun pulls the planet towards it. Twice as far away means a quarter of the pull.\n- **Move:** the planet moves on with the speed it has, and that speed bends a little towards the Sun.\n\nDistances are in units of Earth to Sun, 150 million kilometres. Speeds are in those units a year. A circle at distance 1 is 2π = 6.28 long, so the Earth goes at 6.28.\n\nThe computer takes small steps in time. In each step it works out the changes and adds them up. This is called **Euler's method**. Here each step is about two hours."
   },
   {
    "type": "text",
    "text": "## Launch your own planet\n\nPredict first, then move the sliders.\n\n1. Go a bit slower than the Earth. Which shape does the orbit get, and where does the planet move fastest?\n2. At which speed does it no longer come back?\n3. Make the star twice as heavy. What must you do with the speed to get a circle again?"
   },
   {
    "type": "sliders",
    "text": "**Nearest to the Sun:** {{reach.near | decimals 2 | thousands}}, with your choices **{{reach.near | choices | decimals 2 | thousands}}**\n\n**Farthest from the Sun:** {{reach.far | decimals 2 | thousands}}, with your choices **{{reach.far | choices | decimals 2 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_orbit"
   },
   {
    "type": "chart",
    "step": "c_r"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nSlower than the Earth gives an ellipse with the Sun off centre, and close to the Sun the planet races. Those are Kepler's first two laws. From √2 times the speed of a circle, 8.9, it never comes back: that is the **escape velocity**."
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
    "text": "## Work it out yourself\n\n1. **By hand:** Jupiter is 5.2 times as far away. How long does its year take? *(√(5.2³) = 11.9 years.)*\n2. **By hand:** the escape velocity is √2 times 6.28. *(8.89.)* Check it with the slider.\n3. **Draw:** an ellipse with two pins and a loop of string. Where is the Sun?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThere is one planet and one Sun, and the Sun stands still. In reality the planets pull at each other, and the Sun wobbles a little."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Kepler, J. (1609). *Astronomia Nova*. Prague.\n- Newton, I. (1687). *Philosophiae Naturalis Principia Mathematica*, book I. London.\n\n**The theory**\n\n- OpenStax University Physics, [Kepler's laws of planetary motion](https://openstax.org/books/university-physics-volume-1/pages/13-5-keplers-laws-of-planetary-motion).\n- Feynman, R. P., Leighton, R. B., & Sands, M. (1963). [Newton's laws of dynamics](https://www.feynmanlectures.caltech.edu/I_09.html). *The Feynman Lectures on Physics*, vol. I, chapter 9. Feynman works out an orbit step by step, just as this model does. Free to read.\n\n**Going further**\n\n- Feynman and others (1963). [The theory of gravitation](https://www.feynmanlectures.caltech.edu/I_07.html). Chapter 7."
   }
  ],
  "questions": [
   {
    "question": "What keeps the Earth moving?",
    "answer": "Nothing, and nothing is needed. In empty space there is nothing to slow it down. Gravity only bends the path."
   },
   {
    "question": "Why does an orbit close to the Sun look jagged or drift away?",
    "answer": "Because of the steps in the calculation. Close to the Sun the speed changes so fast that a step of two hours is too rough, and then the planet gains energy that is not real. Astronomers use smarter methods and smaller steps."
   },
   {
    "question": "Does Kepler's third law hold?",
    "answer": "Yes: the square of the period equals the cube of the average of nearest and farthest distance. Mars is 1.52 times as far away as we are. 1.52 cubed is 3.5, and the root of that is 1.88 years."
   }
  ],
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
