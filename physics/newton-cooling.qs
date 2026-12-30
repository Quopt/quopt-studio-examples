{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "newton-cooling",
 "title": "Cooling coffee: Newton's law of cooling",
 "version": 1,
 "field": "physics",
 "description": "A cup of coffee cools towards room temperature, fast at first and then ever slower. The model shows exponential decay and the meaning of a time constant.",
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
