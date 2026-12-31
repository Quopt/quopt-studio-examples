{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "radioactive-decay",
 "title": "Radioactive decay: half-life and a decay chain",
 "version": 1,
 "field": "physics",
 "description": "A radioactive parent decays into a daughter that decays in turn. The model shows the half-life, exponential decay and the build-up and fall of the daughter (Bateman's equations). This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "parent"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Rutherford, E., & Soddy, F. (1903). Radioactive change. Philosophical Magazine, 6(5), 576–591",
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
      "parent",
      "stock",
      "start_atoms",
      "",
      "parent_decay",
      "",
      "Chain",
      "atoms",
      "Parent nuclei"
     ],
     [
      "daughter",
      "stock",
      "0",
      "parent_decay",
      "daughter_decay",
      "",
      "Chain",
      "atoms",
      "Daughter nuclei"
     ],
     [
      "stable",
      "stock",
      "0",
      "daughter_decay",
      "",
      "",
      "Chain",
      "atoms",
      "Stable end product"
     ],
     [
      "parent_decay",
      "flow",
      "parent * 0.693147 / parent_half_life",
      "",
      "",
      "",
      "Chain",
      "atoms/hour",
      "Decays of the parent"
     ],
     [
      "daughter_decay",
      "flow",
      "daughter * 0.693147 / daughter_half_life",
      "",
      "",
      "",
      "Chain",
      "atoms/hour",
      "Decays of the daughter"
     ],
     [
      "activity",
      "aux",
      "parent_decay + daughter_decay",
      "",
      "",
      "",
      "Chain",
      "decays/hour",
      "Total activity of the sample"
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
      "start_atoms",
      1000000,
      "Parent nuclei at the start"
     ],
     [
      "parent_half_life",
      10,
      "Half-life of the parent (hours)"
     ],
     [
      "daughter_half_life",
      3,
      "Half-life of the daughter (hours)"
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
  "secular": {
   "of": "constants",
   "title": "Long-lived parent (secular equilibrium)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "parent_half_life"
     },
     "column": "value",
     "value": 1000,
     "was": 10
    }
   ]
  },
  "slow_daughter": {
   "of": "constants",
   "title": "Daughter outlives the parent",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "daughter_half_life"
     },
     "column": "value",
     "value": 30,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "secular": {
   "title": "Long-lived parent (secular equilibrium)",
   "variants": [
    "secular"
   ]
  },
  "slow_daughter": {
   "title": "Daughter outlives the parent",
   "variants": [
    "slow_daughter"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "radioactive-decay",
  "title": "Radioactive decay: half-life and a decay chain",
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
     "stop": 60,
     "dt": 0.02,
     "save_every": 15
    }
   },
   {
    "id": "top_daughter",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The most daughter atoms",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "daughter",
     "n": 1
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
    "title": "Parent, daughter and end product",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "parent",
      "daughter",
      "stable",
      "activity"
     ]
    }
   },
   {
    "id": "c_daughter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Daughter atoms",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "daughter"
     ],
     "type": "area",
     "names": [
      {
       "column": "daughter",
       "name": "Daughter atoms"
      }
     ],
     "colours": [
      {
       "name": "daughter",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Daughter atoms, per hour"
    }
   },
   {
    "id": "c_parent",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Parent atoms",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "parent"
     ],
     "type": "line",
     "names": [
      {
       "column": "parent",
       "name": "Parent atoms"
      }
     ],
     "colours": [
      {
       "name": "parent",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Parent atoms, per hour"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The three kinds of atoms",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "parent",
      "daughter",
      "stable"
     ],
     "type": "lines",
     "names": [
      {
       "column": "parent",
       "name": "Parent"
      },
      {
       "column": "daughter",
       "name": "Daughter"
      },
      {
       "column": "stable",
       "name": "Stable"
      }
     ],
     "colours": [
      {
       "name": "parent",
       "colour": "blue"
      },
      {
       "name": "daughter",
       "colour": "orange"
      },
      {
       "name": "stable",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Atoms, per hour"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Every nucleus has the same chance per unit of time to decay, so the number of decays is proportional to the number left: dN/dt = −λ·N, with λ = ln 2 / half-life. That gives N(t) = N₀·e^(−λt): after one half-life half is left, after two a quarter.\n\nIn a chain parent → daughter → stable, the daughter is fed by the parent and decays itself. It first builds up, peaks when its decays equal its supply, then follows the parent down (Bateman 1910). With a long-lived parent and a short-lived daughter the two reach secular equilibrium with equal activity.\n\nReferences: Rutherford, E., & Soddy, F. (1903). Radioactive change. Philosophical Magazine, 6(5), 576–591; Bateman, H. (1910). Solution of a system of differential equations occurring in the theory of radioactive transformations. Proceedings of the Cambridge Philosophical Society, 15, 423–427; Krane, K. S. (1988). Introductory Nuclear Physics, ch. 6. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Every nucleus has the same chance per unit of time to decay, so the number of decays is proportional to the number left: dN/dt = −λ·N, with λ = ln 2 / half-life. That gives N(t) = N₀·e^(−λt): after one half-life half is left, after two a quarter.\n\nIn a chain parent → daughter → stable, the daughter is fed by the parent and decays itself. It first builds up, peaks when its decays equal its supply, then follows the parent down (Bateman 1910). With a long-lived parent and a short-lived daughter the two reach secular equilibrium with equal activity.",
  "references": [
   "Rutherford, E., & Soddy, F. (1903). Radioactive change. Philosophical Magazine, 6(5), 576–591",
   "Bateman, H. (1910). Solution of a system of differential equations occurring in the theory of radioactive transformations. Proceedings of the Cambridge Philosophical Society, 15, 423–427",
   "Krane, K. S. (1988). Introductory Nuclear Physics, ch. 6. Wiley"
  ],
  "exercises": [
   "Check that half the parent is left after 10 hours and a quarter after 20.",
   "When does the daughter peak? Compare with t = ln(λp/λd)/(λp − λd).",
   "In the secular equilibrium scenario, compare the decays of parent and daughter."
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
    "id": "parent_half_life",
    "label": "Half-life of the parent",
    "cell": {
     "data": "constants",
     "row": {
      "name": "parent_half_life"
     },
     "column": "value"
    },
    "min": 1,
    "max": 60,
    "step": 1,
    "unit": "hours",
    "note": "The time in which half of the parent atoms decay."
   },
   {
    "id": "daughter_half_life",
    "label": "Half-life of the daughter",
    "cell": {
     "data": "constants",
     "row": {
      "name": "daughter_half_life"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 30,
    "step": 0.5,
    "unit": "hours",
    "note": "Hospitals make technetium-99m this way: half-life 6 hours, from molybdenum of 66 hours."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Half, and half again\n\n*This example was made with AI. It is for educational purposes only.*\n\nA sample holds a million atoms of a radioactive substance. After {{k_row.parent_half_life | decimals 0 | thousands}} hours half of them are left. After twenty hours not zero, but a quarter: {{sim.data.parent | time = 20.1 | decimals 0 | thousands}}. What do they turn into, and when is the sample most mixed?\n\n**What you learn here:** what a half-life is, why it does not matter how old an atom is, and how one decay feeds the next."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nAn atom does not age. In every hour it has the same chance to decay, whether it was made yesterday or a million years ago. So the number of decays is a fixed share of the atoms that are left:\n\n**decays an hour = atoms × 0.693 ÷ half-life**\n\nThis sample has a chain. The **parent** (half-life {{k_row.parent_half_life | decimals 0 | thousands}} hours) turns into a **daughter**, and that one (half-life {{k_row.daughter_half_life | decimals 0 | thousands}} hours) into a **stable** atom that stays as it is. The daughter is filled from above and empties below, like a bathtub with the tap on and the drain open."
   },
   {
    "type": "text",
    "text": "## Choose your atoms\n\nPredict first, then move the sliders.\n\n1. Make the parent slow and the daughter fast. What does the number of daughters do?\n2. Make the daughter slower than the parent. When do most of them exist now?\n3. Does the parent notice anything when you change the daughter?"
   },
   {
    "type": "sliders",
    "text": "**Parent atoms left after 60 hours:** {{sim.data.parent | time = last | decimals 0 | thousands}}, with your choices **{{sim.data.parent | time = last | choices | decimals 0 | thousands}}**\n\n**Most daughter atoms:** {{top_daughter.daughter | decimals 0 | thousands}}, with your choices **{{top_daughter.daughter | choices | decimals 0 | thousands}}**\n\n**That is after:** {{top_daughter.time | decimals 1 | thousands}} hours, with your choices **{{top_daughter.time | choices | decimals 1 | thousands}} hours**"
   },
   {
    "type": "chart",
    "step": "c_parent"
   },
   {
    "type": "chart",
    "step": "c_daughter"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe number of daughters is highest when as many are made as decay. With a slow parent and a fast daughter that balance lasts: the daughter stays just ahead of nothing, and is refilled all the time. That is called **secular equilibrium**."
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
    "text": "## Work it out yourself\n\n1. **By hand:** which part is left after 30 hours, with a half-life of 10? *(1 ÷ 8.)*\n2. **Do it:** throw a hundred dice and take away the sixes. Repeat, and plot what is left. What is the half-life in throws? *(About 3.8.)*\n3. **By hand:** a bone has a quarter of its carbon-14 left. How old is it? *(11,460 years.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe model calculates with the average and not with chance. It also says nothing about the kind of radiation, and that matters a great deal for how dangerous a substance is."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Rutherford, E., & Soddy, F. (1903). Radioactive change. *Philosophical Magazine*, 6(5), 576–591.\n- Bateman, H. (1910). Solution of a system of differential equations occurring in the theory of radioactive transformations. *Proceedings of the Cambridge Philosophical Society*, 15, 423–427.\n\n**The theory**\n\n- OpenStax College Physics, [Half-life and activity](https://openstax.org/books/college-physics-2e/pages/31-5-half-life-and-activity). With carbon dating.\n\n**Going further**\n\n- Krane, K. S. (1988). *Introductory Nuclear Physics*, chapter 6. Wiley."
   }
  ],
  "questions": [
   {
    "question": "Can you say when one atom will decay?",
    "answer": "No. You know only the chance. With a million atoms the chances add up to a smooth curve. With ten atoms you would see jumps."
   },
   {
    "question": "When is it all gone?",
    "answer": "After ten half-lives about one in a thousand is left. That is a common rule for when a sample is considered harmless, but it depends on how much there was."
   },
   {
    "question": "How do you tell the age of something with this?",
    "answer": "Living things keep taking in carbon-14 and stop when they die. Its half-life is about 5,730 years. If half is left, it is that old."
   }
  ],
  "tour": {
   "title": "Radioactive decay: half-life and a decay chain: a short tour",
   "steps": [
    {
     "title": "Radioactive decay: half-life and a decay chain",
     "text": "A radioactive parent decays into a daughter that decays in turn. The model shows the half-life, exponential decay and the build-up and fall of the daughter (Bateman's equations).\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Every nucleus has the same chance per unit of time to decay, so the number of decays is proportional to the number left: dN/dt = −λ·N, with λ = ln 2 / half-life. That gives N(t) = N₀·e^(−λt): after one half-life half is left, after two a quarter.",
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
     "ask": "Why does Parent nuclei [atoms] change like this?",
     "object": {
      "type": "chart",
      "variable": "parent"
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
     "text": "Try these:\n\n1. Check that half the parent is left after 10 hours and a quarter after 20.\n2. When does the daughter peak? Compare with t = ln(λp/λd)/(λp − λd).\n3. In the secular equilibrium scenario, compare the decays of parent and daughter."
    }
   ]
  }
 }
}
