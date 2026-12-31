{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "clinic-des",
 "title": "Walk-in clinic, one day (discrete events)",
 "version": 2,
 "assistant": {
  "main_variable": "doctor_queue"
 },
 "data": {
  "sources": {
   "title": "Arrivals",
   "description": "Where patients come from (ADR-0034): the time between two arrivals.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "process",
     "interarrival",
     "first",
     "limit",
     "doc"
    ],
    "rows": [
     [
      "patient",
      "exp(4)",
      0,
      null,
      "Walk-in patients, on average one every 4 minutes"
     ]
    ]
   }
  },
  "resources": {
   "title": "Resources",
   "description": "Staff and desks with their capacity.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "capacity",
     "doc"
    ],
    "rows": [
     [
      "desk",
      1,
      "Reception desk"
     ],
     [
      "doctor",
      3,
      "Doctors on duty"
     ],
     [
      "nurse",
      1,
      "Nurse for minor complaints"
     ]
    ]
   }
  },
  "processes": {
   "title": "Patient route",
   "description": "The script every patient follows, one row per step.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "process",
     "step",
     "action",
     "resource",
     "amount",
     "duration",
     "next",
     "probability",
     "doc"
    ],
    "rows": [
     [
      "patient",
      "check_in",
      "seize",
      "desk",
      1,
      null,
      null,
      null,
      "Wait for the reception desk"
     ],
     [
      "patient",
      "register",
      "hold",
      null,
      null,
      "uniform(1, 3)",
      null,
      null,
      "Registration takes 1 to 3 minutes"
     ],
     [
      "patient",
      "leave_desk",
      "release",
      "desk",
      1,
      null,
      null,
      null,
      "Free the desk"
     ],
     [
      "patient",
      "triage",
      "branch",
      null,
      null,
      null,
      "see_nurse",
      0.3,
      "3 in 10 patients only need the nurse"
     ],
     [
      "patient",
      "wait_doctor",
      "seize",
      "doctor",
      1,
      null,
      null,
      null,
      "Wait for a doctor"
     ],
     [
      "patient",
      "consult",
      "hold",
      null,
      null,
      "tri(6, 10, 20)",
      null,
      null,
      "A consultation takes 6 to 20 minutes, mostly about 10"
     ],
     [
      "patient",
      "leave_doctor",
      "release",
      "doctor",
      1,
      null,
      null,
      null,
      "Free the doctor"
     ],
     [
      "patient",
      "done",
      "leave",
      null,
      null,
      null,
      null,
      null,
      "Go home"
     ],
     [
      "patient",
      "see_nurse",
      "seize",
      "nurse",
      1,
      null,
      null,
      null,
      "Wait for the nurse"
     ],
     [
      "patient",
      "treat",
      "hold",
      null,
      null,
      "exp(8)",
      null,
      null,
      "Treatment by the nurse, on average 8 minutes"
     ],
     [
      "patient",
      "leave_nurse",
      "release",
      "nurse",
      1,
      null,
      null,
      null,
      "Free the nurse"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "How busy it is and who goes to the nurse.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "gap",
      4
     ],
     [
      "to_nurse",
      30
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "names": {
   "title": "Names",
   "description": "Names for the charts.",
   "embedded": {
    "columns": [
     "name",
     "who"
    ],
    "rows": [
     [
      "doctor",
      "Doctors"
     ],
     [
      "nurse",
      "Nurse"
     ],
     [
      "desk",
      "Desk"
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "one_doctor_ill": {
   "of": "resources",
   "title": "One doctor is ill",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "doctor"
     },
     "column": "capacity",
     "value": 2,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "short_staffed": {
   "title": "one doctor ill",
   "variants": [
    "one_doctor_ill"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "clinic",
  "title": "Walk-in clinic, 8 hours",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "sources"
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
    "id": "src_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Patients with your choices: the choices next to it",
    "inputs": {
     "left": "src.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "src_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Patients with your choices",
    "inputs": {
     "data": "src_ready_c.data"
    },
    "params": {
     "name": "interarrival",
     "expr": "concat('exp(', gap, ')')"
    }
   },
   {
    "id": "src_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Patients with your choices",
    "inputs": {
     "data": "src_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "process"
      },
      {
       "column": "interarrival"
      },
      {
       "column": "first"
      },
      {
       "column": "limit"
      },
      {
       "column": "doc"
      }
     ]
    }
   },
   {
    "id": "res",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "resources"
    }
   },
   {
    "id": "proc",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "processes"
    }
   },
   {
    "id": "proc_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "To the nurse, with your choices: the choices next to it",
    "inputs": {
     "left": "proc.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "proc_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "To the nurse, with your choices",
    "inputs": {
     "data": "proc_ready_c.data"
    },
    "params": {
     "name": "probability",
     "expr": "to_nurse / 100 if step == 'triage' else probability"
    }
   },
   {
    "id": "proc_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "To the nurse, with your choices",
    "inputs": {
     "data": "proc_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "process"
      },
      {
       "column": "step"
      },
      {
       "column": "action"
      },
      {
       "column": "resource"
      },
      {
       "column": "amount"
      },
      {
       "column": "duration"
      },
      {
       "column": "next"
      },
      {
       "column": "probability"
      },
      {
       "column": "doc"
      }
     ]
    }
   },
   {
    "id": "des",
    "module": "sim.discrete_event",
    "version": "1.0.0",
    "inputs": {
     "sources": "src_ready.data",
     "resources": "res.data",
     "processes": "proc_ready.data"
    },
    "params": {
     "stop": 480,
     "warmup": 0,
     "seed": 7,
     "save_every": 5,
     "entity": "patients",
     "time_unit": "minute"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "des.timeline",
     "labels": "des.labels"
    },
    "params": {
     "x": "time",
     "primary": [
      "in_system",
      "doctor_queue",
      "nurse_queue",
      "doctor_busy"
     ],
     "title": "Patients and queues over the day"
    }
   },
   {
    "id": "c_day",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The waiting room",
    "inputs": {
     "data": "des.timeline"
    },
    "params": {
     "x": "time",
     "primary": [
      "doctor_queue",
      "nurse_queue"
     ],
     "type": "lines",
     "names": [
      {
       "column": "doctor_queue",
       "name": "For the doctor"
      },
      {
       "column": "nurse_queue",
       "name": "For the nurse"
      }
     ],
     "colours": [
      {
       "name": "doctor_queue",
       "colour": "blue"
      },
      {
       "name": "nurse_queue",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "People waiting during one day, by the minute since opening"
    }
   },
   {
    "id": "days",
    "module": "sim.replications",
    "version": "1.0.0",
    "title": "20 days: waiting time with a 95 % interval",
    "inputs": {
     "model": "des.summary"
    },
    "params": {
     "replications": 20,
     "seed": 1,
     "outputs": [
      "mean_wait",
      "utilisation"
     ],
     "confidence": 0.95,
     "precision": 0.1
    }
   },
   {
    "id": "each_day",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The wait of every day",
    "inputs": {
     "data": "days.runs"
    },
    "params": {
     "where": [
      {
       "column": "variable",
       "op": "==",
       "value": "mean_wait"
      },
      {
       "column": "kind",
       "op": "==",
       "value": "process"
      }
     ]
    }
   },
   {
    "id": "c_days",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Average wait on that day, minutes",
    "inputs": {
     "data": "each_day.data"
    },
    "params": {
     "x": "replication",
     "primary": [
      "value"
     ],
     "type": "column",
     "names": [
      {
       "column": "value",
       "name": "Average wait on that day, minutes"
      }
     ],
     "colours": [
      {
       "name": "value",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Twenty days with exactly the same rules: average wait per patient, minutes"
    }
   },
   {
    "id": "busy",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "How busy, over twenty days",
    "inputs": {
     "data": "days.summary"
    },
    "params": {
     "where": [
      {
       "column": "variable",
       "op": "==",
       "value": "utilisation"
      },
      {
       "column": "kind",
       "op": "==",
       "value": "resource"
      }
     ]
    }
   },
   {
    "id": "names",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Names for the charts",
    "params": {
     "data": "names"
    }
   },
   {
    "id": "busy_n",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With a name",
    "inputs": {
     "left": "names.data",
     "right": "busy.data"
    },
    "params": {
     "on": [
      "name"
     ]
    }
   },
   {
    "id": "busy_p",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "busy_n.data"
    },
    "params": {
     "name": "percent",
     "expr": "100 * mean"
    }
   },
   {
    "id": "c_busy",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Busy, % of the time",
    "inputs": {
     "data": "busy_p.data"
    },
    "params": {
     "x": "who",
     "primary": [
      "percent"
     ],
     "type": "column",
     "names": [
      {
       "column": "percent",
       "name": "Busy, % of the time"
      }
     ],
     "colours": [
      {
       "name": "percent",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "How busy they are, % of the time"
    }
   },
   {
    "id": "waits",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Average wait over twenty days",
    "inputs": {
     "data": "days.summary"
    },
    "params": {
     "where": [
      {
       "column": "variable",
       "op": "==",
       "value": "mean_wait"
      },
      {
       "column": "kind",
       "op": "==",
       "value": "resource"
      }
     ]
    }
   },
   {
    "id": "waits_n",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With a name",
    "inputs": {
     "left": "names.data",
     "right": "waits.data"
    },
    "params": {
     "on": [
      "name"
     ]
    }
   },
   {
    "id": "c_wait",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Average wait, minutes",
    "inputs": {
     "data": "waits_n.data"
    },
    "params": {
     "x": "who",
     "primary": [
      "mean"
     ],
     "type": "column",
     "names": [
      {
       "column": "mean",
       "name": "Average wait, minutes"
      }
     ],
     "colours": [
      {
       "name": "mean",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Average wait, minutes, over twenty days"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A small textbook-style queueing model of a walk-in clinic, written for Quopt Studio as the first model on the discrete event step (ROADMAP 7j). The numbers are illustrative, not measured at any clinic. Time unit: minutes."
 },
 "description": "A walk-in clinic, one day, patient by patient. Who has to wait, for whom, and what helps more: another doctor or another nurse? This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "doctor",
    "label": "Doctors",
    "cell": {
     "data": "resources",
     "row": {
      "name": "doctor"
     },
     "column": "capacity"
    },
    "min": 2,
    "max": 6,
    "step": 1,
    "unit": "",
    "note": "Start value 3."
   },
   {
    "id": "nurse",
    "label": "Nurses",
    "cell": {
     "data": "resources",
     "row": {
      "name": "nurse"
     },
     "column": "capacity"
    },
    "min": 1,
    "max": 4,
    "step": 1,
    "unit": "",
    "note": "Start value 1."
   },
   {
    "id": "gap",
    "label": "Minutes between two patients",
    "cell": {
     "data": "choices",
     "row": {
      "name": "gap"
     },
     "column": "value"
    },
    "min": 2.5,
    "max": 8,
    "step": 0.1,
    "unit": "minutes",
    "note": "Start value 4. Lower is busier."
   },
   {
    "id": "to_nurse",
    "label": "Patients who need only the nurse",
    "cell": {
     "data": "choices",
     "row": {
      "name": "to_nurse"
     },
     "column": "value"
    },
    "min": 0,
    "max": 60,
    "step": 1,
    "unit": "%",
    "note": "Start value 30."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# A day in the waiting room\n\n*This example was made with AI. It is for educational purposes only.*\n\nPeople walk into the clinic without an appointment, on average one every {{choice_row.gap | decimals 0 | thousands}} minutes. There are three doctors and one nurse. The doctors are busy only two thirds of the time. And yet patients wait. For whom do they wait longest? Not for the doctor.\n\n**What you learn here:** how to find the bottleneck in a chain, and why one day tells you very little."
   },
   {
    "type": "chart",
    "step": "c_day"
   },
   {
    "type": "text",
    "text": "One day. There is no plan behind the peaks: by chance a few people came close together, or a consultation took long."
   },
   {
    "type": "chart",
    "step": "c_days"
   },
   {
    "type": "text",
    "text": "And this is the same clinic on twenty days. Nothing in the rules is different. Still one day has two or three times as much waiting as another."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe computer follows every patient, moment by moment:\n\n1. **Desk:** wait your turn, then 1 to 3 minutes to register.\n2. **Sorting:** {{choice_row.to_nurse | decimals 0 | thousands}}% need only the nurse. The others go to a doctor.\n3. **Doctor:** 6 to 20 minutes, mostly about 10. **Nurse:** on average 8, but sometimes much longer.\n4. Go home.\n\nEvery arrival and every duration is drawn by lot. This is called **discrete event simulation**: the clock jumps from one event to the next. One day is one throw of the dice. So the model plays the day twenty times and takes the average."
   },
   {
    "type": "text",
    "text": "## You are the manager\n\nPredict first, then move the sliders.\n\n1. You may hire one person. A doctor or a nurse? Try both and compare.\n2. One of the three doctors is ill. What does that do to the wait for a doctor?\n3. Make it busier step by step. Which queue explodes first?"
   },
   {
    "type": "sliders",
    "text": "**Wait per patient, twenty days:** {{days.summary.mean | kind = process | variable = mean_wait | decimals 1 | thousands}} minutes, with your choices **{{days.summary.mean | kind = process | variable = mean_wait | choices | decimals 1 | thousands}} minutes**\n\n**For a doctor:** {{days.summary.mean | name = doctor | variable = mean_wait | decimals 1 | thousands}} minutes, with your choices **{{days.summary.mean | name = doctor | variable = mean_wait | choices | decimals 1 | thousands}} minutes**\n\n**For the nurse:** {{days.summary.mean | name = nurse | variable = mean_wait | decimals 1 | thousands}} minutes, with your choices **{{days.summary.mean | name = nurse | variable = mean_wait | choices | decimals 1 | thousands}} minutes**"
   },
   {
    "type": "chart",
    "step": "c_wait"
   },
   {
    "type": "chart",
    "step": "c_busy"
   },
   {
    "type": "chart",
    "step": "c_day"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe nurse is the **bottleneck**, although a nurse is not busier than a doctor. The reason is that there is only one. Three doctors catch each other's peaks: if one has a long consultation, two others go on. One nurse cannot do that. So look not only at how busy somebody is, but also at how many there are to share the work."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 15 patients an hour, 30% to the nurse, 8 minutes each. How many minutes per hour is the nurse busy? *(4.5 × 8 = 36 minutes, 60%.)*\n2. **By hand:** 10.5 patients an hour for the doctors, 12 minutes each. How many doctors are busy on average? *(126 minutes: 2.1.)*\n3. **Do it:** sit in a waiting room or at a counter for half an hour. Write down when people come and go. Where is the bottleneck?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo emergencies that go first, no breaks, nobody who walks away. The clinic opens empty and closes sharp. The numbers are made up."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Written for Quopt Studio. The idea comes from the theory of queues that A. K. Erlang began in 1909 at the telephone company of Copenhagen.\n\n**The theory**\n\n- Little, J. D. C. (2011). [Little's law as viewed on its 50th anniversary](https://projectproduction.org/journal/reprint-littles-law-as-viewed-on-its-50th-anniversary/). *Operations Research*, 59(3), 536–549.\n\n**Going further**\n\n- Law, A. M. (2015). *Simulation Modeling and Analysis* (5th ed.). McGraw-Hill. The standard work on this kind of simulation.\n- Goldratt, E. M., & Cox, J. (1984). *The Goal*. North River Press. A novel about bottlenecks."
   }
  ],
  "questions": [
   {
    "question": "Can you not just look at the average number of patients?",
    "answer": "On average there is enough staff. The queue comes from the differences: three patients at once, or one who takes half an hour. Those do not cancel out, because lost quiet time does not come back."
   },
   {
    "question": "Why twenty days?",
    "answer": "One day can be lucky. With twenty you see the average and also how much it jumps. For the nurse even twenty is not enough: the average can still be a few minutes off."
   },
   {
    "question": "What would really help?",
    "answer": "Another nurse, or a doctor who also takes simple cases when the nurse is busy. Or appointments: then patients no longer come all at once."
   }
  ]
 }
}
