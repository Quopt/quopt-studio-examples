{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "project-risk",
 "title": "Project risk: will we finish on time?",
 "version": 1,
 "field": "business",
 "description": "A software project has five tasks on two paths. Each task's duration is uncertain (optimistic, likely, pessimistic). The Monte Carlo step runs the plan 500 times and gives the chance to finish within 40 weeks. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "finish"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for research and development program evaluation. Operations Research, 7(5), 646–669",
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
      "weeks_planned",
      "stock",
      "0",
      "plan",
      "",
      "",
      "Plan",
      "weeks",
      "Helper: one run is one plan"
     ],
     [
      "plan",
      "flow",
      "1",
      "",
      "",
      "",
      "Plan",
      "weeks",
      "One plan per run"
     ],
     [
      "path_build",
      "aux",
      "design + build + test",
      "",
      "",
      "",
      "Paths",
      "weeks",
      "Design, build, test"
     ],
     [
      "path_infra",
      "aux",
      "design + infrastructure + test",
      "",
      "",
      "",
      "Paths",
      "weeks",
      "Design, infrastructure, test"
     ],
     [
      "finish",
      "aux",
      "MAX(path_build, path_infra) + rollout",
      "",
      "",
      "",
      "Paths",
      "weeks",
      "Project finish: the slowest path plus roll-out"
     ],
     [
      "late",
      "aux",
      "IF finish > deadline THEN 1 ELSE 0",
      "",
      "",
      "",
      "Paths",
      "",
      "1 when the project misses the deadline"
     ],
     [
      "likely_finish",
      "aux",
      "MAX(6 + 16 + 6, 6 + 15 + 6) + 3",
      "",
      "",
      "",
      "Paths",
      "weeks",
      "Finish with the most likely durations"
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
      "design",
      6,
      "Design (weeks; 4, 6, 10)"
     ],
     [
      "build",
      16,
      "Build (weeks; 12, 16, 26)"
     ],
     [
      "infrastructure",
      15,
      "Infrastructure (weeks; 10, 15, 24)"
     ],
     [
      "test",
      6,
      "Test (weeks; 4, 6, 10)"
     ],
     [
      "rollout",
      3,
      "Roll-out (weeks; 2, 3, 6)"
     ],
     [
      "deadline",
      40,
      "Deadline (weeks)"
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
  },
  "choices": {
   "title": "Your choices",
   "description": "The promise and what you do about it.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "promised",
      40
     ],
     [
      "build_less",
      0
     ],
     [
      "infra_less",
      0
     ],
     [
      "test_less",
      0
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "weeks": {
   "title": "Weeks",
   "description": "The weeks in which the project can be finished.",
   "embedded": {
    "columns": [
     "week"
    ],
    "rows": [
     [
      20
     ],
     [
      21
     ],
     [
      22
     ],
     [
      23
     ],
     [
      24
     ],
     [
      25
     ],
     [
      26
     ],
     [
      27
     ],
     [
      28
     ],
     [
      29
     ],
     [
      30
     ],
     [
      31
     ],
     [
      32
     ],
     [
      33
     ],
     [
      34
     ],
     [
      35
     ],
     [
      36
     ],
     [
      37
     ],
     [
      38
     ],
     [
      39
     ],
     [
      40
     ],
     [
      41
     ],
     [
      42
     ],
     [
      43
     ],
     [
      44
     ],
     [
      45
     ],
     [
      46
     ],
     [
      47
     ],
     [
      48
     ],
     [
      49
     ],
     [
      50
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "project-risk",
  "title": "Project risk: will we finish on time?",
  "steps": [
   {
    "id": "weeks",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Weeks",
    "params": {
     "data": "weeks"
    }
   },
   {
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices, in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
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
     "stop": 1,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "One plan with the most likely durations",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "finish",
      "late"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "500 plans with uncertain durations",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "design",
       "distribution": "triangular",
       "min": 4,
       "mode": 6,
       "max": 10
      },
      {
       "name": "build",
       "distribution": "triangular",
       "min": 12,
       "mode": 16,
       "max": 26
      },
      {
       "name": "infrastructure",
       "distribution": "triangular",
       "min": 10,
       "mode": 15,
       "max": 24
      },
      {
       "name": "test",
       "distribution": "triangular",
       "min": 4,
       "mode": 6,
       "max": 10
      },
      {
       "name": "rollout",
       "distribution": "triangular",
       "min": 2,
       "mode": 3,
       "max": 6
      }
     ],
     "runs": 500,
     "sampling": "latin_hypercube",
     "seed": 1,
     "outputs": [
      "finish",
      "late"
     ],
     "confidence": 0.95
    }
   },
   {
    "id": "drivers",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "What drives the finish",
    "inputs": {
     "data": "mc.sensitivity"
    },
    "params": {
     "where": [
      {
       "column": "variable",
       "op": "==",
       "value": "finish"
      }
     ]
    }
   },
   {
    "id": "c_drive",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Link with the finish",
    "inputs": {
     "data": "drivers.data"
    },
    "params": {
     "x": "constant",
     "primary": [
      "spearman_r"
     ],
     "type": "bar",
     "names": [
      {
       "column": "spearman_r",
       "name": "Link with the finish"
      }
     ],
     "colours": [
      {
       "name": "spearman_r",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "How strongly each task decides the finish (0 = not, 1 = completely)"
    }
   },
   {
    "id": "draws",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every run with your choices",
    "inputs": {
     "left": "mc.draws",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "runs_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How every run ends",
    "inputs": {
     "data": "draws.data"
    },
    "params": {
     "name": "build_path",
     "expr": "design + build * (1 - build_less / 100) + test * (1 - test_less / 100)"
    }
   },
   {
    "id": "runs_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How every run ends",
    "inputs": {
     "data": "runs_1.data"
    },
    "params": {
     "name": "infra_path",
     "expr": "design + infrastructure * (1 - infra_less / 100) + test * (1 - test_less / 100)"
    }
   },
   {
    "id": "runs_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How every run ends",
    "inputs": {
     "data": "runs_2.data"
    },
    "params": {
     "name": "finish",
     "expr": "max(build_path, infra_path) + rollout"
    }
   },
   {
    "id": "runs_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How every run ends",
    "inputs": {
     "data": "runs_3.data"
    },
    "params": {
     "name": "late",
     "expr": "1 if finish > promised else 0"
    }
   },
   {
    "id": "runs_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How every run ends",
    "inputs": {
     "data": "runs_4.data"
    },
    "params": {
     "name": "in_time",
     "expr": "1 if finish <= 31 else 0"
    }
   },
   {
    "id": "runs_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How every run ends",
    "inputs": {
     "data": "runs_5.data"
    },
    "params": {
     "name": "by_infra",
     "expr": "1 if infra_path > build_path else 0"
    }
   },
   {
    "id": "runs",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How every run ends",
    "inputs": {
     "data": "runs_6.data"
    },
    "params": {
     "name": "week",
     "expr": "floor(finish)"
    }
   },
   {
    "id": "runs_one",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "To count",
    "inputs": {
     "data": "runs.data"
    },
    "params": {
     "name": "one",
     "expr": "1"
    }
   },
   {
    "id": "counted",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Runs per week",
    "inputs": {
     "data": "runs_one.data"
    },
    "params": {
     "group_by": [
      "week"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "one",
       "name": "n"
      }
     ]
    }
   },
   {
    "id": "hist_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every week, also without runs",
    "inputs": {
     "left": "weeks.data",
     "right": "counted.data"
    },
    "params": {
     "on": [
      "week"
     ],
     "how": "left"
    }
   },
   {
    "id": "hist_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Share of the runs",
    "inputs": {
     "data": "hist_j.data"
    },
    "params": {
     "name": "pct",
     "expr": "coalesce(n, 0) / 5"
    }
   },
   {
    "id": "hist",
    "module": "data.window",
    "version": "1.0.0",
    "title": "Added up",
    "inputs": {
     "data": "hist_n.data"
    },
    "params": {
     "order_by": "week",
     "column": "pct",
     "function": "running_total",
     "into": "done"
    }
   },
   {
    "id": "c_done",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Finished, %",
    "inputs": {
     "data": "hist.data"
    },
    "params": {
     "x": "week",
     "primary": [
      "done"
     ],
     "type": "line",
     "names": [
      {
       "column": "done",
       "name": "Finished, %"
      }
     ],
     "colours": [
      {
       "name": "done",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Chance that it is finished by the end of the week, %"
    }
   },
   {
    "id": "c_hist",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Share of the runs, %",
    "inputs": {
     "data": "hist.data"
    },
    "params": {
     "x": "week",
     "primary": [
      "pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "pct",
       "name": "Share of the runs, %"
      }
     ],
     "colours": [
      {
       "name": "pct",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "In which week the project is finished, % of 500 runs"
    }
   },
   {
    "id": "order",
    "module": "data.rank",
    "version": "1.0.0",
    "title": "From early to late",
    "inputs": {
     "data": "runs.data"
    },
    "params": {
     "column": "finish",
     "ties": "first",
     "into": "place"
    }
   },
   {
    "id": "nine",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Nine out of ten are finished",
    "inputs": {
     "data": "order.data"
    },
    "params": {
     "where": [
      {
       "column": "place",
       "op": "==",
       "value": 450
      }
     ]
    }
   },
   {
    "id": "sum",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "All runs together",
    "inputs": {
     "data": "runs.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "finish",
       "name": "mean"
      },
      {
       "fn": "mean",
       "column": "late",
       "name": "late"
      },
      {
       "fn": "mean",
       "column": "in_time",
       "name": "in_time"
      },
      {
       "fn": "mean",
       "column": "by_infra",
       "name": "by_infra"
      }
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "PERT (Malcolm et al. 1959) gave every task three estimates and used the critical path, the longest chain of dependent tasks, to plan. Adding up the most likely durations underestimates the project: uncertainty on parallel paths makes the finish later on average, because the project waits for whichever path is slowest (merge bias).\n\nMonte Carlo simulation draws every duration from a triangular distribution and computes the finish each time. The result is a distribution of finish dates and the chance to meet a deadline. The sensitivity output shows which task drives the risk.\n\nReferences: Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for research and development program evaluation. Operations Research, 7(5), 646–669; Vose, D. (2008). Risk Analysis: A Quantitative Guide (3rd ed.), ch. 19. Wiley; Project Management Institute (2021). A Guide to the Project Management Body of Knowledge (7th ed.)\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "PERT (Malcolm et al. 1959) gave every task three estimates and used the critical path, the longest chain of dependent tasks, to plan. Adding up the most likely durations underestimates the project: uncertainty on parallel paths makes the finish later on average, because the project waits for whichever path is slowest (merge bias).\n\nMonte Carlo simulation draws every duration from a triangular distribution and computes the finish each time. The result is a distribution of finish dates and the chance to meet a deadline. The sensitivity output shows which task drives the risk.",
  "references": [
   "Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for research and development program evaluation. Operations Research, 7(5), 646–669",
   "Vose, D. (2008). Risk Analysis: A Quantitative Guide (3rd ed.), ch. 19. Wiley",
   "Project Management Institute (2021). A Guide to the Project Management Body of Knowledge (7th ed.)"
  ],
  "exercises": [
   "The most likely durations give 31 weeks. What is the mean finish in the simulation, and why is it later?",
   "What is the chance of missing the 40-week deadline?",
   "Which task matters most for the finish (sensitivity)? Where would you add people?"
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
    "id": "promised",
    "label": "Promised week",
    "cell": {
     "data": "choices",
     "row": {
      "name": "promised"
     },
     "column": "value"
    },
    "min": 28,
    "max": 50,
    "step": 1,
    "unit": "",
    "note": "Start value 40."
   },
   {
    "id": "build_less",
    "label": "Make building shorter",
    "cell": {
     "data": "choices",
     "row": {
      "name": "build_less"
     },
     "column": "value"
    },
    "min": 0,
    "max": 50,
    "step": 5,
    "unit": "%",
    "note": "For example with an extra team."
   },
   {
    "id": "infra_less",
    "label": "Make infrastructure shorter",
    "cell": {
     "data": "choices",
     "row": {
      "name": "infra_less"
     },
     "column": "value"
    },
    "min": 0,
    "max": 50,
    "step": 5,
    "unit": "%",
    "note": ""
   },
   {
    "id": "test_less",
    "label": "Make testing shorter",
    "cell": {
     "data": "choices",
     "row": {
      "name": "test_less"
     },
     "column": "value"
    },
    "min": 0,
    "max": 50,
    "step": 5,
    "unit": "%",
    "note": "Tempting when it gets late."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why projects are always late\n\n*This example was made with AI. It is for educational purposes only.*\n\nFive tasks. For each one the team gives an honest estimate, and together that makes {{sim.data.likely_finish | time = last | decimals 0 | thousands}} weeks. The computer then runs the project 500 times, with bad luck and good luck. Only in {{sum.in_time | percent | decimals 0 | thousands}} of the cases it is finished within those {{sim.data.likely_finish | time = last | decimals 0 | thousands}} weeks. Yet nobody lied.\n\n**What you learn here:** why adding up the most likely times goes wrong, and how you make a promise that you can keep."
   },
   {
    "type": "chart",
    "step": "c_hist"
   },
   {
    "type": "chart",
    "step": "c_done"
   },
   {
    "type": "text",
    "text": "The hill is not around week 31 but around week 36. And the chance of being ready rises slowly: between a promise you will probably not keep and one you almost surely will are ten weeks."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach task has three times: if all goes well, the most likely, and if it goes badly. Building for instance: 12, 16 or 26 weeks. Notice that bad luck is further away than good luck. The computer draws a time for each task, 500 times.\n\nTwo things make it later than you would think:\n\n1. **Bad luck is larger than good luck.** The average of building is not 16 but 18 weeks.\n2. **Waiting for the slowest.** Building and infrastructure go on at the same time, and testing can only begin when both are finished. If one is early, that is of no use. In {{sum.by_infra | percent | decimals 0 | thousands}} of the runs infrastructure is the slowest, although it normally takes less time."
   },
   {
    "type": "text",
    "text": "## Make a promise\n\nPredict first, then move the sliders.\n\n1. Promise week 31, the sum of the most likely times. How often are you late?\n2. Which week do you have to promise in order to be in time nine times out of ten?\n3. Make building 30% shorter. How much earlier are you on average? Why less than the five weeks you saved?\n4. Then make infrastructure 30% shorter as well."
   },
   {
    "type": "sliders",
    "text": "**Finished on average in week:** {{sum.mean | decimals 1 | thousands}}, with your choices **{{sum.mean | choices | decimals 1 | thousands}}**\n\n**Too late, with your promise:** {{sum.late | percent | decimals 0 | thousands}}, with your choices **{{sum.late | choices | percent | decimals 0 | thousands}}**\n\n**In time 9 times out of 10 if you promise week:** {{nine.finish | decimals 0 | thousands}}, with your choices **{{nine.finish | choices | decimals 0 | thousands}}**\n\n**Infrastructure is what you wait for in:** {{sum.by_infra | percent | decimals 0 | thousands}} of the runs, with your choices **{{sum.by_infra | choices | percent | decimals 0 | thousands}} of the runs**"
   },
   {
    "type": "chart",
    "step": "c_done"
   },
   {
    "type": "chart",
    "step": "c_hist"
   },
   {
    "type": "chart",
    "step": "c_drive"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA project is late because the plan was one number. Give a chance with it: 'week 40, and we are 90% sure'. And speeding up one task moves the problem to the task next to it."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the average of a triangle is (lowest + most likely + highest) ÷ 3. Work it out for building. *((12 + 16 + 26) ÷ 3 = 18.)*\n2. **By hand:** two tasks run at the same time, each with a 50% chance of being ready in time. What is the chance that both are? *(25%.)*\n3. **Do it:** write down how long your homework will take tonight. Time it. Do this for a week and work out your own factor."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nBad luck in one task says nothing about the next here. In reality it comes together: if the design was hard, building will be hard too. Then the spread is still larger. All numbers are invented."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for research and development program evaluation. *Operations Research*, 7(5), 646–669.\n- Buehler, R., Griffin, D., & Ross, M. (1994). Exploring the \"planning fallacy\". *Journal of Personality and Social Psychology*, 67(3), 366–381.\n\n**The theory**\n\n- U.S. Government Accountability Office, [Merge bias and schedule underestimation](https://gaoinnovations.gov/schedule-guide/merge-bias-and-schedule-underestimation.html).\n\n**Going further**\n\n- Hulett, D. T. [Project schedule risk analysis: Monte Carlo simulation or PERT?](https://www.pmi.org/learning/library/project-schedule-risk-analysis-simulation-4620). Project Management Institute."
   }
  ],
  "questions": [
   {
    "question": "Are people not simply too optimistic?",
    "answer": "That as well. Daniel Kahneman and Amos Tversky called it the planning fallacy: we imagine how it will go if all goes well. Students thought they would need 34 days for their thesis; on average it took 55. Even their 'worst case' was too optimistic."
   },
   {
    "question": "What helps?",
    "answer": "Look at how long similar projects took, not at your own plan. The Sydney Opera House was to cost 4 years and took 14."
   },
   {
    "question": "Can you not just add some time to each task?",
    "answer": "Then the work will fill the time: that is Parkinson's law. It is better to keep one buffer for the whole project, at the end."
   }
  ],
  "tour": {
   "title": "Project risk: will we finish on time?: a short tour",
   "steps": [
    {
     "title": "Project risk: will we finish on time?",
     "text": "A software project has five tasks on two paths. Each task's duration is uncertain (optimistic, likely, pessimistic). The Monte Carlo step runs the plan 500 times and gives the chance to finish within 40 weeks.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "PERT (Malcolm et al. 1959) gave every task three estimates and used the critical path, the longest chain of dependent tasks, to plan. Adding up the most likely durations underestimates the project: uncertainty on parallel paths makes the finish later on average, because the project waits for whichever path is slowest (merge bias).",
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
     "ask": "Why does Project finish: the slowest path plus roll-out [weeks] change like this?",
     "object": {
      "type": "chart",
      "variable": "finish"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. The most likely durations give 31 weeks. What is the mean finish in the simulation, and why is it later?\n2. What is the chance of missing the 40-week deadline?\n3. Which task matters most for the finish (sensitivity)? Where would you add people?"
    }
   ]
  }
 }
}
