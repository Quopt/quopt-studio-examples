{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "cruise-control",
 "title": "Cruise control: PI feedback on a hill",
 "version": 1,
 "field": "engineering",
 "description": "A car keeps 25 m/s on cruise control and meets a hill after 20 seconds. A proportional controller loses speed for good; adding integral action brings the car back to the set speed. This example was made with AI. It is for educational purposes only.",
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
     "stop": 120,
     "dt": 0.01,
     "save_every": 60
    }
   },
   {
    "id": "c_i",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Memory of the controller, m",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "integral"
     ],
     "type": "area",
     "names": [
      {
       "column": "integral",
       "name": "Memory of the controller, m"
      }
     ],
     "colours": [
      {
       "name": "integral",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Memory of the controller: all errors added up, metres"
    }
   },
   {
    "id": "car_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In km/h and as a share of full power",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "kmh",
     "expr": "speed * 3.6"
    }
   },
   {
    "id": "car_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In km/h and as a share of full power",
    "inputs": {
     "data": "car_1.data"
    },
    "params": {
     "name": "off",
     "expr": "speed * 3.6 - 90"
    }
   },
   {
    "id": "car",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In km/h and as a share of full power",
    "inputs": {
     "data": "car_2.data"
    },
    "params": {
     "name": "power",
     "expr": "engine_force"
    }
   },
   {
    "id": "c_f",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Push of the engine, N",
    "inputs": {
     "data": "car.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "power"
     ],
     "type": "line",
     "names": [
      {
       "column": "power",
       "name": "Push of the engine, N"
      }
     ],
     "colours": [
      {
       "name": "power",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Push of the engine, newtons, per second"
    }
   },
   {
    "id": "c_v",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Faster or slower than 90, km/h",
    "inputs": {
     "data": "car.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "off"
     ],
     "type": "line",
     "names": [
      {
       "column": "off",
       "name": "Faster or slower than 90, km/h"
      }
     ],
     "colours": [
      {
       "name": "off",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "How much faster or slower than 90 km/h, per second"
    }
   },
   {
    "id": "onhill",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "From the foot of the hill",
    "inputs": {
     "data": "car.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">=",
       "value": 20
      }
     ]
    }
   },
   {
    "id": "low",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest speed on the hill",
    "inputs": {
     "data": "onhill.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "kmh",
       "name": "top"
      },
      {
       "fn": "min",
       "column": "kmh",
       "name": "low"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "kp",
    "label": "P: reacts to the error now",
    "cell": {
     "data": "constants",
     "row": {
      "name": "kp"
     },
     "column": "value"
    },
    "min": 0,
    "max": 2000,
    "step": 50,
    "unit": "N per m/s",
    "note": "Start value 500."
   },
   {
    "id": "ki",
    "label": "I: reacts to the errors so far",
    "cell": {
     "data": "constants",
     "row": {
      "name": "ki"
     },
     "column": "value"
    },
    "min": 0,
    "max": 500,
    "step": 10,
    "unit": "N per m",
    "note": "Start value 50. Zero: no memory."
   },
   {
    "id": "hill",
    "label": "Slope of the hill",
    "cell": {
     "data": "constants",
     "row": {
      "name": "hill"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.12,
    "step": 0.01,
    "unit": "",
    "note": "0.05 is 5%, a motorway through the hills. 0.12 is a steep mountain road."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The car that has to climb a hill\n\n*This example was made with AI. It is for educational purposes only.*\n\nYou drive 90 km/h with the cruise control on and take your foot off the pedal. After twenty seconds the road goes up. The car slows down to {{low.low | decimals 1 | thousands}} km/h, presses on, and gets back to 90. How does it know how much gas to give? Nobody told it how steep the hill is.\n\n**What you learn here:** how a machine corrects itself, why reacting to the error is not enough, and what goes wrong if it reacts too fiercely."
   },
   {
    "type": "chart",
    "step": "c_v"
   },
   {
    "type": "chart",
    "step": "c_f"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe controller looks at one number, over and over: the **error**, the speed you want minus the speed you have. It turns that into gas in two ways:\n\n- **P, for proportional.** A large error, a lot of gas. No error, no extra gas.\n- **I, for integral.** It keeps a running total of the error. As long as you go too slowly the total grows, and so does the gas.\n\nWhy is P alone not enough? On the hill you need extra gas all the time. But P only gives extra gas when there is an error. So a small error has to remain for ever. The total of I does away with that: it stops growing only when the error is zero."
   },
   {
    "type": "text",
    "text": "## Set the controller\n\nPredict first, then move the sliders.\n\n1. Set I to 0. At which speed does the car go on? Does more P help? Does it ever get to 90?\n2. Set I to 500 and P to 100. Would you like to sit in this car?\n3. Find a setting that loses little speed and does not swing."
   },
   {
    "type": "sliders",
    "text": "**Lowest speed on the hill:** {{low.low | decimals 1 | thousands}} km/h, with your choices **{{low.low | choices | decimals 1 | thousands}} km/h**\n\n**Highest speed on the hill:** {{low.top | decimals 1 | thousands}} km/h, with your choices **{{low.top | choices | decimals 1 | thousands}} km/h**\n\n**Speed after two minutes:** {{car.kmh | time = 120 | decimals 1 | thousands}} km/h, with your choices **{{car.kmh | time = 120 | choices | decimals 1 | thousands}} km/h**"
   },
   {
    "type": "chart",
    "step": "c_v"
   },
   {
    "type": "chart",
    "step": "c_f"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nP gives a quick reaction but leaves an error. I takes the error away but may overshoot, because the total has to run empty again. Together they do well, if you tune them to each other. This pair, the **PI controller**, is in almost every factory, heating system and drone."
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
    "text": "## Work it out yourself\n\n1. **By hand:** extra force for a hill of 5%: 1,500 kg × 9.81 × 0.05. *(736 N.)*\n2. **By hand:** with only P = 500: which error remains? *(736 ÷ 500 = 1.5 m/s, 5 km/h; a little less, because of lower air drag.)*\n3. **Do it:** draw the loop: speed, error, gas, speed. Which arrow makes it a loop that calms down?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe engine reacts at once here. A real engine takes a moment and changes gear, and that makes swinging more likely. There is no brake in the model either, so it cannot slow down when it goes downhill."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Minorsky, N. (1922). Directional stability of automatically steered bodies. *Journal of the American Society for Naval Engineers*, 34(2), 280–309. The first to describe this controller, for the steering of ships.\n\n**The theory**\n\n- Åström, K. J., & Murray, R. M. *Feedback Systems* (2nd ed.). Princeton University Press. [Free to read online](https://www.cds.caltech.edu/~murray/amwiki/Second_Edition.html).\n- From the same book: [Cruise control](https://www.cds.caltech.edu/~murray/amwiki/Cruise_control.html), the example of this model.\n\n**Going further**\n\n- Python Control, [Cruise control design example](https://python-control.readthedocs.io/en/0.9.4/cruise-control.html). The same car, with windup.\n- Ogata, K. (2010). *Modern Control Engineering* (5th ed.), chapter 8. Prentice Hall."
   }
  ],
  "questions": [
   {
    "question": "Is there also a D?",
    "answer": "Yes. D looks at how fast the error changes and slows the reaction in time. Together it is called PID. For a car on cruise control it is hardly needed."
   },
   {
    "question": "What if the hill is too steep for the engine?",
    "answer": "Then the engine gives all it has and the error stays. The total goes on growing. At the top the car shoots ahead, until the total is empty again. Engineers call it **windup** and build in a limit."
   },
   {
    "question": "Do people do this too?",
    "answer": "Yes. In the shower you turn the tap (P), wait, and turn a bit more if it stays cold (I). If the water reacts slowly, you easily go too far."
   }
  ],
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
