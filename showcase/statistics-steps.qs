{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "statistics-steps",
 "title": "Statistics steps: describe, check, test and model",
 "version": 1,
 "field": "showcase",
 "description": "120 students taught in three ways (lectures, a flipped classroom, projects) with their study hours, their earlier grade and their exam score. The steps describe the groups, look at the distribution, check normality and outliers, compare two and then three groups, and end in a regression that separates the teaching method from the earlier grade. This example was made with AI. It is for educational purposes only.",
 "data": {
  "students": {
   "title": "Students",
   "description": "Exam and earlier grade on a scale of 1 to 10; study hours per week.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "student",
     "method",
     "study_hours",
     "earlier_grade",
     "exam"
    ],
    "rows": [
     [
      1,
      "flipped",
      6.7,
      9.0,
      8.6
     ],
     [
      2,
      "project",
      8.2,
      6.9,
      7.0
     ],
     [
      3,
      "lecture",
      7.4,
      6.2,
      5.5
     ],
     [
      4,
      "flipped",
      4.3,
      5.0,
      5.4
     ],
     [
      5,
      "project",
      7.3,
      8.1,
      7.7
     ],
     [
      6,
      "lecture",
      6.8,
      7.1,
      6.4
     ],
     [
      7,
      "flipped",
      2.4,
      7.5,
      6.0
     ],
     [
      8,
      "project",
      6.7,
      6.0,
      8.2
     ],
     [
      9,
      "lecture",
      8.6,
      6.8,
      5.8
     ],
     [
      10,
      "flipped",
      8.1,
      5.3,
      6.9
     ],
     [
      11,
      "project",
      3.1,
      6.2,
      6.2
     ],
     [
      12,
      "lecture",
      4.5,
      6.5,
      5.8
     ],
     [
      13,
      "flipped",
      8.2,
      5.8,
      6.9
     ],
     [
      14,
      "project",
      10.5,
      4.6,
      5.4
     ],
     [
      15,
      "lecture",
      7.2,
      5.6,
      4.7
     ],
     [
      16,
      "flipped",
      9.2,
      7.4,
      8.3
     ],
     [
      17,
      "project",
      8.5,
      7.2,
      6.5
     ],
     [
      18,
      "lecture",
      1.3,
      6.9,
      4.5
     ],
     [
      19,
      "flipped",
      6.4,
      6.8,
      5.7
     ],
     [
      20,
      "project",
      5.6,
      8.3,
      7.7
     ],
     [
      21,
      "lecture",
      2.9,
      6.1,
      5.2
     ],
     [
      22,
      "flipped",
      7.5,
      7.2,
      7.0
     ],
     [
      23,
      "project",
      5.8,
      7.3,
      5.6
     ],
     [
      24,
      "lecture",
      8.6,
      6.7,
      6.2
     ],
     [
      25,
      "flipped",
      5.0,
      6.6,
      5.2
     ],
     [
      26,
      "project",
      1.4,
      6.8,
      6.6
     ],
     [
      27,
      "lecture",
      5.9,
      6.4,
      5.8
     ],
     [
      28,
      "flipped",
      4.2,
      6.8,
      6.8
     ],
     [
      29,
      "project",
      6.2,
      7.3,
      5.9
     ],
     [
      30,
      "lecture",
      6.7,
      5.4,
      5.1
     ],
     [
      31,
      "flipped",
      6.7,
      6.5,
      7.1
     ],
     [
      32,
      "project",
      7.5,
      4.9,
      6.5
     ],
     [
      33,
      "lecture",
      2.9,
      6.1,
      5.3
     ],
     [
      34,
      "flipped",
      5.9,
      6.8,
      6.5
     ],
     [
      35,
      "project",
      4.0,
      7.1,
      6.1
     ],
     [
      36,
      "lecture",
      4.1,
      6.3,
      5.4
     ],
     [
      37,
      "flipped",
      6.7,
      5.6,
      6.1
     ],
     [
      38,
      "project",
      5.6,
      8.0,
      6.7
     ],
     [
      39,
      "lecture",
      8.6,
      6.1,
      6.9
     ],
     [
      40,
      "flipped",
      10.8,
      5.8,
      6.9
     ],
     [
      41,
      "project",
      4.2,
      5.4,
      4.8
     ],
     [
      42,
      "lecture",
      6.2,
      7.2,
      6.9
     ],
     [
      43,
      "flipped",
      5.0,
      6.4,
      5.0
     ],
     [
      44,
      "project",
      7.2,
      5.9,
      5.3
     ],
     [
      45,
      "lecture",
      4.5,
      6.8,
      5.8
     ],
     [
      46,
      "flipped",
      7.3,
      5.7,
      6.2
     ],
     [
      47,
      "project",
      5.5,
      4.5,
      4.9
     ],
     [
      48,
      "lecture",
      5.7,
      5.4,
      5.8
     ],
     [
      49,
      "flipped",
      10.4,
      7.8,
      7.8
     ],
     [
      50,
      "project",
      3.6,
      6.0,
      5.0
     ],
     [
      51,
      "lecture",
      6.3,
      7.5,
      6.4
     ],
     [
      52,
      "flipped",
      3.1,
      7.7,
      6.5
     ],
     [
      53,
      "project",
      8.8,
      5.2,
      7.7
     ],
     [
      54,
      "lecture",
      3.5,
      6.4,
      5.9
     ],
     [
      55,
      "flipped",
      0.8,
      5.3,
      3.6
     ],
     [
      56,
      "project",
      9.5,
      7.0,
      6.4
     ],
     [
      57,
      "lecture",
      2.5,
      4.2,
      4.1
     ],
     [
      58,
      "flipped",
      4.4,
      6.6,
      5.7
     ],
     [
      59,
      "project",
      2.5,
      8.2,
      6.8
     ],
     [
      60,
      "lecture",
      4.6,
      5.8,
      6.2
     ],
     [
      61,
      "flipped",
      7.7,
      4.8,
      6.7
     ],
     [
      62,
      "project",
      4.7,
      6.8,
      5.2
     ],
     [
      63,
      "lecture",
      4.6,
      7.1,
      5.1
     ],
     [
      64,
      "flipped",
      6.2,
      6.7,
      6.0
     ],
     [
      65,
      "project",
      9.0,
      6.9,
      6.8
     ],
     [
      66,
      "lecture",
      8.1,
      7.7,
      7.8
     ],
     [
      67,
      "flipped",
      5.8,
      7.1,
      6.9
     ],
     [
      68,
      "project",
      3.8,
      5.8,
      6.8
     ],
     [
      69,
      "lecture",
      4.4,
      6.7,
      6.9
     ],
     [
      70,
      "flipped",
      5.2,
      6.2,
      5.5
     ],
     [
      71,
      "project",
      7.0,
      4.8,
      5.7
     ],
     [
      72,
      "lecture",
      4.3,
      6.6,
      4.4
     ],
     [
      73,
      "flipped",
      3.8,
      7.2,
      6.7
     ],
     [
      74,
      "project",
      0,
      7.9,
      5.3
     ],
     [
      75,
      "lecture",
      7.8,
      7.3,
      6.5
     ],
     [
      76,
      "flipped",
      5.2,
      4.0,
      5.1
     ],
     [
      77,
      "project",
      9.8,
      4.8,
      6.7
     ],
     [
      78,
      "lecture",
      7.5,
      7.3,
      5.8
     ],
     [
      79,
      "flipped",
      5.8,
      6.5,
      7.5
     ],
     [
      80,
      "project",
      4.1,
      5.6,
      4.8
     ],
     [
      81,
      "lecture",
      7.7,
      4.4,
      4.9
     ],
     [
      82,
      "flipped",
      3.3,
      5.8,
      6.0
     ],
     [
      83,
      "project",
      4.9,
      7.0,
      5.9
     ],
     [
      84,
      "lecture",
      5.9,
      6.0,
      4.9
     ],
     [
      85,
      "flipped",
      6.8,
      6.9,
      6.1
     ],
     [
      86,
      "project",
      7.4,
      6.3,
      6.0
     ],
     [
      87,
      "lecture",
      6.3,
      7.1,
      6.8
     ],
     [
      88,
      "flipped",
      9.0,
      6.5,
      7.0
     ],
     [
      89,
      "project",
      2.9,
      5.6,
      5.5
     ],
     [
      90,
      "lecture",
      3.7,
      5.1,
      6.0
     ],
     [
      91,
      "flipped",
      5.8,
      4.9,
      3.9
     ],
     [
      92,
      "project",
      4.2,
      8.7,
      7.0
     ],
     [
      93,
      "lecture",
      7.2,
      6.9,
      5.9
     ],
     [
      94,
      "flipped",
      6.7,
      6.2,
      6.0
     ],
     [
      95,
      "project",
      8.0,
      5.3,
      5.3
     ],
     [
      96,
      "lecture",
      4.6,
      7.5,
      5.8
     ],
     [
      97,
      "flipped",
      9.6,
      4.7,
      5.3
     ],
     [
      98,
      "project",
      0.6,
      5.2,
      4.5
     ],
     [
      99,
      "lecture",
      7.4,
      5.1,
      5.0
     ],
     [
      100,
      "flipped",
      8.8,
      5.6,
      6.4
     ],
     [
      101,
      "project",
      7.2,
      5.1,
      6.5
     ],
     [
      102,
      "lecture",
      5.6,
      7.0,
      5.8
     ],
     [
      103,
      "flipped",
      6.5,
      7.5,
      7.1
     ],
     [
      104,
      "project",
      2.3,
      5.9,
      4.9
     ],
     [
      105,
      "lecture",
      5.6,
      6.4,
      4.6
     ],
     [
      106,
      "flipped",
      9.5,
      5.2,
      7.1
     ],
     [
      107,
      "project",
      5.2,
      5.8,
      5.5
     ],
     [
      108,
      "lecture",
      5.2,
      6.8,
      6.7
     ],
     [
      109,
      "flipped",
      9.6,
      8.2,
      7.0
     ],
     [
      110,
      "project",
      7.3,
      6.7,
      6.4
     ],
     [
      111,
      "lecture",
      6.6,
      6.2,
      5.0
     ],
     [
      112,
      "flipped",
      4.3,
      7.2,
      6.3
     ],
     [
      113,
      "project",
      8.7,
      5.7,
      5.8
     ],
     [
      114,
      "lecture",
      6.2,
      6.3,
      6.4
     ],
     [
      115,
      "flipped",
      4.9,
      7.1,
      6.7
     ],
     [
      116,
      "project",
      4.2,
      6.0,
      5.4
     ],
     [
      117,
      "lecture",
      8.0,
      7.5,
      7.2
     ],
     [
      118,
      "flipped",
      4.9,
      7.0,
      6.5
     ],
     [
      119,
      "project",
      4.8,
      7.0,
      5.7
     ],
     [
      120,
      "lecture",
      5.4,
      5.0,
      3.9
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "One student, and the size of a class.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "grade",
      6.4
     ],
     [
      "hours",
      6
     ],
     [
      "students",
      40
     ],
     [
      "difference",
      0.6
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "sizes": {
   "title": "Students per class",
   "description": "The values of n_x along the curve. One row per value.",
   "embedded": {
    "columns": [
     "n_x"
    ],
    "rows": [
     [
      10
     ],
     [
      15
     ],
     [
      20
     ],
     [
      25
     ],
     [
      30
     ],
     [
      35
     ],
     [
      40
     ],
     [
      45
     ],
     [
      50
     ],
     [
      55
     ],
     [
      60
     ],
     [
      65
     ],
     [
      70
     ],
     [
      75
     ],
     [
      80
     ],
     [
      85
     ],
     [
      90
     ],
     [
      95
     ],
     [
      100
     ],
     [
      105
     ],
     [
      110
     ],
     [
      115
     ],
     [
      120
     ],
     [
      125
     ],
     [
      130
     ],
     [
      135
     ],
     [
      140
     ],
     [
      145
     ],
     [
      150
     ],
     [
      155
     ],
     [
      160
     ],
     [
      165
     ],
     [
      170
     ],
     [
      175
     ],
     [
      180
     ],
     [
      185
     ],
     [
      190
     ],
     [
      195
     ],
     [
      200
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
  "id": "statistics-steps",
  "title": "Statistics steps: describe, check, test and model",
  "steps": [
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
    "id": "sizes",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Students per class",
    "params": {
     "data": "sizes"
    }
   },
   {
    "id": "sizes_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Students per class, with the constants",
    "inputs": {
     "left": "sizes.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "size_m",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The smallest difference you can prove",
    "inputs": {
     "data": "sizes_k.data"
    },
    "params": {
     "name": "least",
     "expr": "1.99 * 0.95 * sqrt(2 / n_x)"
    }
   },
   {
    "id": "size_d",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Lower end of the margin",
    "inputs": {
     "data": "size_m.data"
    },
    "params": {
     "name": "low_x",
     "expr": "difference - least"
    }
   },
   {
    "id": "exp_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your experiment",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "margin",
     "expr": "1.99 * 0.95 * sqrt(2 / students)"
    }
   },
   {
    "id": "exp_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your experiment",
    "inputs": {
     "data": "exp_1.data"
    },
    "params": {
     "name": "low",
     "expr": "difference - margin"
    }
   },
   {
    "id": "exp_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your experiment",
    "inputs": {
     "data": "exp_2.data"
    },
    "params": {
     "name": "high",
     "expr": "difference + margin"
    }
   },
   {
    "id": "exp",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your experiment",
    "inputs": {
     "data": "exp_3.data"
    },
    "params": {
     "name": "verdict",
     "expr": "'proven' if low > 0 else 'not proven'"
    }
   },
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "students"
    },
    "title": "Students"
   },
   {
    "id": "desc",
    "module": "stats.describe",
    "version": "1.0.0",
    "title": "Describe per method",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "columns": [
      "exam",
      "study_hours",
      "earlier_grade"
     ],
     "group_by": "method"
    }
   },
   {
    "id": "dist",
    "module": "viz.distribution",
    "version": "1.0.0",
    "title": "Exam scores",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "column": "exam",
     "type": "box",
     "group_by": "method"
    }
   },
   {
    "id": "box_n",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "With capitals",
    "inputs": {
     "data": "dist.box"
    },
    "params": {
     "column": "group",
     "mapping": [
      {
       "from": "flipped",
       "to": "Flipped"
      },
      {
       "from": "lecture",
       "to": "Lecture"
      },
      {
       "from": "project",
       "to": "Project"
      }
     ],
     "into": "method"
    }
   },
   {
    "id": "normal",
    "module": "stats.normality",
    "version": "1.0.0",
    "title": "Normal?",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "columns": [
      "exam"
     ],
     "group": "method"
    }
   },
   {
    "id": "out",
    "module": "stats.outliers",
    "version": "1.0.0",
    "title": "Outliers",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "columns": [
      "exam",
      "study_hours"
     ],
     "method": "iqr"
    }
   },
   {
    "id": "two",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Lecture and flipped",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "where": [
      {
       "column": "method",
       "op": "!=",
       "value": "project"
      }
     ]
    }
   },
   {
    "id": "t",
    "module": "stats.t_test",
    "version": "1.0.0",
    "title": "t-test",
    "inputs": {
     "data": "two.data"
    },
    "params": {
     "type": "independent",
     "value": "exam",
     "group": "method"
    }
   },
   {
    "id": "gap",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Flipped and lecture",
    "inputs": {
     "data": "t.result"
    },
    "params": {
     "order_by": "df",
     "n": 1
    }
   },
   {
    "id": "mw",
    "module": "stats.nonparametric",
    "version": "1.0.0",
    "title": "Mann–Whitney",
    "inputs": {
     "data": "two.data"
    },
    "params": {
     "type": "mann_whitney",
     "value": "exam",
     "group": "method"
    }
   },
   {
    "id": "anova",
    "module": "stats.anova",
    "version": "1.0.0",
    "title": "ANOVA, three methods",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "value": "exam",
     "factors": [
      "method"
     ],
     "posthoc": "tukey"
    }
   },
   {
    "id": "an_m",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The three methods",
    "inputs": {
     "data": "anova.anova"
    },
    "params": {
     "where": [
      {
       "column": "source",
       "op": "==",
       "value": "method"
      }
     ]
    }
   },
   {
    "id": "reg",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "Regression",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "dependent": "exam",
     "predictors": [
      "method",
      "earlier_grade",
      "study_hours"
     ],
     "categorical": [
      "method"
     ],
     "reference": {
      "method": "lecture"
     }
    }
   },
   {
    "id": "co_f",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Flipped, fairly compared",
    "inputs": {
     "data": "reg.coefficients"
    },
    "params": {
     "where": [
      {
       "column": "term",
       "op": "==",
       "value": "method=flipped"
      }
     ]
    }
   },
   {
    "id": "fit2",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "How much is explained",
    "inputs": {
     "data": "reg.fit"
    },
    "params": {
     "where": [
      {
       "column": "statistic",
       "op": "==",
       "value": "R²"
      }
     ]
    }
   },
   {
    "id": "co",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The formula in one row",
    "inputs": {
     "data": "reg.coefficients"
    },
    "params": {
     "rows": [],
     "key": "term",
     "values": "coefficient",
     "fn": "first"
    }
   },
   {
    "id": "co_n_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Short names",
    "inputs": {
     "data": "co.data"
    },
    "params": {
     "name": "b0",
     "expr": "`(constant)`"
    }
   },
   {
    "id": "co_n_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Short names",
    "inputs": {
     "data": "co_n_1.data"
    },
    "params": {
     "name": "b_flip",
     "expr": "`method=flipped`"
    }
   },
   {
    "id": "co_n_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Short names",
    "inputs": {
     "data": "co_n_2.data"
    },
    "params": {
     "name": "b_proj",
     "expr": "`method=project`"
    }
   },
   {
    "id": "co_n_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Short names",
    "inputs": {
     "data": "co_n_3.data"
    },
    "params": {
     "name": "b_grade",
     "expr": "earlier_grade"
    }
   },
   {
    "id": "co_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Short names",
    "inputs": {
     "data": "co_n_4.data"
    },
    "params": {
     "name": "b_hours",
     "expr": "study_hours"
    }
   },
   {
    "id": "one_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "co_n.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "one_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "One student",
    "inputs": {
     "data": "one_j.data"
    },
    "params": {
     "name": "Lecture",
     "expr": "b0 + b_grade * grade + b_hours * hours"
    }
   },
   {
    "id": "one_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "One student",
    "inputs": {
     "data": "one_1.data"
    },
    "params": {
     "name": "Flipped",
     "expr": "Lecture + b_flip"
    }
   },
   {
    "id": "one",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "One student",
    "inputs": {
     "data": "one_2.data"
    },
    "params": {
     "name": "Project",
     "expr": "Lecture + b_proj"
    }
   },
   {
    "id": "one_u",
    "module": "data.unpivot",
    "version": "1.0.0",
    "title": "A row per method",
    "inputs": {
     "data": "one.data"
    },
    "params": {
     "keep": [],
     "columns": [
      "Lecture",
      "Flipped",
      "Project"
     ],
     "key_name": "method",
     "value_name": "mark"
    }
   },
   {
    "id": "c_means",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Column chart",
    "inputs": {
     "data": "anova.means"
    },
    "params": {
     "x": "group",
     "primary": [
      "mean"
     ],
     "type": "column",
     "title": "Mean exam score per teaching method"
    }
   },
   {
    "id": "c_low",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Lower end of the margin",
    "inputs": {
     "data": "size_d.data"
    },
    "params": {
     "x": "n_x",
     "primary": [
      "low_x"
     ],
     "type": "line",
     "names": [
      {
       "column": "low_x",
       "name": "Lower end of the margin"
      }
     ],
     "colours": [
      {
       "name": "low_x",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Lower end of the margin, by students per class. Above 0: proven"
    }
   },
   {
    "id": "c_spread",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Exam marks per method",
    "inputs": {
     "data": "box_n.data"
    },
    "params": {
     "x": "method",
     "primary": [
      "median"
     ],
     "type": "floating_bar",
     "low": "q1",
     "high": "q3",
     "names": [
      {
       "column": "median",
       "name": "Middle half of the students"
      }
     ],
     "chart_size": "medium",
     "title": "Exam marks: the middle half of each group"
    }
   },
   {
    "id": "c_one",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Expected mark",
    "inputs": {
     "data": "one_u.data"
    },
    "params": {
     "x": "method",
     "primary": [
      "mark"
     ],
     "type": "column",
     "names": [
      {
       "column": "mark",
       "name": "Expected mark"
      }
     ],
     "colours": [
      {
       "name": "mark",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "The expected mark of your student"
    }
   },
   {
    "id": "c_box",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Floating bar chart",
    "inputs": {
     "data": "dist.box"
    },
    "params": {
     "x": "group",
     "primary": [
      "mean"
     ],
     "type": "floating_bar",
     "low": "min",
     "high": "max",
     "title": "Exam scores: from the lowest to the highest per method, with the mean"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Describe before you test: means, spreads and a picture of the distribution show what a test can and cannot say. A t-test compares two means and assumes roughly normal data; the Mann–Whitney test asks the same without that assumption. With three groups, ANOVA tests all at once and a post-hoc test (Tukey) says which pairs differ, without the inflated error of many t-tests.\n\nA difference between groups may come from something else: here the flipped group may simply have had better students. A linear regression with the earlier grade as a predictor estimates the effect of the method for students of the same level (Field 2018). A p-value says how surprising the data are if there were no effect; the size of the effect and its interval say whether it matters.\n\nReferences: Field, A. (2018). Discovering Statistics Using IBM SPSS Statistics (5th ed.). SAGE; Tukey, J. W. (1977). Exploratory Data Analysis. Addison-Wesley; Wasserstein, R. L., & Lazar, N. A. (2016). The ASA statement on p-values: context, process, and purpose. The American Statistician, 70(2), 129–133\n\nData: Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms.",
  "theory": "Describe before you test: means, spreads and a picture of the distribution show what a test can and cannot say. A t-test compares two means and assumes roughly normal data; the Mann–Whitney test asks the same without that assumption. With three groups, ANOVA tests all at once and a post-hoc test (Tukey) says which pairs differ, without the inflated error of many t-tests.\n\nA difference between groups may come from something else: here the flipped group may simply have had better students. A linear regression with the earlier grade as a predictor estimates the effect of the method for students of the same level (Field 2018). A p-value says how surprising the data are if there were no effect; the size of the effect and its interval say whether it matters.",
  "references": [
   "Field, A. (2018). Discovering Statistics Using IBM SPSS Statistics (5th ed.). SAGE",
   "Tukey, J. W. (1977). Exploratory Data Analysis. Addison-Wesley",
   "Wasserstein, R. L., & Lazar, N. A. (2016). The ASA statement on p-values: context, process, and purpose. The American Statistician, 70(2), 129–133"
  ],
  "exercises": [
   "Do the t-test and the Mann–Whitney test agree? Why would they?",
   "Which pairs differ after Tukey's correction?",
   "How large is the effect of the flipped classroom once the earlier grade is in the model?"
  ],
  "data": "Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "grade",
    "label": "Your student: earlier grade",
    "cell": {
     "data": "choices",
     "row": {
      "name": "grade"
     },
     "column": "value"
    },
    "min": 4,
    "max": 9,
    "step": 0.1,
    "unit": "",
    "note": "Start value 6.4."
   },
   {
    "id": "hours",
    "label": "Your student: study hours a week",
    "cell": {
     "data": "choices",
     "row": {
      "name": "hours"
     },
     "column": "value"
    },
    "min": 0,
    "max": 11,
    "step": 0.5,
    "unit": "hours",
    "note": "Start value 6."
   },
   {
    "id": "difference",
    "label": "Your trial: difference between two classes",
    "cell": {
     "data": "choices",
     "row": {
      "name": "difference"
     },
     "column": "value"
    },
    "min": 0,
    "max": 1.5,
    "step": 0.1,
    "unit": "points",
    "note": "Start value 0.6."
   },
   {
    "id": "students",
    "label": "Your trial: students per class",
    "cell": {
     "data": "choices",
     "row": {
      "name": "students"
     },
     "column": "value"
    },
    "min": 10,
    "max": 200,
    "step": 5,
    "unit": "",
    "note": "Start value 40."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Which lesson works best?\n\n*This example was made with AI. It is for educational purposes only.*\n\n120 students, three ways of teaching: a lecture, a *flipped classroom* (watch at home, practise in class) and projects. The flipped group scores {{gap.mean_difference | decimals 1 | thousands}} points higher than the lecture group. Is that the method? Or chance, or simply better students?\n\n**What you learn here:** how to go from looking, to testing, to a fair comparison."
   },
   {
    "type": "chart",
    "step": "c_spread"
   },
   {
    "type": "text",
    "text": "Look first. The bars overlap a great deal: many students in the lecture group beat students in the flipped group. But the flipped bar as a whole lies higher."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n1. **Describe.** Averages: flipped 6.4, projects 6.1, lecture 5.7.\n2. **Test two groups.** The *t-test* gives p = {{gap.p | decimals 3 | thousands}}. If the method made no difference, a gap this large would be rare. The *Mann–Whitney test*, which only looks at the order, says the same.\n3. **Test three groups.** Not with three t-tests, because each has its own risk of a false alarm. The *analysis of variance* does them at once (p = {{an_m.p | decimals 3 | thousands}}), and *Tukey's test* then tells which pairs differ: only flipped and lecture.\n4. **Compare fairly.** With *regression* you compare students with the **same** earlier grade and the same study hours. The lead of the flipped group is then {{co_f.coefficient | decimals 1 | thousands}} instead of {{gap.mean_difference | decimals 1 | thousands}} points. Together the three things explain {{fit2.value | percent | decimals 0 | thousands}} of the differences."
   },
   {
    "type": "text",
    "text": "## Two experiments\n\nPredict first, then move the sliders.\n\n1. What brings more: another way of teaching or three more study hours a week?\n2. Your trial finds a difference of 0.6 points. How many students do you need per class before zero is outside the margin?\n3. Now a difference of 0.2, with 200 students per class. Proven or not? And is it worth the trouble?"
   },
   {
    "type": "sliders",
    "text": "**Your student gets, with lectures:** {{one.Lecture | decimals 1 | thousands}}, with your choices **{{one.Lecture | choices | decimals 1 | thousands}}**\n\n**With a flipped classroom:** {{one.Flipped | decimals 1 | thousands}}, with your choices **{{one.Flipped | choices | decimals 1 | thousands}}**\n\n**Your trial: the true difference lies between:** {{exp.low | decimals 2 | thousands}} and {{exp.high | decimals 2 | thousands}}, with your choices **{{exp.low | choices | decimals 2 | thousands}} and {{exp.high | choices | decimals 2 | thousands}}**\n\n**So the difference is:** {{exp.verdict | decimals 0 | thousands}}, with your choices **{{exp.verdict | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_one"
   },
   {
    "type": "chart",
    "step": "c_low"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThree study hours a week (about 0.6 points) bring a little more than the flipped classroom (0.5). With small classes you miss real differences, and with very large ones even a trifle is 'significant'. So always report **how large** the difference is, and not only that it was proven."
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
    "text": "## Work it out yourself\n\n1. **By hand:** marks 5, 6 and 7 against 6, 7 and 8. What is the difference in averages? *(1 point.)*\n2. **By hand:** four times as many students. What happens to the margin? *(It halves.)*\n3. **Design:** think of a trial for your own school. Who goes in which group, and who decides that?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe students are made up. For the margin we take a spread of 0.95 points, as in these data. Students in one class influence each other, and then you need more classes, not just more students."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Made-up marks of 120 students.\n\n**The theory**\n\n- Poldrack, R. A. [Statistical Thinking for the 21st Century](https://statsthinking21.github.io/statsthinking21/). Free, and written for students.\n- Diez, D., Çetinkaya-Rundel, M., & Barr, C. [OpenIntro Statistics](https://www.openintro.org/book/os/). A free textbook.\n\n**Going further**\n\n- Wasserstein, R. L., & Lazar, N. A. (2016). [The ASA's statement on p-values](https://tandfonline.com/doi/full/10.1080/00031305.2016.1154108). *The American Statistician*, 70(2), 129–133. What a p-value does and does not say."
   }
  ],
  "questions": [
   {
    "question": "What does p = 0.004 mean?",
    "answer": "If the method did not matter, you would find such a difference in 4 out of 1,000 trials. It is **not** the chance that the method does not work."
   },
   {
    "question": "May you now say that the flipped classroom works?",
    "answer": "Only if students were assigned by lot. If they chose themselves, the keenest may have chosen it. Regression only corrects for what you measured."
   },
   {
    "question": "When do you use a test that looks at the order?",
    "answer": "With small groups and skewed data or outliers. Here the marks are neatly spread, so both tests agree."
   }
  ],
  "tour": {
   "title": "Statistics steps: describe, check, test and model: a short tour",
   "steps": [
    {
     "title": "Statistics steps: describe, check, test and model",
     "text": "120 students taught in three ways (lectures, a flipped classroom, projects) with their study hours, their earlier grade and their exam score. The steps describe the groups, look at the distribution, check normality and outliers, compare two and then three groups, and end in a regression that separates the teaching method from the earlier grade.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Describe before you test: means, spreads and a picture of the distribution show what a test can and cannot say. A t-test compares two means and assumes roughly normal data; the Mann–Whitney test asks the same without that assumption. With three groups, ANOVA tests all at once and a post-hoc test (Tukey) says which pairs differ, without the inflated error of many t-tests.",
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
      "id": "reg"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Do the t-test and the Mann–Whitney test agree? Why would they?\n2. Which pairs differ after Tukey's correction?\n3. How large is the effect of the flipped classroom once the earlier grade is in the model?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "reg.coefficients"
 }
}
