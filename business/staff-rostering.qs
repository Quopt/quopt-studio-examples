{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "staff-rostering",
 "title": "Staff rostering: five days on, two off",
 "version": 1,
 "field": "business",
 "description": "A hospital ward needs a different number of nurses each day. Every nurse works five days in a row and then has two days off. How few nurses cover the week? An integer linear program. This example was made with AI. It is for educational purposes only.",
 "data": {
  "variables": {
   "title": "Start days",
   "description": "One variable per start day.",
   "licence": "LicenseRef-Facts",
   "attribution": "Winston, Operations Research, the post office problem",
   "embedded": {
    "columns": [
     "name",
     "objective",
     "lower",
     "type",
     "doc"
    ],
    "rows": [
     [
      "start_mon",
      1,
      0,
      "integer",
      "Nurses who start their five days on mon"
     ],
     [
      "start_tue",
      1,
      0,
      "integer",
      "Nurses who start their five days on tue"
     ],
     [
      "start_wed",
      1,
      0,
      "integer",
      "Nurses who start their five days on wed"
     ],
     [
      "start_thu",
      1,
      0,
      "integer",
      "Nurses who start their five days on thu"
     ],
     [
      "start_fri",
      1,
      0,
      "integer",
      "Nurses who start their five days on fri"
     ],
     [
      "start_sat",
      1,
      0,
      "integer",
      "Nurses who start their five days on sat"
     ],
     [
      "start_sun",
      1,
      0,
      "integer",
      "Nurses who start their five days on sun"
     ]
    ]
   }
  },
  "constraints": {
   "title": "Cover per day",
   "description": "On each day, the nurses who started then or in the four days before must cover the need. Number needed per day as in Winston's example.",
   "attribution": "Winston, Operations Research, the post office problem",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "name",
     "expression"
    ],
    "rows": [
     [
      "cover_mon",
      "start_mon + start_sun + start_sat + start_fri + start_thu >= 17"
     ],
     [
      "cover_tue",
      "start_tue + start_mon + start_sun + start_sat + start_fri >= 13"
     ],
     [
      "cover_wed",
      "start_wed + start_tue + start_mon + start_sun + start_sat >= 15"
     ],
     [
      "cover_thu",
      "start_thu + start_wed + start_tue + start_mon + start_sun >= 19"
     ],
     [
      "cover_fri",
      "start_fri + start_thu + start_wed + start_tue + start_mon >= 14"
     ],
     [
      "cover_sat",
      "start_sat + start_fri + start_thu + start_wed + start_tue >= 16"
     ],
     [
      "cover_sun",
      "start_sun + start_sat + start_fri + start_thu + start_wed >= 11"
     ]
    ]
   }
  },
  "needed": {
   "title": "Nurses needed",
   "description": "How many nurses the ward needs each day.",
   "embedded": {
    "columns": [
     "name",
     "value",
     "order",
     "weekday",
     "working",
     "variable"
    ],
    "rows": [
     [
      "cover_mon",
      17,
      1,
      "Monday",
      "start_mon + start_sun + start_sat + start_fri + start_thu",
      "start_mon"
     ],
     [
      "cover_tue",
      13,
      2,
      "Tuesday",
      "start_tue + start_mon + start_sun + start_sat + start_fri",
      "start_tue"
     ],
     [
      "cover_wed",
      15,
      3,
      "Wednesday",
      "start_wed + start_tue + start_mon + start_sun + start_sat",
      "start_wed"
     ],
     [
      "cover_thu",
      19,
      4,
      "Thursday",
      "start_thu + start_wed + start_tue + start_mon + start_sun",
      "start_thu"
     ],
     [
      "cover_fri",
      14,
      5,
      "Friday",
      "start_fri + start_thu + start_wed + start_tue + start_mon",
      "start_fri"
     ],
     [
      "cover_sat",
      16,
      6,
      "Saturday",
      "start_sat + start_fri + start_thu + start_wed + start_tue",
      "start_sat"
     ],
     [
      "cover_sun",
      11,
      7,
      "Sunday",
      "start_sun + start_sat + start_fri + start_thu + start_wed",
      "start_sun"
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
  "id": "staff-rostering",
  "title": "Staff rostering: five days on, two off",
  "steps": [
   {
    "id": "need",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Nurses needed",
    "params": {
     "data": "needed"
    }
   },
   {
    "id": "need_sum",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "All shifts together",
    "inputs": {
     "data": "need.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "value",
       "name": "shifts"
      },
      {
       "fn": "max",
       "column": "value",
       "name": "busiest"
      }
     ]
    }
   },
   {
    "id": "days",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The least number of people for the work",
    "inputs": {
     "data": "need_sum.data"
    },
    "params": {
     "name": "least",
     "expr": "ceil(shifts / 5)"
    }
   },
   {
    "id": "v",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "variables"
    }
   },
   {
    "id": "c",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constraints"
    }
   },
   {
    "id": "need_e",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "As a rule",
    "inputs": {
     "data": "need.data"
    },
    "params": {
     "name": "expression",
     "expr": "concat(working, ' >= ', value)"
    }
   },
   {
    "id": "c_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Rules for the roster",
    "inputs": {
     "data": "need_e.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "name"
      },
      {
       "column": "expression"
      }
     ]
    }
   },
   {
    "id": "lp",
    "module": "opt.linear",
    "version": "1.0.0",
    "title": "Fewest nurses that cover the week",
    "inputs": {
     "variables": "v.data",
     "constraints": "c_ready.data"
    },
    "params": {
     "direction": "minimise"
    }
   },
   {
    "id": "starts_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Who starts when, with the name of the day",
    "inputs": {
     "left": "lp.solution",
     "right": "need.data"
    },
    "params": {
     "on": [
      "variable"
     ],
     "how": "inner",
     "suffix": "_need"
    }
   },
   {
    "id": "starts_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In the order of the week",
    "inputs": {
     "data": "starts_j.data"
    },
    "params": {
     "by": [
      {
       "column": "order"
      }
     ]
    }
   },
   {
    "id": "c_start",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Start their five days",
    "inputs": {
     "data": "starts_s.data"
    },
    "params": {
     "x": "weekday",
     "primary": [
      "value"
     ],
     "type": "bar",
     "names": [
      {
       "column": "value",
       "name": "Start their five days"
      }
     ],
     "colours": [
      {
       "name": "value",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Nurses who start their five days on this day"
    }
   },
   {
    "id": "rows",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Nurses per day",
    "inputs": {
     "data": "lp.constraints"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "constraint",
       "rename": "name"
      },
      {
       "column": "activity"
      },
      {
       "column": "rhs"
      },
      {
       "column": "slack"
      }
     ]
    }
   },
   {
    "id": "cover",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Nurses per day with the name of the day",
    "inputs": {
     "left": "rows.data",
     "right": "need.data"
    },
    "params": {
     "on": [
      "name"
     ],
     "how": "inner"
    }
   },
   {
    "id": "extra",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "More than needed",
    "inputs": {
     "data": "cover.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "slack",
       "name": "shifts"
      }
     ]
    }
   },
   {
    "id": "cover_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In the order of the week",
    "inputs": {
     "data": "cover.data"
    },
    "params": {
     "by": [
      {
       "column": "order"
      }
     ]
    }
   },
   {
    "id": "c_extra",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "More than needed",
    "inputs": {
     "data": "cover_s.data"
    },
    "params": {
     "x": "weekday",
     "primary": [
      "slack"
     ],
     "type": "bar",
     "names": [
      {
       "column": "slack",
       "name": "More than needed"
      }
     ],
     "colours": [
      {
       "name": "slack",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Nurses more than needed, per day"
    }
   },
   {
    "id": "c_work",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "At work",
    "inputs": {
     "data": "cover_s.data"
    },
    "params": {
     "x": "weekday",
     "primary": [
      "activity"
     ],
     "type": "bar",
     "names": [
      {
       "column": "activity",
       "name": "At work"
      }
     ],
     "colours": [
      {
       "name": "activity",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Nurses at work, per day"
    }
   },
   {
    "id": "c_cover",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Needed and at work",
    "inputs": {
     "data": "cover_s.data"
    },
    "params": {
     "x": "weekday",
     "primary": [
      "rhs",
      "activity"
     ],
     "type": "bar",
     "names": [
      {
       "column": "rhs",
       "name": "Needed"
      },
      {
       "column": "activity",
       "name": "At work"
      }
     ],
     "colours": [
      {
       "name": "rhs",
       "colour": "grey"
      },
      {
       "name": "activity",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Nurses needed and nurses at work, per day"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Let x_d be the number of nurses who start their five-day week on day d. On any day the nurses working are those who started that day or in the four days before. Minimise Σ x_d such that every day is covered; the x_d must be whole numbers, which makes it an integer program solved by branch and bound.\n\nThis is the classic post office (or nurse) scheduling problem from Winston's textbook. The LP relaxation may give fractional nurses; integrality can cost one extra person. Real rosters add preferences, weekends and labour rules, but the structure stays the same.\n\nReferences: Winston, W. L. (2004). Operations Research: Applications and Algorithms (4th ed.), ch. 3.5 (the post office problem). Brooks/Cole; Ernst, A. T., Jiang, H., Krishnamoorthy, M., & Sier, D. (2004). Staff scheduling and rostering: a review. European Journal of Operational Research, 153(1), 3–27\n\nData: The daily needs of Winston's post office example; facts of a published example.",
  "theory": "Let x_d be the number of nurses who start their five-day week on day d. On any day the nurses working are those who started that day or in the four days before. Minimise Σ x_d such that every day is covered; the x_d must be whole numbers, which makes it an integer program solved by branch and bound.\n\nThis is the classic post office (or nurse) scheduling problem from Winston's textbook. The LP relaxation may give fractional nurses; integrality can cost one extra person. Real rosters add preferences, weekends and labour rules, but the structure stays the same.",
  "references": [
   "Winston, W. L. (2004). Operations Research: Applications and Algorithms (4th ed.), ch. 3.5 (the post office problem). Brooks/Cole",
   "Ernst, A. T., Jiang, H., Krishnamoorthy, M., & Sier, D. (2004). Staff scheduling and rostering: a review. European Journal of Operational Research, 153(1), 3–27"
  ],
  "exercises": [
   "How many nurses are needed? Compare with the busiest day (19).",
   "Which days have more nurses than needed (slack)?",
   "Make the variables continuous. Is the answer fractional, and how much lower?"
  ],
  "data": "The daily needs of Winston's post office example; facts of a published example."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "need_mon",
    "label": "Monday",
    "cell": {
     "data": "needed",
     "row": {
      "name": "cover_mon"
     },
     "column": "value"
    },
    "min": 0,
    "max": 30,
    "step": 1,
    "unit": "nurses",
    "note": "Start value 17."
   },
   {
    "id": "need_tue",
    "label": "Tuesday",
    "cell": {
     "data": "needed",
     "row": {
      "name": "cover_tue"
     },
     "column": "value"
    },
    "min": 0,
    "max": 30,
    "step": 1,
    "unit": "nurses",
    "note": "Start value 13."
   },
   {
    "id": "need_wed",
    "label": "Wednesday",
    "cell": {
     "data": "needed",
     "row": {
      "name": "cover_wed"
     },
     "column": "value"
    },
    "min": 0,
    "max": 30,
    "step": 1,
    "unit": "nurses",
    "note": "Start value 15."
   },
   {
    "id": "need_thu",
    "label": "Thursday",
    "cell": {
     "data": "needed",
     "row": {
      "name": "cover_thu"
     },
     "column": "value"
    },
    "min": 0,
    "max": 30,
    "step": 1,
    "unit": "nurses",
    "note": "Start value 19."
   },
   {
    "id": "need_fri",
    "label": "Friday",
    "cell": {
     "data": "needed",
     "row": {
      "name": "cover_fri"
     },
     "column": "value"
    },
    "min": 0,
    "max": 30,
    "step": 1,
    "unit": "nurses",
    "note": "Start value 14."
   },
   {
    "id": "need_sat",
    "label": "Saturday",
    "cell": {
     "data": "needed",
     "row": {
      "name": "cover_sat"
     },
     "column": "value"
    },
    "min": 0,
    "max": 30,
    "step": 1,
    "unit": "nurses",
    "note": "Start value 16."
   },
   {
    "id": "need_sun",
    "label": "Sunday",
    "cell": {
     "data": "needed",
     "row": {
      "name": "cover_sun"
     },
     "column": "value"
    },
    "min": 0,
    "max": 30,
    "step": 1,
    "unit": "nurses",
    "note": "Start value 11."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# A roster with as few people as possible\n\n*This example was made with AI. It is for educational purposes only.*\n\nA hospital ward needs nurses every day: {{cover.rhs | weekday = Thursday | decimals 0 | thousands}} on Thursday, {{cover.rhs | weekday = Sunday | decimals 0 | thousands}} on Sunday. Everyone works five days in a row and then has two days off. If you add up all the days you need {{days.least | decimals 0 | thousands}} people. The computer says {{lp.summary.value | statistic = objective | decimals 0 | thousands}}. How do you find that, and why is it not simply the busiest day?\n\n**What you learn here:** how a computer makes a roster, and why whole people are harder to calculate with than halves."
   },
   {
    "type": "chart",
    "step": "c_cover"
   },
   {
    "type": "text",
    "text": "On most days it fits exactly. On Friday there are seven too many. That is not a mistake: those people are needed on the days before and after, and nobody may work four days."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe trick is what you choose as the unknown. Not 'who works on Monday', but **how many people start their five days on Monday**, on Tuesday, and so on. Seven numbers.\n\nWhoever works on Friday started on Friday, Thursday, Wednesday, Tuesday or Monday. So for Friday:\n\n**start Mon + Tue + Wed + Thu + Fri ≥ {{cover.rhs | weekday = Friday | decimals 0 | thousands}}**\n\nSeven of these rules, and make the total as small as possible. The numbers must be whole: there is no half nurse. That makes the sum much harder. The computer first calculates with halves, then splits the problem ('at most 3, or at least 4?') and discards branches that cannot win any more. This is called **branch and bound**."
   },
   {
    "type": "text",
    "text": "## Make the roster for your ward\n\nPredict first, then move the sliders.\n\n1. Lower Thursday by two: 17. Does it save a person?\n2. Lower Sunday to 5. How many people does that save?\n3. Need the same number every day: 15. How many people do you need? Is anyone superfluous on any day?\n4. Find a week in which the roster needs many more people than the work itself."
   },
   {
    "type": "sliders",
    "text": "**Nurses needed:** {{lp.summary.value | statistic = objective | decimals 0 | thousands}}, with your choices **{{lp.summary.value | statistic = objective | choices | decimals 0 | thousands}}**\n\n**At least, if everyone could work any five days:** {{days.least | decimals 0 | thousands}}, with your choices **{{days.least | choices | decimals 0 | thousands}}**\n\n**Shifts more than needed:** {{extra.shifts | decimals 0 | thousands}} a week, with your choices **{{extra.shifts | choices | decimals 0 | thousands}} a week**"
   },
   {
    "type": "chart",
    "step": "c_start"
   },
   {
    "type": "chart",
    "step": "c_work"
   },
   {
    "type": "chart",
    "step": "c_extra"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nOne quiet day saves little, because the same people are there for the days next to it. And the busiest day is not always the one that decides. The rule of five days in a row costs shifts: loosen that rule, and you can do with fewer people."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 14 people needed every day of the week. How many shifts are that, and so at least how many people? *(98 ÷ 5 = 19.6, so 20.)*\n2. **By hand:** three people start on Monday, two on Wednesday. Who works on Friday? And on Saturday? *(5 and 2.)*\n3. **Do it:** make a roster for the cleaning in your class or at home. Which rules do you need?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nOne kind of shift and one kind of nurse. Nobody falls ill, nobody works part-time, and every week is the same."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Baker, K. R. (1974). Scheduling a full-time workforce to meet cyclic staffing requirements. *Management Science*, 20(12), 1561–1568.\n\n**The theory**\n\n- Bradley, S. P., Hax, A. C., & Magnanti, T. L. (1977). [Applied Mathematical Programming](https://web.mit.edu/15.053/www/AMP.htm), chapter 9. Free to read.\n- Microsoft, [Using Solver to schedule your workforce](https://support.microsoft.com/en-us/excel/using-solver-to-schedule-your-workforce). The same problem in a spreadsheet.\n\n**Going further**\n\n- Ernst, A. T., Jiang, H., Krishnamoorthy, M., & Sier, D. (2004). Staff scheduling and rostering: a review of applications, methods and models. *European Journal of Operational Research*, 153(1), 3–27."
   }
  ],
  "questions": [
   {
    "question": "Is there only one best roster?",
    "answer": "Usually not. There are several with the same number of people. Then you can choose the one that is most pleasant: with as many weekends off as possible."
   },
   {
    "question": "Do hospitals really do it like this?",
    "answer": "With software that is based on this. But with hundreds of rules: no early shift after a late one, enough experience in each shift, wishes and holidays. Making such rosters by hand takes days."
   },
   {
    "question": "Why not just try all possibilities?",
    "answer": "With seven numbers from 0 to 20 there are almost two billion. That still works. With a hundred nurses, three shifts and four weeks there are more than there are atoms in the universe."
   }
  ],
  "tour": {
   "title": "Staff rostering: five days on, two off: a short tour",
   "steps": [
    {
     "title": "Staff rostering: five days on, two off",
     "text": "A hospital ward needs a different number of nurses each day. Every nurse works five days in a row and then has two days off. How few nurses cover the week? An integer linear program.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Let x_d be the number of nurses who start their five-day week on day d. On any day the nurses working are those who started that day or in the four days before. Minimise Σ x_d such that every day is covered; the x_d must be whole numbers, which makes it an integer program solved by branch and bound.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "lp"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How many nurses are needed? Compare with the busiest day (19).\n2. Which days have more nurses than needed (slack)?\n3. Make the variables continuous. Is the answer fractional, and how much lower?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "lp.solution"
 }
}
