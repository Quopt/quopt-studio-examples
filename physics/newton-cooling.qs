{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "newton-cooling",
 "title": "Cooling coffee: Newton's law of cooling",
 "version": 1,
 "field": "physics",
 "description": "A cup of coffee cools towards room temperature, fast at first and then ever slower. The model shows exponential decay and the meaning of a time constant. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "temperature"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Newton, I. (1701). Scala graduum caloris. Philosophical Transactions of the Royal Society, 22, 824–829",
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
      "temperature",
      "stock",
      "start_temperature",
      "",
      "cooling",
      "",
      "Cup",
      "°C",
      "Temperature of the coffee"
     ],
     [
      "cooling",
      "flow",
      "(temperature - room_temperature) / tau",
      "",
      "",
      "",
      "Cup",
      "°C/minute",
      "Heat loss: proportional to the gap with the room"
     ],
     [
      "gap",
      "aux",
      "temperature - room_temperature",
      "",
      "",
      "",
      "Cup",
      "°C",
      "Difference with the room"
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
      "start_temperature",
      90,
      "Temperature when poured (°C)"
     ],
     [
      "room_temperature",
      20,
      "Temperature of the room (°C)"
     ],
     [
      "tau",
      20,
      "Time constant of an open cup (minutes)"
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
  "lid": {
   "of": "constants",
   "title": "Cup with a lid",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "tau"
     },
     "column": "value",
     "value": 40,
     "was": 20
    }
   ]
  },
  "thermos": {
   "of": "constants",
   "title": "Insulated mug",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "tau"
     },
     "column": "value",
     "value": 150,
     "was": 20
    }
   ]
  }
 },
 "scenarios": {
  "lid": {
   "title": "Cup with a lid",
   "variants": [
    "lid"
   ]
  },
  "thermos": {
   "title": "Insulated mug",
   "variants": [
    "thermos"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "newton-cooling",
  "title": "Cooling coffee: Newton's law of cooling",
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
     "dt": 0.1,
     "save_every": 6
    }
   },
   {
    "id": "c_loss",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Degrees a minute",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "cooling"
     ],
     "type": "area",
     "names": [
      {
       "column": "cooling",
       "name": "Degrees a minute"
      }
     ],
     "colours": [
      {
       "name": "cooling",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "How fast it cools, degrees a minute"
    }
   },
   {
    "id": "c_temp",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Temperature, °C",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "temperature"
     ],
     "type": "line",
     "names": [
      {
       "column": "temperature",
       "name": "Temperature, °C"
      }
     ],
     "colours": [
      {
       "name": "temperature",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Temperature of the coffee, °C, per minute"
    }
   },
   {
    "id": "drink_at_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Cool enough to drink",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "minutes",
     "expr": "time if temperature <= 60 else 0 / 0"
    }
   },
   {
    "id": "drink_at",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Cool enough to drink: the first moment",
    "inputs": {
     "data": "drink_at_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "minutes",
       "name": "minutes"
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
    "title": "Coffee temperature",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "temperature",
      "cooling"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Newton (1701) found that a hot body loses heat at a rate proportional to its temperature difference with the surroundings: dT/dt = −(T − T_room)/τ. The time constant τ is the time in which the difference falls to 1/e (37 %) of its start; the half-time is τ·ln 2.\n\nThe solution is T(t) = T_room + (T₀ − T_room)·e^(−t/τ). It is the simplest balancing feedback loop: the larger the gap, the faster it closes. A lid or an insulated cup makes τ larger.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.\n\nReferences: Newton, I. (1701). Scala graduum caloris. Philosophical Transactions of the Royal Society, 22, 824–829; Sterman, J. D. (2000). Business Dynamics, ch. 8 (first-order negative feedback). McGraw-Hill; Halliday, D., Resnick, R., & Walker, J. (2014). Fundamentals of Physics (10th ed.), ch. 18. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Newton (1701) found that a hot body loses heat at a rate proportional to its temperature difference with the surroundings: dT/dt = −(T − T_room)/τ. The time constant τ is the time in which the difference falls to 1/e (37 %) of its start; the half-time is τ·ln 2.\n\nThe solution is T(t) = T_room + (T₀ − T_room)·e^(−t/τ). It is the simplest balancing feedback loop: the larger the gap, the faster it closes. A lid or an insulated cup makes τ larger.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.",
  "references": [
   "Newton, I. (1701). Scala graduum caloris. Philosophical Transactions of the Royal Society, 22, 824–829",
   "Sterman, J. D. (2000). Business Dynamics, ch. 8 (first-order negative feedback). McGraw-Hill",
   "Halliday, D., Resnick, R., & Walker, J. (2014). Fundamentals of Physics (10th ed.), ch. 18. Wiley"
  ],
  "exercises": [
   "When is the coffee 60 °C? Check against t = τ·ln(70/40).",
   "Does milk help more when you add it at once or after 10 minutes? Lower the start temperature or the temperature at 10 minutes and compare.",
   "Read off the half-time of the gap and compare with τ·ln 2."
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
    "id": "tau",
    "label": "Time constant of the cup",
    "cell": {
     "data": "constants",
     "row": {
      "name": "tau"
     },
     "column": "value"
    },
    "min": 5,
    "max": 200,
    "step": 5,
    "unit": "minutes",
    "note": "An open cup about 20, a cup with a lid about 45, a thermos hundreds.",
    "min_text": "thin and open",
    "max_text": "well insulated"
   },
   {
    "id": "start_temperature",
    "label": "Temperature when poured",
    "cell": {
     "data": "constants",
     "row": {
      "name": "start_temperature"
     },
     "column": "value"
    },
    "min": 60,
    "max": 95,
    "step": 1,
    "unit": "°C",
    "note": "A splash of cold milk takes off some five to ten degrees."
   },
   {
    "id": "room_temperature",
    "label": "Temperature around it",
    "cell": {
     "data": "constants",
     "row": {
      "name": "room_temperature"
     },
     "column": "value"
    },
    "min": -10,
    "max": 35,
    "step": 1,
    "unit": "°C",
    "note": "Outside in winter, or in the sun."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# When can you drink your coffee?\n\n*This example was made with AI. It is for educational purposes only.*\n\nYou pour coffee of {{k_row.start_temperature | decimals 0 | thousands}} °C in a room of {{k_row.room_temperature | decimals 0 | thousands}} °C. After twelve minutes it is {{sim.data.temperature | time = 12 | decimals 0 | thousands}} °C, after an hour {{sim.data.temperature | time = 60 | decimals 0 | thousands}} °C. It cools fast at first and then ever more slowly. Why?\n\n**What you learn here:** what exponential decay is, what a time constant tells you, and why a lid helps more than you might think."
   },
   {
    "type": "chart",
    "step": "c_temp"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe coffee gives off heat to the room. The larger the difference, the faster it goes:\n\n**degrees lost a minute = (coffee − room) ÷ τ**\n\nHere τ (tau) is {{k_row.tau | decimals 0 | thousands}} minutes. It is the **time constant** of the cup: a thin paper cup has a small one, a thermos a large one. In one time constant about two thirds of the difference disappears. In the next one again two thirds of what is left.\n\nSo the cooling slows itself down. The closer to the temperature of the room, the smaller the difference and the slower it goes."
   },
   {
    "type": "text",
    "text": "## Choose your cup\n\nPredict first, then move the sliders.\n\n1. Put on a lid: 45 minutes. When is the coffee 60 °C now?\n2. Pour it at 80 instead of 90 °C. How many minutes does that save?\n3. Set the room to 0 °C. Does the coffee get there within two hours?"
   },
   {
    "type": "sliders",
    "text": "**Cool enough to drink, 60 °C (… means: not within two hours):** {{drink_at.minutes | decimals 1 | thousands}} minutes, with your choices **{{drink_at.minutes | choices | decimals 1 | thousands}} minutes**\n\n**After an hour:** {{sim.data.temperature | time = 60 | decimals 1 | thousands}} °C, with your choices **{{sim.data.temperature | time = 60 | choices | decimals 1 | thousands}} °C**"
   },
   {
    "type": "chart",
    "step": "c_temp"
   },
   {
    "type": "chart",
    "step": "c_loss"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith a time constant twice as long everything takes twice as long. The shape of the curve stays the same. That shape is called **exponential decay**: in equal times an equal share disappears."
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
    "text": "## Work it out yourself\n\n1. **By hand:** how long until 60 °C? Use t = τ × ln(70 ÷ 40). *(11.2 minutes.)*\n2. **Do it:** measure a cup of hot water every two minutes for half an hour. Plot it. Which τ fits your cup?\n3. **By hand:** the half-time is 0.693 × τ. Read it from the chart too. *(13.9 minutes.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nReal coffee also cools by evaporation, and that goes fastest when it is very hot. So a real open cup cools a little faster in the first minutes than this curve."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Newton, I. (1701). Scala graduum caloris. *Philosophical Transactions of the Royal Society*, 22, 824–829.\n\n**The theory**\n\n- OpenStax Calculus, [Exponential growth and decay](https://openstax.org/books/calculus-volume-1/pages/6-8-exponential-growth-and-decay). With this same cup of coffee.\n\n**Going further**\n\n- Sterman, J. D. (2000). *Business Dynamics*, chapter 8. McGraw-Hill. The same loop in stocks, projects and companies.\n- Halliday, D., Resnick, R., & Walker, J. (2014). *Fundamentals of Physics* (10th ed.), chapter 18. Wiley."
   }
  ],
  "questions": [
   {
    "question": "Milk at once, or just before you drink?",
    "answer": "Milk at once, if you want it to stay warm. The coffee is then less hot, so it loses less heat to the room. If you want to drink soon, wait with the milk."
   },
   {
    "question": "Does it ever reach the temperature of the room?",
    "answer": "In the formula never quite, because the difference only gets smaller. In practice you cannot measure it any more after five time constants."
   },
   {
    "question": "Where else do you find this curve?",
    "answer": "In a battery that runs down, medicine that leaves the blood, air that leaks from a tyre and atoms that decay. Whenever the loss is a fixed share of what is left."
   }
  ],
  "tour": {
   "title": "Cooling coffee: Newton's law of cooling: a short tour",
   "steps": [
    {
     "title": "Cooling coffee: Newton's law of cooling",
     "text": "A cup of coffee cools towards room temperature, fast at first and then ever slower. The model shows exponential decay and the meaning of a time constant.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Newton (1701) found that a hot body loses heat at a rate proportional to its temperature difference with the surroundings: dT/dt = −(T − T_room)/τ. The time constant τ is the time in which the difference falls to 1/e (37 %) of its start; the half-time is τ·ln 2.",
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
     "ask": "Why does Temperature of the coffee [°C] change like this?",
     "object": {
      "type": "chart",
      "variable": "temperature"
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
     "text": "Try these:\n\n1. When is the coffee 60 °C? Check against t = τ·ln(70/40).\n2. Does milk help more when you add it at once or after 10 minutes? Lower the start temperature or the temperature at 10 minutes and compare.\n3. Read off the half-time of the gap and compare with τ·ln 2."
    }
   ]
  }
 }
}
