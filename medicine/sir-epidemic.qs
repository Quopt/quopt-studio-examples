{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "sir-epidemic",
 "title": "SIR epidemic: Kermack and McKendrick",
 "version": 1,
 "field": "medicine",
 "description": "The classic epidemic model: susceptible people become infected, infected people recover. The epidemic peaks when too few susceptible people are left, and some people are never infected. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "infected"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Kermack, W. O., & McKendrick, A. G. (1927). A contribution to the mathematical theory of epidemics. Proceedings of the Royal Society A, 115(772), 700–721",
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
      "susceptible",
      "stock",
      "population - 1",
      "",
      "infection",
      "",
      "Population",
      "people",
      "Susceptible"
     ],
     [
      "infected",
      "stock",
      "1",
      "infection",
      "recovery",
      "",
      "Population",
      "people",
      "Infected and infectious"
     ],
     [
      "recovered",
      "stock",
      "0",
      "recovery",
      "",
      "",
      "Population",
      "people",
      "Recovered and immune"
     ],
     [
      "infection",
      "flow",
      "beta * susceptible * infected / population",
      "",
      "",
      "",
      "Population",
      "people/day",
      "New infections"
     ],
     [
      "recovery",
      "flow",
      "infected / infectious_days",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Recoveries"
     ],
     [
      "beta",
      "aux",
      "r0 / infectious_days",
      "",
      "",
      "",
      "Parameters",
      "1/day",
      "Transmission rate β = R₀·γ"
     ],
     [
      "effective_r",
      "aux",
      "r0 * susceptible / population",
      "",
      "",
      "",
      "Parameters",
      "",
      "Effective reproduction number R₀·S/N"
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
      "population",
      10000,
      "People in the town"
     ],
     [
      "r0",
      2.5,
      "Basic reproduction number"
     ],
     [
      "infectious_days",
      7,
      "Days a person is infectious (1/γ)"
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
  "mild": {
   "of": "constants",
   "title": "R₀ = 1.5",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "r0"
     },
     "column": "value",
     "value": 1.5,
     "was": 2.5
    }
   ]
  },
  "measles_like": {
   "of": "constants",
   "title": "R₀ = 12",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "r0"
     },
     "column": "value",
     "value": 12,
     "was": 2.5
    }
   ]
  }
 },
 "scenarios": {
  "mild": {
   "title": "R₀ = 1.5",
   "variants": [
    "mild"
   ]
  },
  "measles_like": {
   "title": "R₀ = 12",
   "variants": [
    "measles_like"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "sir-epidemic",
  "title": "SIR epidemic: Kermack and McKendrick",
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
     "stop": 180,
     "dt": 0.1,
     "save_every": 9
    }
   },
   {
    "id": "c_s",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Not had it yet",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "susceptible"
     ],
     "type": "line",
     "names": [
      {
       "column": "susceptible",
       "name": "Not had it yet"
      }
     ],
     "colours": [
      {
       "name": "susceptible",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People who have not had it yet, per day"
    }
   },
   {
    "id": "c_r",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People infected by one patient",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "effective_r"
     ],
     "type": "line",
     "names": [
      {
       "column": "effective_r",
       "name": "People infected by one patient"
      }
     ],
     "colours": [
      {
       "name": "effective_r",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "How many people one patient infects, per day"
    }
   },
   {
    "id": "c_i",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Ill at the same time",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "infected"
     ],
     "type": "area",
     "names": [
      {
       "column": "infected",
       "name": "Ill at the same time"
      }
     ],
     "colours": [
      {
       "name": "infected",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "People ill at the same time, per day"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The three groups",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "susceptible",
      "infected",
      "recovered"
     ],
     "type": "lines",
     "names": [
      {
       "column": "susceptible",
       "name": "Not had it yet"
      },
      {
       "column": "infected",
       "name": "Ill now"
      },
      {
       "column": "recovered",
       "name": "Had it"
      }
     ],
     "colours": [
      {
       "name": "susceptible",
       "colour": "blue"
      },
      {
       "name": "infected",
       "colour": "orange"
      },
      {
       "name": "recovered",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "People, per day"
    }
   },
   {
    "id": "last",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last day",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "last_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the constants",
    "inputs": {
     "left": "last.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "share_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Shares",
    "inputs": {
     "data": "last_k.data"
    },
    "params": {
     "name": "had",
     "expr": "recovered / population"
    }
   },
   {
    "id": "share",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Shares",
    "inputs": {
     "data": "share_1.data"
    },
    "params": {
     "name": "never",
     "expr": "susceptible / population"
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The top of the wave",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "infected",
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
    "title": "SIR epidemic",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "infected",
      "susceptible",
      "recovered",
      "effective_r"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Kermack and McKendrick (1927) split a population into Susceptible, Infected and Recovered. New infections are β·S·I/N, recoveries γ·I. The basic reproduction number R₀ = β/γ is the number of people one case infects in a fully susceptible population.\n\nAn epidemic grows only if R₀ > 1. It peaks when the susceptible share falls to 1/R₀, and it ends before everyone is infected: the final share infected solves z = 1 − e^(−R₀·z) (about 80 % for R₀ = 2). This is the base of every compartment model; the epidemic example with a behavioural response builds on it.\n\nReferences: Kermack, W. O., & McKendrick, A. G. (1927). A contribution to the mathematical theory of epidemics. Proceedings of the Royal Society A, 115(772), 700–721; Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 2; Vynnycky, E., & White, R. G. (2010). An Introduction to Infectious Disease Modelling. Oxford University Press, ch. 2–4\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Kermack and McKendrick (1927) split a population into Susceptible, Infected and Recovered. New infections are β·S·I/N, recoveries γ·I. The basic reproduction number R₀ = β/γ is the number of people one case infects in a fully susceptible population.\n\nAn epidemic grows only if R₀ > 1. It peaks when the susceptible share falls to 1/R₀, and it ends before everyone is infected: the final share infected solves z = 1 − e^(−R₀·z) (about 80 % for R₀ = 2). This is the base of every compartment model; the epidemic example with a behavioural response builds on it.",
  "references": [
   "Kermack, W. O., & McKendrick, A. G. (1927). A contribution to the mathematical theory of epidemics. Proceedings of the Royal Society A, 115(772), 700–721",
   "Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 2",
   "Vynnycky, E., & White, R. G. (2010). An Introduction to Infectious Disease Modelling. Oxford University Press, ch. 2–4"
  ],
  "exercises": [
   "At the peak, what is the effective reproduction number? Why exactly that value?",
   "What share of the town is never infected with R₀ = 2.5? Compare with z = 1 − e^(−R₀·z).",
   "Set R₀ to 0.9. What happens, and why?"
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
    "id": "r0",
    "label": "People one patient infects at the start (R₀)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "r0"
     },
     "column": "value"
    },
    "min": 0.8,
    "max": 15,
    "step": 0.1,
    "unit": "",
    "note": "Flu about 1.3, the first COVID-19 virus about 2.5 to 3, measles 12 to 18. Keeping your distance lowers it."
   },
   {
    "id": "infectious_days",
    "label": "Days a patient is infectious",
    "cell": {
     "data": "constants",
     "row": {
      "name": "infectious_days"
     },
     "column": "value"
    },
    "min": 2,
    "max": 21,
    "step": 1,
    "unit": "days",
    "note": "Staying at home when you are ill shortens this, but lowers R₀ as well. Set that yourself."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why an epidemic ends by itself\n\n*This example was made with AI. It is for educational purposes only.*\n\nOne infected person walks into a town of {{k_row.population | decimals 0 | thousands}} people. On day {{top.time | decimals 0 | thousands}} there are {{top.infected | decimals 0 | thousands}} ill at the same time. Then it goes down, although nobody did anything. And {{share.never | percent | decimals 0 | thousands}} never got it. Why does it stop before everybody has had it?\n\n**What you learn here:** what the reproduction number R₀ is, why an epidemic has a peak, and what flattening the curve does."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEveryone is in one of three groups: **S** (can still get it), **I** (ill and infectious) and **R** (had it, and now immune). That gives the model its name: SIR.\n\n- **New infections** come from contacts between S and I. If half the town is immune, half the contacts lead nowhere.\n- **Recovery** takes {{k_row.infectious_days | decimals 0 | thousands}} days on average.\n\n**R₀** is the number of people one patient infects when nobody is immune yet. Here it is {{k_row.r0 | decimals 1 | thousands}}. As more people have had it, the number falls. When it passes below **1**, each patient infects less than one other. The wave turns there."
   },
   {
    "type": "text",
    "text": "## Fight the epidemic\n\nPredict first, then move the sliders.\n\n1. Lower R₀ from 2.5 to 1.5. What happens to the top, to the day of the top, and to the number who ever get it?\n2. Set R₀ to 0.9. Is there still an epidemic?\n3. Set R₀ to 15, as with measles. Is anyone spared now?"
   },
   {
    "type": "sliders",
    "text": "**Most people ill at the same time:** {{top.infected | decimals 0 | thousands}}, with your choices **{{top.infected | choices | decimals 0 | thousands}}**\n\n**On day:** {{top.time | decimals 0 | thousands}}, with your choices **{{top.time | choices | decimals 0 | thousands}}**\n\n**Had it after 180 days:** {{share.had | percent | decimals 0 | thousands}}, with your choices **{{share.had | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "chart",
    "step": "c_r"
   },
   {
    "type": "chart",
    "step": "c_s"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nLowering R₀ works in three ways: the top is lower, it comes later, and fewer people get ill in total. Hospitals mostly care about the first. That is what 'flattening the curve' means.\n\nThe wave turns when a share of **1 − 1 ÷ R₀** has had it. After that the epidemic still runs on for a while, because there are many patients at that moment."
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
    "text": "## Work it out yourself\n\n1. **By hand:** at which share immune does the wave turn, with R₀ = 2.5? *(1 − 1 ÷ 2.5 = 60%.)*\n2. **By hand:** the share z that has had it in the end satisfies z = 1 − e^(−R₀ × z). Try z = 0.89 with R₀ = 2.5. *(1 − e^(−2.23) = 0.89.)*\n3. **Do it:** play it in class. One person is infected and taps two others each round. Stop tapping when you were tapped for the second time. How long does it last?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEveryone meets everyone here, with the same chance. Real people have families, schools and work. The model has no chance in it: with one patient an outbreak often dies out by luck."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Kermack, W. O., & McKendrick, A. G. (1927). A contribution to the mathematical theory of epidemics. *Proceedings of the Royal Society A*, 115(772), 700–721.\n\n**The theory**\n\n- Weiss, H. and others, [The SIR model of an epidemic](https://arxiv.org/pdf/2104.12029). With the derivation of the formulas.\n- MacTutor, [Contributions to the mathematical theory of epidemics](https://mathshistory.st-andrews.ac.uk/Extras/Epidemic_theory/). About the original articles.\n\n**Going further**\n\n- [Modeling the COVID-19 pandemic: a primer and overview of mathematical epidemiology](https://arxiv.org/pdf/2104.08118).\n- Anderson, R. M., & May, R. M. (1991). *Infectious Diseases of Humans*. Oxford University Press."
   }
  ],
  "questions": [
   {
    "question": "Is the epidemic over for good then?",
    "answer": "Only if immunity lasts and nobody is born or moves in. Otherwise the group that can get it grows again, and with it the chance of a new wave. The example on vaccination shows that."
   },
   {
    "question": "Does R₀ belong to the virus?",
    "answer": "Not only. It also depends on how people live: how full the houses are, how many contacts they have. The same virus has a different R₀ in a city and in a village."
   },
   {
    "question": "What about COVID-19?",
    "answer": "Models such as this one were the starting point, with many more groups: by age, with a time in which you are infected but not yet infectious, and with people who change their behaviour."
   }
  ],
  "tour": {
   "title": "SIR epidemic: Kermack and McKendrick: a short tour",
   "steps": [
    {
     "title": "SIR epidemic: Kermack and McKendrick",
     "text": "The classic epidemic model: susceptible people become infected, infected people recover. The epidemic peaks when too few susceptible people are left, and some people are never infected.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Kermack and McKendrick (1927) split a population into Susceptible, Infected and Recovered. New infections are β·S·I/N, recoveries γ·I. The basic reproduction number R₀ = β/γ is the number of people one case infects in a fully susceptible population.",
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
     "ask": "Why does Infected and infectious [people] change like this?",
     "object": {
      "type": "chart",
      "variable": "infected"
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
     "text": "Try these:\n\n1. At the peak, what is the effective reproduction number? Why exactly that value?\n2. What share of the town is never infected with R₀ = 2.5? Compare with z = 1 − e^(−R₀·z).\n3. Set R₀ to 0.9. What happens, and why?"
    }
   ]
  }
 }
}
