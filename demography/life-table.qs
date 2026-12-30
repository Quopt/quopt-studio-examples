{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "life-table",
 "title": "A life table from Gompertz's law of mortality",
 "version": 1,
 "field": "demography",
 "description": "Follow 100,000 newborns as they age. The death rate rises exponentially with age, as Gompertz found in 1825. The model builds the survivors column of a life table and computes life expectancy at birth.",
 "assistant": {
  "main_variable": "survivors"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Gompertz, B. (1825). On the nature of the function expressive of the law of human mortality. Philosophical Transactions of the Royal Society, 115, 513–583",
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
      "survivors",
      "stock",
      "100000",
      "",
      "deaths",
      "",
      "Life table",
      "persons",
      "l(x): survivors at age x out of 100,000 born"
     ],
     [
      "person_years",
      "stock",
      "0",
      "living",
      "",
      "",
      "Life table",
      "person-years",
      "Person-years lived up to age x"
     ],
     [
      "force_of_mortality",
      "aux",
      "makeham + gompertz_a * EXP(gompertz_b * TIME)",
      "",
      "",
      "",
      "Life table",
      "1/year",
      "μ(x) = c + a·e^(b·x)"
     ],
     [
      "deaths",
      "flow",
      "force_of_mortality * survivors",
      "",
      "",
      "",
      "Life table",
      "persons/year",
      "d(x): deaths at age x"
     ],
     [
      "living",
      "flow",
      "survivors",
      "",
      "",
      "",
      "Life table",
      "person-years/year",
      "Everyone alive adds a year of life"
     ],
     [
      "life_expectancy_at_birth",
      "aux",
      "person_years / 100000",
      "",
      "",
      "",
      "Life table",
      "years",
      "Person-years so far per newborn: e₀ at the end"
     ],
     [
      "survival",
      "aux",
      "survivors / 100000",
      "",
      "",
      "",
      "Life table",
      "",
      "Chance to survive to age x"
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
      "gompertz_a",
      2e-05,
      "Gompertz a: mortality level at age 0"
     ],
     [
      "gompertz_b",
      0.1,
      "Gompertz b: rise per year of age (doubling every ln2/b years)"
     ],
     [
      "makeham",
      5e-05,
      "Makeham c: deaths unrelated to age"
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
  "1900": {
   "of": "constants",
   "title": "Mortality of around 1900",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "gompertz_a"
     },
     "column": "value",
     "value": 0.0002,
     "was": 2e-05
    },
    {
     "match": {
      "name": "makeham"
     },
     "column": "value",
     "value": 0.006,
     "was": 5e-05
    }
   ]
  },
  "slower_ageing": {
   "of": "constants",
   "title": "Slower ageing (b = 0.09)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "gompertz_b"
     },
     "column": "value",
     "value": 0.09,
     "was": 0.1
    }
   ]
  }
 },
 "scenarios": {
  "1900": {
   "title": "Mortality of around 1900",
   "variants": [
    "1900"
   ]
  },
  "slower_ageing": {
   "title": "Slower ageing (b = 0.09)",
   "variants": [
    "slower_ageing"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "life-table",
  "title": "A life table from Gompertz's law of mortality",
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
     "stop": 110,
     "dt": 0.1,
     "save_every": 6
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Survivors by age",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "survival",
      "force_of_mortality"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Gompertz (1825) found that adult mortality rises exponentially with age: the force of mortality μ(x) = a·e^(b·x), doubling about every seven years (b ≈ 0.1). Makeham (1860) added a constant c for deaths unrelated to age: μ(x) = c + a·e^(b·x).\n\nA life table follows a cohort: l(x) survivors at age x, d(x) deaths, and the person-years lived. Life expectancy at birth e₀ is the total person-years divided by the starting cohort. With a = 0.00002, b = 0.1 and c = 0.00005 the model gives a life expectancy of around 80, close to Western Europe today. Infant mortality is left out. Time in the model is age.\n\nReferences: Gompertz, B. (1825). On the nature of the function expressive of the law of human mortality. Philosophical Transactions of the Royal Society, 115, 513–583; Makeham, W. M. (1860). On the law of mortality and the construction of annuity tables. Journal of the Institute of Actuaries, 8, 301–310; Preston, S. H., Heuveline, P., & Guillot, M. (2001). Demography: Measuring and Modeling Population Processes, ch. 3. Blackwell\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Gompertz (1825) found that adult mortality rises exponentially with age: the force of mortality μ(x) = a·e^(b·x), doubling about every seven years (b ≈ 0.1). Makeham (1860) added a constant c for deaths unrelated to age: μ(x) = c + a·e^(b·x).\n\nA life table follows a cohort: l(x) survivors at age x, d(x) deaths, and the person-years lived. Life expectancy at birth e₀ is the total person-years divided by the starting cohort. With a = 0.00002, b = 0.1 and c = 0.00005 the model gives a life expectancy of around 80, close to Western Europe today. Infant mortality is left out. Time in the model is age.",
  "references": [
   "Gompertz, B. (1825). On the nature of the function expressive of the law of human mortality. Philosophical Transactions of the Royal Society, 115, 513–583",
   "Makeham, W. M. (1860). On the law of mortality and the construction of annuity tables. Journal of the Institute of Actuaries, 8, 301–310",
   "Preston, S. H., Heuveline, P., & Guillot, M. (2001). Demography: Measuring and Modeling Population Processes, ch. 3. Blackwell"
  ],
  "exercises": [
   "What is the life expectancy at birth (life_expectancy_at_birth at age 110)?",
   "At which age are half the newborns still alive (the median age at death)?",
   "With mortality of around 1900, how much lower is the life expectancy?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "A life table from Gompertz's law of mortality: a short tour",
   "steps": [
    {
     "title": "A life table from Gompertz's law of mortality",
     "text": "Follow 100,000 newborns as they age. The death rate rises exponentially with age, as Gompertz found in 1825. The model builds the survivors column of a life table and computes life expectancy at birth.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Gompertz (1825) found that adult mortality rises exponentially with age: the force of mortality μ(x) = a·e^(b·x), doubling about every seven years (b ≈ 0.1). Makeham (1860) added a constant c for deaths unrelated to age: μ(x) = c + a·e^(b·x).",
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
     "ask": "Why does l(x): survivors at age x out of 100,000 born [persons] change like this?",
     "object": {
      "type": "chart",
      "variable": "survivors"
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
     "text": "Try these:\n\n1. What is the life expectancy at birth (life_expectancy_at_birth at age 110)?\n2. At which age are half the newborns still alive (the median age at death)?\n3. With mortality of around 1900, how much lower is the life expectancy?"
    }
   ]
  }
 }
}
