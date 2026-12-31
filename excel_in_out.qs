{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "excel-in-out",
 "title": "Excel in, Excel out: income per province",
 "version": 1,
 "assistant": {
  "main_result": "rank.data"
 },
 "data": {
  "provinces": {
   "source": "models/cbs_income_provinces_2023.xlsx",
   "format": "xlsx",
   "header_row": 4,
   "title": "Household income by province, 2023 (CBS 86161NED, as an Excel workbook)",
   "description": "One row per province: households × 1,000 and the mean and median disposable income per household × 1,000 euro, all private households including students. The workbook has a title and a source line above the header, as a StatLine download.",
   "attribution": "Statistics Netherlands (CBS), StatLine table 86161NED, version 202510080000: https://dataportal.cbs.nl/detail/CBS/86161NED",
   "licence": "https://creativecommons.org/licenses/by/4.0/"
  },
  "choices": {
   "title": "Your choices",
   "description": "A raise for every household.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "percent",
      0
     ],
     [
      "euros",
      0
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "short": {
   "title": "Short names",
   "description": "Short names of the provinces, for the chart.",
   "embedded": {
    "columns": [
     "Region",
     "province"
    ],
    "rows": [
     [
      "Utrecht",
      "Utr"
     ],
     [
      "Noord-Holland",
      "N-Hol"
     ],
     [
      "Zuid-Holland",
      "Z-Hol"
     ],
     [
      "Noord-Brabant",
      "N-Bra"
     ],
     [
      "Gelderland",
      "Geld"
     ],
     [
      "Flevoland",
      "Flevo"
     ],
     [
      "Overijssel",
      "Over"
     ],
     [
      "Zeeland",
      "Zeel"
     ],
     [
      "Drenthe",
      "Dren"
     ],
     [
      "Limburg",
      "Limb"
     ],
     [
      "Fryslân",
      "Frys"
     ],
     [
      "Groningen",
      "Gron"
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
  "id": "excel-in-out",
  "title": "Excel in, Excel out",
  "steps": [
   {
    "id": "src",
    "module": "io.excel_source",
    "version": "1.0.0",
    "title": "Read the CBS workbook",
    "params": {
     "data": "provinces",
     "header_row": 4
    }
   },
   {
    "id": "rank",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "Richest first",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "by": [
      {
       "column": "Mean income (x 1 000 euro)",
       "descending": true
      }
     ]
    }
   },
   {
    "id": "plain",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A shorter name for the income",
    "inputs": {
     "data": "rank.data"
    },
    "params": {
     "name": "income",
     "expr": "`Mean income (x 1 000 euro)`"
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
    "id": "raise_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "plain.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "raise_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "After the raise",
    "inputs": {
     "data": "raise_c.data"
    },
    "params": {
     "name": "after",
     "expr": "income * (1 + percent / 100) + euros / 1000"
    }
   },
   {
    "id": "raise",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "After the raise",
    "inputs": {
     "data": "raise_1.data"
    },
    "params": {
     "name": "more",
     "expr": "after - income"
    }
   },
   {
    "id": "short",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Short names",
    "params": {
     "data": "short"
    }
   },
   {
    "id": "raise_n",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With a short name",
    "inputs": {
     "left": "raise.data",
     "right": "short.data"
    },
    "params": {
     "on": [
      "Region"
     ],
     "how": "left"
    }
   },
   {
    "id": "raise_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "Highest first",
    "inputs": {
     "data": "raise_n.data"
    },
    "params": {
     "by": [
      {
       "column": "income",
       "descending": true
      }
     ]
    }
   },
   {
    "id": "c_now",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Income, thousands of euros",
    "inputs": {
     "data": "raise_s.data"
    },
    "params": {
     "x": "province",
     "primary": [
      "after"
     ],
     "type": "bar",
     "names": [
      {
       "column": "after",
       "name": "Income, thousands of euros"
      }
     ],
     "colours": [
      {
       "name": "after",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Mean income per household by province, 2023, thousands of euros, with your raise"
    }
   },
   {
    "id": "ends",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest",
    "inputs": {
     "data": "raise.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "after",
       "name": "high"
      },
      {
       "fn": "min",
       "column": "after",
       "name": "low"
      },
      {
       "fn": "max",
       "column": "more",
       "name": "most"
      },
      {
       "fn": "min",
       "column": "more",
       "name": "least"
      }
     ]
    }
   },
   {
    "id": "gap_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The gap",
    "inputs": {
     "data": "ends.data"
    },
    "params": {
     "name": "gap",
     "expr": "high - low"
    }
   },
   {
    "id": "gap_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The gap",
    "inputs": {
     "data": "gap_1.data"
    },
    "params": {
     "name": "ratio",
     "expr": "high / low"
    }
   },
   {
    "id": "gap_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The gap",
    "inputs": {
     "data": "gap_2.data"
    },
    "params": {
     "name": "most_eur",
     "expr": "1000 * most"
    }
   },
   {
    "id": "gap",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The gap",
    "inputs": {
     "data": "gap_3.data"
    },
    "params": {
     "name": "least_eur",
     "expr": "1000 * least"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Bar chart",
    "inputs": {
     "data": "rank.data"
    },
    "params": {
     "x": "Region",
     "type": "bar",
     "primary": [
      "Mean income (x 1 000 euro)"
     ],
     "title": "Mean disposable income per household, 2023 (x 1 000 euro)"
    }
   },
   {
    "id": "export",
    "module": "out.export",
    "version": "1.0.0",
    "title": "Excel file",
    "inputs": {
     "data": "rank.data"
    },
    "params": {
     "format": "xlsx",
     "filename": "Mean income per province 2023",
     "sheet": "Income 2023"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "ROADMAP A6: a CBS table goes in as an Excel workbook and the answer comes out as an Excel file and a bar chart. Read the workbook (header in row 4, below the title lines), sort the provinces by mean household income, draw one bar per province and write the sorted table as an Excel file to download. Data: CBS StatLine table 86161NED, version 202510080000, https://creativecommons.org/licenses/by/4.0/.",
  "sources": [
   {
    "title": "Inkomen van huishoudens; huishoudenskenmerken, regio (indeling 2025)",
    "url": "https://dataportal.cbs.nl/detail/CBS/86161NED",
    "licence": "https://creativecommons.org/licenses/by/4.0/",
    "version": "202510080000"
   }
  ]
 },
 "description": "A table of Statistics Netherlands goes in as an Excel file. It comes out sorted, as a chart and as a new Excel file. And what does the same raise for everybody do to the differences? This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "percent",
    "label": "Raise in percent",
    "cell": {
     "data": "choices",
     "row": {
      "name": "percent"
     },
     "column": "value"
    },
    "min": 0,
    "max": 25,
    "step": 1,
    "unit": "%",
    "note": "Start value 0."
   },
   {
    "id": "euros",
    "label": "Raise in euros a year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "euros"
     },
     "column": "value"
    },
    "min": 0,
    "max": 10000,
    "step": 250,
    "unit": "euros",
    "note": "Start value 0."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# From Excel to a chart and back\n\n*This example was made with AI. It is for educational purposes only.*\n\nA colleague mails you an Excel file with incomes per province. Above the table are a few lines of explanation, the order is alphabetical, and you need a chart tomorrow. In a spreadsheet you would click about for a while. Here you do it once, and next year you only change the file.\n\n**What you learn here:** how to turn a spreadsheet into work that others can repeat, and the difference between a raise in percent and in euros."
   },
   {
    "type": "chart",
    "step": "c_now"
   },
   {
    "type": "text",
    "text": "The provinces from high to low. In the Excel file they were in a different order. The step **rank** put them right, and the chart follows."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nFour steps, always in the same order:\n\n1. **Read** the workbook. The table begins only on row 4, below the title. You tell the step so once.\n2. **Sort** by income, highest first.\n3. **Draw** a bar per province.\n4. **Write** the sorted table to a new Excel file. You find it in the step **export**, ready to download.\n\nEvery step can be read back. So a colleague can check it, and you can do it again in a year. With clicking in a spreadsheet you no longer know in the evening what you did in the morning."
   },
   {
    "type": "text",
    "text": "## A raise for everybody\n\nPredict first, then move the sliders.\n\n1. Give everybody 10%. Which province gets most in euros? Does the gap between the highest and the lowest grow?\n2. Back to 0%. Now give everybody 5,000 euros. What happens to the gap, and to the ratio?\n3. Which of the two would you choose if you want to reduce the differences?"
   },
   {
    "type": "sliders",
    "text": "**Gap between highest and lowest:** {{gap.gap | decimals 1 | thousands}} thousand euros, with your choices **{{gap.gap | choices | decimals 1 | thousands}} thousand euros**\n\n**Highest ÷ lowest:** {{gap.ratio | decimals 2 | thousands}}, with your choices **{{gap.ratio | choices | decimals 2 | thousands}}**\n\n**Raise for the highest, euros:** {{gap.most_eur | decimals 0 | thousands}}, with your choices **{{gap.most_eur | choices | decimals 0 | thousands}}**\n\n**Raise for the lowest, euros:** {{gap.least_eur | decimals 0 | thousands}}, with your choices **{{gap.least_eur | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_now"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA percentage leaves the **ratio** as it was, but makes the gap in euros larger. A fixed amount leaves the **gap** as it was, but makes the ratio smaller. So two people can both be right when one says 'the differences are growing' and the other says they are not."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 40 and 60 thousand, both +10%. What is the gap before and after? *(20 and 22.)*\n2. **By hand:** the same, but both +5 thousand. What is the ratio before and after? *(1.50 and 1.44.)*\n3. **Do it:** make an Excel file with your own marks per subject. Read it in, sort it and draw the bars."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nAverages per province hide differences within a province, and those are much larger. The figures of 2023 are provisional."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Statistics Netherlands (CBS). Income of households; region, table [86161NED](https://dataportal.cbs.nl/detail/CBS/86161NED), CC BY 4.0.\n\n**The theory**\n\n- Broman, K. W., & Woo, K. H. (2018). [Data organization in spreadsheets](https://peerj.com/preprints/3183). *The American Statistician*, 72(1), 2–10. Twelve simple rules.\n\n**Going further**\n\n- Wickham, H. (2014). [Tidy data](https://vita.had.co.nz/papers/tidy-data.html). *Journal of Statistical Software*, 59(10). Why one row per thing makes everything easier."
   }
  ],
  "questions": [
   {
    "question": "What makes a spreadsheet good to work with?",
    "answer": "One table per sheet, one row per thing, one kind of figure per column, and no colours that mean something. Put explanations in a separate sheet."
   },
   {
    "question": "What often goes wrong?",
    "answer": "Cells that Excel silently turns into a date, totals halfway down the table that you count twice, and a formula that forgets the last rows. In 2010 a famous article about government debt had such a mistake."
   },
   {
    "question": "Can I use my own file?",
    "answer": "Yes. Open the Data page and choose your own Excel file. If the columns have the same names, everything below works at once."
   }
  ]
 }
}
