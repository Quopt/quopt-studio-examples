{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "falling-skydiver",
 "title": "Skydiver: falling with air resistance",
 "version": 1,
 "field": "physics",
 "description": "A skydiver jumps from a plane. Gravity pulls, air resistance grows with the square of the speed, and the speed levels off at the terminal velocity. Opening the parachute changes the drag and the terminal velocity. This example was made with AI. It is for educational purposes only.",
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
     "stop": 30,
     "dt": 0.01,
     "save_every": 15
    }
   },
   {
    "id": "kmh",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Speed in kilometres an hour",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "speed_kmh",
     "expr": "speed * 3.6"
    }
   },
   {
    "id": "near",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Share of the final speed",
    "inputs": {
     "data": "kmh.data"
    },
    "params": {
     "name": "share",
     "expr": "speed / terminal_velocity"
    }
   },
   {
    "id": "nearly_at_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "95% of the final speed",
    "inputs": {
     "data": "near.data"
    },
    "params": {
     "name": "seconds",
     "expr": "time if share >= 0.95 else 0 / 0"
    }
   },
   {
    "id": "nearly_at",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "95% of the final speed: the first moment",
    "inputs": {
     "data": "nearly_at_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "seconds",
       "name": "seconds"
      }
     ]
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
   },
   {
    "id": "c_distance",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Distance, m",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "distance"
     ],
     "type": "area",
     "names": [
      {
       "column": "distance",
       "name": "Distance, m"
      }
     ],
     "colours": [
      {
       "name": "distance",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Distance fallen, metres"
    }
   },
   {
    "id": "c_speed",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Speed, m/s",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "speed"
     ],
     "type": "line",
     "names": [
      {
       "column": "speed",
       "name": "Speed, m/s"
      }
     ],
     "colours": [
      {
       "name": "speed",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Falling speed, metres a second"
    }
   },
   {
    "id": "c_forces",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The two forces",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "drag",
      "weight"
     ],
     "type": "lines",
     "names": [
      {
       "column": "drag",
       "name": "Air resistance"
      },
      {
       "column": "weight",
       "name": "Gravity"
      }
     ],
     "colours": [
      {
       "name": "drag",
       "colour": "orange"
      },
      {
       "name": "weight",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Forces on the skydiver, newton"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "mass",
    "label": "Mass with gear",
    "cell": {
     "data": "constants",
     "row": {
      "name": "mass"
     },
     "column": "value"
    },
    "min": 40,
    "max": 160,
    "step": 5,
    "unit": "kg",
    "note": "A tandem jump is twice the mass."
   },
   {
    "id": "c",
    "label": "How much the air holds back (c)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "c"
     },
     "column": "value"
    },
    "min": 0.05,
    "max": 1,
    "step": 0.05,
    "unit": "",
    "note": "Head down about 0.15, flat on your belly 0.25. A parachute is far beyond this scale.",
    "min_text": "like an arrow",
    "max_text": "like a sheet"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why a skydiver stops speeding up\n\n*This example was made with AI. It is for educational purposes only.*\n\nA skydiver jumps. After {{sim.data.time | time = 6 | decimals 0 | thousands}} seconds they fall at {{sim.data.speed | time = 6 | decimals 0 | thousands}} metres a second, after thirty seconds at {{sim.data.speed | time = last | decimals 0 | thousands}}, and it gets no faster. Gravity still pulls just as hard. What holds them back?\n\n**What you learn here:** how two forces come into balance, what terminal velocity is, and why weight and shape matter in air."
   },
   {
    "type": "chart",
    "step": "c_speed"
   },
   {
    "type": "chart",
    "step": "c_forces"
   },
   {
    "type": "text",
    "text": "When the two lines meet, the forces cancel out. No force is left to change the speed."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n- **Gravity** pulls with mass × g. That force never changes.\n- **Air resistance** pushes back with c × speed². Twice as fast means four times as much resistance.\n- **Speed** changes by what is left of the two, divided by the mass.\n\nAt the start there is no speed, so no resistance: you fall freely. The faster you go, the harder the air pushes back, until it is as strong as gravity. That speed is the **terminal velocity**: the square root of mass × g ÷ c.\n\nThe number c is {{k_row.c | decimals 2 | thousands}} here. It depends on your shape, your size and how dense the air is.\n\nThe computer takes small steps in time. In each step it works out the changes and adds them up. This is called **Euler's method**. "
   },
   {
    "type": "text",
    "text": "## Change the jumper\n\nPredict first, then move the sliders.\n\n1. Double the mass. Does the final speed double?\n2. Make c four times as large. What happens to the final speed?\n3. Which jumper is the first to reach their final speed: a light one or a heavy one?"
   },
   {
    "type": "sliders",
    "text": "**Final speed:** {{sim.data.terminal_velocity | time = last | decimals 0 | thousands}} m/s, with your choices **{{sim.data.terminal_velocity | time = last | choices | decimals 0 | thousands}} m/s**\n\n**95% of it reached after:** {{nearly_at.seconds | decimals 1 | thousands}} seconds, with your choices **{{nearly_at.seconds | choices | decimals 1 | thousands}} seconds**\n\n**Fallen in 30 seconds:** {{sim.data.distance | time = last | decimals 0 | thousands}} metres, with your choices **{{sim.data.distance | time = last | choices | decimals 0 | thousands}} metres**"
   },
   {
    "type": "chart",
    "step": "c_speed"
   },
   {
    "type": "chart",
    "step": "c_distance"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nFour times the resistance halves the final speed, and four times the mass doubles it. That is the square root at work. A heavy jumper ends faster and takes longer to get there."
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
    "text": "## Work it out yourself\n\n1. **By hand:** work out √(80 × 9.81 ÷ 0.25) and compare it with the chart. *(56 m/s, or 202 km/h.)*\n2. **Do it:** drop one paper coffee filter and then four stacked in each other. How much faster do the four fall? *(About twice as fast.)*\n3. **Explain:** draw the arrows of the forces at the jump, halfway and at the end."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe air has the same density everywhere, and the jumper keeps the same posture. At great height the air is thinner, and a jump from there goes faster at first and slower later."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Newton, I. (1687). *Philosophiae Naturalis Principia Mathematica*, book II. London.\n\n**The theory**\n\n- OpenStax University Physics, [Drag force and terminal speed](https://openstax.org/books/university-physics-volume-1/pages/6-4-drag-force-and-terminal-speed). A free textbook section.\n- NASA, [Terminal velocity](https://www.nasa.gov/aeronautics/aeronautics-stem/bga/terminal-velocity-interactive/). A calculator with explanation.\n\n**Going further**\n\n- Taylor, J. R. (2005). *Classical Mechanics*, chapter 2. University Science Books.\n- Halliday, D., Resnick, R., & Walker, J. (2014). *Fundamentals of Physics* (10th ed.), chapter 6. Wiley."
   }
  ],
  "questions": [
   {
    "question": "Do heavy things fall faster?",
    "answer": "In air they do, when shape and size are the same. Without air they do not: on the Moon a hammer and a feather landed together in 1971."
   },
   {
    "question": "What happens when the parachute opens?",
    "answer": "The c becomes very large at once. The resistance is then much stronger than gravity, so you slow down. Not up: you keep falling, only slower, until a new and much lower final speed."
   },
   {
    "question": "Why does a cat survive a fall that kills a horse?",
    "answer": "Mass grows with the volume, the resistance with the surface. A small animal has much surface for little mass, so its final speed is low."
   }
  ],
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
