{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "owid-fewer-children-die",
 "title": "Our World in Data: fewer children die, and fewer are born",
 "version": 1,
 "field": "institutes",
 "description": "Two series of Our World in Data since 1950: how many children die before their fifth birthday, and how many children a woman has. In country after country both fall: the demographic transition. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_result": "both.data"
 },
 "data": {
  "deaths": {
   "title": "Child mortality since 1950, Our World in Data",
   "owid": {
    "chart": "child-mortality-around-the-world"
   },
   "source": "https://ourworldindata.org/grapher/child-mortality-around-the-world.csv?csvType=full&useColumnShortNames=true#owid",
   "read_only": true,
   "licence": "CC BY 4.0; original figures CC BY 3.0 IGO",
   "attribution": "Source: Our World in Data",
   "description": "Share of newborns who die before the age of five, all countries.",
   "definition": {
    "measure": "Child mortality rate, under five",
    "unit": "% of newborns",
    "method": "UN World Population Prospects 2024, estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "births": {
   "title": "Children per woman since 1950, Our World in Data",
   "owid": {
    "chart": "children-per-woman-un"
   },
   "source": "https://ourworldindata.org/grapher/children-per-woman-un.csv?csvType=full&useColumnShortNames=true#owid",
   "read_only": true,
   "licence": "CC BY 4.0; original figures CC BY 3.0 IGO",
   "attribution": "Source: Our World in Data",
   "description": "Total fertility rate, all countries.",
   "definition": {
    "measure": "Total fertility rate",
    "unit": "live births per woman",
    "method": "UN World Population Prospects 2024, estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "A village.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "dying",
      20
     ],
     [
      "children",
      6
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "gen": {
   "title": "Generations",
   "description": "The values of generation along the curve. One row per value.",
   "embedded": {
    "columns": [
     "generation"
    ],
    "rows": [
     [
      0
     ],
     [
      1
     ],
     [
      2
     ],
     [
      3
     ],
     [
      4
     ],
     [
      5
     ],
     [
      6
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
  "id": "owid-fewer-children-die",
  "title": "Our World in Data: fewer children die, and fewer are born",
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
    "id": "gen",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Generations",
    "params": {
     "data": "gen"
    }
   },
   {
    "id": "gen_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Generations, with the constants",
    "inputs": {
     "left": "gen.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "line_g",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "People per generation",
    "inputs": {
     "data": "gen_k.data"
    },
    "params": {
     "name": "people",
     "expr": "100 * (children * (1 - dying / 100) / 2) ** generation"
    }
   },
   {
    "id": "c_gen",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People",
    "inputs": {
     "data": "line_g.data"
    },
    "params": {
     "x": "generation",
     "primary": [
      "people"
     ],
     "type": "line",
     "names": [
      {
       "column": "people",
       "name": "People"
      }
     ],
     "colours": [
      {
       "name": "people",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Your village: 100 people, and their descendants by generation"
    }
   },
   {
    "id": "g4",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After four generations",
    "inputs": {
     "data": "line_g.data"
    },
    "params": {
     "where": [
      {
       "column": "generation",
       "op": "==",
       "value": 4
      }
     ]
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your village",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "alive",
     "expr": "children * (1 - dying / 100)"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your village",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "factor",
     "expr": "alive / 2"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your village",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "needed",
     "expr": "2 / (1 - dying / 100)"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your village",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "mourning",
     "expr": "1 - (1 - dying / 100) ** children"
    }
   },
   {
    "id": "deaths",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Child mortality",
    "params": {
     "data": "deaths",
     "columns": [
      "ref_area",
      "country",
      "is_aggregate",
      "year",
      "mortality_rate__sex_all__age_0_4__variant_estimates"
     ]
    }
   },
   {
    "id": "deaths_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "deaths.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "country",
       "rename": ""
      },
      {
       "column": "year",
       "rename": ""
      },
      {
       "column": "mortality_rate__sex_all__age_0_4__variant_estimates",
       "rename": "child_mortality_rate"
      }
     ]
    }
   },
   {
    "id": "deaths_some",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Six countries",
    "inputs": {
     "data": "deaths_named.data"
    },
    "params": {
     "where": [
      {
       "column": "country",
       "op": "in",
       "value": [
        "Sweden",
        "United States",
        "Brazil",
        "India",
        "South Korea",
        "Nigeria"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "deaths_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country",
    "inputs": {
     "data": "deaths_some.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "country",
     "values": "child_mortality_rate",
     "fn": "first"
    }
   },
   {
    "id": "deaths_sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order of time",
    "inputs": {
     "data": "deaths_wide.data"
    },
    "params": {
     "by": [
      {
       "column": "year"
      }
     ]
    }
   },
   {
    "id": "c_die",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Children who die",
    "inputs": {
     "data": "deaths_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Nigeria",
      "India",
      "Brazil",
      "South Korea",
      "United States",
      "Sweden"
     ],
     "type": "lines",
     "names": [
      {
       "column": "Nigeria",
       "name": "Nigeria"
      },
      {
       "column": "India",
       "name": "India"
      },
      {
       "column": "Brazil",
       "name": "Brazil"
      },
      {
       "column": "South Korea",
       "name": "South Korea"
      },
      {
       "column": "United States",
       "name": "United States"
      },
      {
       "column": "Sweden",
       "name": "Sweden"
      }
     ],
     "colours": [
      {
       "name": "Nigeria",
       "colour": "blue"
      },
      {
       "name": "India",
       "colour": "orange"
      },
      {
       "name": "Brazil",
       "colour": "green"
      },
      {
       "name": "South Korea",
       "colour": "purple"
      },
      {
       "name": "United States",
       "colour": "pink"
      },
      {
       "name": "Sweden",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Children who die before the age of five, %"
    }
   },
   {
    "id": "c_deaths",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Children who die",
    "inputs": {
     "data": "deaths_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Sweden",
      "United States",
      "Brazil",
      "India",
      "South Korea",
      "Nigeria"
     ],
     "type": "lines",
     "title": "Children who die before their fifth birthday, %, since 1950"
    }
   },
   {
    "id": "births",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Children per woman",
    "params": {
     "data": "births",
     "columns": [
      "ref_area",
      "country",
      "is_aggregate",
      "year",
      "fertility_rate__sex_all__age_all__variant_estimates"
     ]
    }
   },
   {
    "id": "births_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "births.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "country",
       "rename": ""
      },
      {
       "column": "is_aggregate",
       "rename": ""
      },
      {
       "column": "year",
       "rename": ""
      },
      {
       "column": "fertility_rate__sex_all__age_all__variant_estimates",
       "rename": "children_per_woman"
      }
     ]
    }
   },
   {
    "id": "births_some",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The same six",
    "inputs": {
     "data": "births_named.data"
    },
    "params": {
     "where": [
      {
       "column": "country",
       "op": "in",
       "value": [
        "Sweden",
        "United States",
        "Brazil",
        "India",
        "South Korea",
        "Nigeria"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "births_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country",
    "inputs": {
     "data": "births_some.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "country",
     "values": "children_per_woman",
     "fn": "first"
    }
   },
   {
    "id": "births_sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order of time",
    "inputs": {
     "data": "births_wide.data"
    },
    "params": {
     "by": [
      {
       "column": "year"
      }
     ]
    }
   },
   {
    "id": "c_get",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Children per woman",
    "inputs": {
     "data": "births_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Nigeria",
      "India",
      "Brazil",
      "South Korea",
      "United States",
      "Sweden"
     ],
     "type": "lines",
     "names": [
      {
       "column": "Nigeria",
       "name": "Nigeria"
      },
      {
       "column": "India",
       "name": "India"
      },
      {
       "column": "Brazil",
       "name": "Brazil"
      },
      {
       "column": "South Korea",
       "name": "South Korea"
      },
      {
       "column": "United States",
       "name": "United States"
      },
      {
       "column": "Sweden",
       "name": "Sweden"
      }
     ],
     "colours": [
      {
       "name": "Nigeria",
       "colour": "blue"
      },
      {
       "name": "India",
       "colour": "orange"
      },
      {
       "name": "Brazil",
       "colour": "green"
      },
      {
       "name": "South Korea",
       "colour": "purple"
      },
      {
       "name": "United States",
       "colour": "pink"
      },
      {
       "name": "Sweden",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Children per woman"
    }
   },
   {
    "id": "b50",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "In 1950",
    "inputs": {
     "data": "births_sorted.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 1950
      }
     ]
    }
   },
   {
    "id": "k50",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "South Korea",
    "inputs": {
     "data": "b50.data"
    },
    "params": {
     "name": "births",
     "expr": "`South Korea`"
    }
   },
   {
    "id": "c_births",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Children who are born",
    "inputs": {
     "data": "births_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Sweden",
      "United States",
      "Brazil",
      "India",
      "South Korea",
      "Nigeria"
     ],
     "type": "lines",
     "title": "Children per woman since 1950"
    }
   },
   {
    "id": "now",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "All countries, 2023",
    "inputs": {
     "data": "births_named.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 2023
      },
      {
       "column": "is_aggregate",
       "op": "==",
       "value": 0
      }
     ],
     "columns": []
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Births and deaths, 2023",
    "inputs": {
     "left": "now.data",
     "right": "deaths_named.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "ref_area",
      "year"
     ],
     "suffix": "_deaths"
    }
   },
   {
    "id": "c_dots",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Children per woman",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "child_mortality_rate",
     "primary": [
      "children_per_woman"
     ],
     "type": "scatter",
     "names": [
      {
       "column": "children_per_woman",
       "name": "Children per woman"
      }
     ],
     "colours": [
      {
       "name": "children_per_woman",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Each dot is a country: children who die before five in %, and children per woman"
    }
   },
   {
    "id": "map_b",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Children per woman",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "region": "ref_area",
     "value": "children_per_woman",
     "level": "country",
     "area": "world",
     "classes": "natural_breaks",
     "n_classes": 6,
     "chart_size": "medium",
     "title": "Children per woman, 2023"
    }
   },
   {
    "id": "few_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Below 2.1 children",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "name": "low",
     "expr": "1 if children_per_woman < 2.1 else 0"
    }
   },
   {
    "id": "few_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every country",
    "inputs": {
     "data": "few_1.data"
    },
    "params": {
     "name": "one",
     "expr": "1 + 0 * low"
    }
   },
   {
    "id": "few",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Countries",
    "inputs": {
     "data": "few_2.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "low",
       "name": "low"
      },
      {
       "fn": "sum",
       "column": "one",
       "name": "countries"
      }
     ]
    }
   },
   {
    "id": "map",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map of the world",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "region": "ref_area",
     "value": "children_per_woman",
     "level": "country",
     "area": "world",
     "classes": "natural_breaks",
     "n_classes": 6,
     "title": "Children per woman, 2023"
    }
   },
   {
    "id": "c_scatter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Both together",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "child_mortality_rate",
     "primary": [
      "children_per_woman"
     ],
     "type": "scatter",
     "title": "Children who die before five (%, across) and children per woman (up), 2023"
    }
   },
   {
    "id": "relation",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "How strong is the relation?",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "dependent": "children_per_woman",
     "predictors": [
      "child_mortality_rate"
     ]
    }
   },
   {
    "id": "r2",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "How much is explained",
    "inputs": {
     "data": "relation.fit"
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
    "id": "page",
    "module": "viz.dashboard",
    "version": "1.0.0",
    "title": "All on one page",
    "params": {
     "items": [
      {
       "step": "c_deaths",
       "width": 1,
       "caption": "Children who die before their fifth birthday, %, since 1950"
      },
      {
       "step": "c_births",
       "width": 1,
       "caption": "Children per woman since 1950"
      },
      {
       "step": "map",
       "width": 2,
       "caption": "Children per woman, 2023"
      },
      {
       "step": "c_scatter",
       "width": 2,
       "caption": "Children who die before five (%, across) and children per woman (up), 2023"
      }
     ],
     "columns": 2,
     "title": "Fewer children die, and fewer are born"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Two centuries ago more than a third of all children died before the age of five, in rich countries too. When that changes, families change with it. This is the demographic transition: first mortality falls and the population grows fast, a generation or more later the number of births falls too, and growth slows down.\n\nWhy births follow is still debated. Parents who can trust that their children live need fewer of them; schooling makes children more expensive and gives women other choices; contraception makes it possible. What stands out is the speed. Sweden had most of its transition behind it in 1950; in South Korea more than a third of the children died then, and fewer than one in twenty by 1974.\n\nThe scatter chart compares countries in one year, the lines follow countries over time. That the same pattern shows in both is a strong hint, not a proof, that one thing leads to the other.\n\nReferences: Our World in Data, Child mortality rate: UN, World Population Prospects (2024); Our World in Data, Fertility rate: UN, World Population Prospects (2024); Notestein, F. W. (1945). Population: The long view. In T. W. Schultz (Ed.), Food for the world. University of Chicago Press\n\nData: Read live from Our World in Data when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Our World in Data: CC BY 4.0; the original figures CC BY 3.0 IGO (UN Population Division). The longer series of child mortality on the same site is not used: part of its figures is copyright UNICEF. Map: Natural Earth (public domain).",
  "theory": "Two centuries ago more than a third of all children died before the age of five, in rich countries too. When that changes, families change with it. This is the demographic transition: first mortality falls and the population grows fast, a generation or more later the number of births falls too, and growth slows down.\n\nWhy births follow is still debated. Parents who can trust that their children live need fewer of them; schooling makes children more expensive and gives women other choices; contraception makes it possible. What stands out is the speed. Sweden had most of its transition behind it in 1950; in South Korea more than a third of the children died then, and fewer than one in twenty by 1974.\n\nThe scatter chart compares countries in one year, the lines follow countries over time. That the same pattern shows in both is a strong hint, not a proof, that one thing leads to the other.",
  "references": [
   "Our World in Data, Child mortality rate: UN, World Population Prospects (2024)",
   "Our World in Data, Fertility rate: UN, World Population Prospects (2024)",
   "Notestein, F. W. (1945). Population: The long view. In T. W. Schultz (Ed.), Food for the world. University of Chicago Press"
  ],
  "exercises": [
   "In which decade did South Korea fall below two children per woman, and when Sweden?",
   "Choose your own six countries in the filter steps and the charts.",
   "How many countries have fewer than 2.1 children per woman, the number at which a population keeps its size?"
  ],
  "data": "Read live from Our World in Data when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Our World in Data: CC BY 4.0; the original figures CC BY 3.0 IGO (UN Population Division). The longer series of child mortality on the same site is not used: part of its figures is copyright UNICEF. Map: Natural Earth (public domain)."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "dying",
    "label": "Children who die before five",
    "cell": {
     "data": "choices",
     "row": {
      "name": "dying"
     },
     "column": "value"
    },
    "min": 0,
    "max": 45,
    "step": 0.5,
    "unit": "%",
    "note": "Start value 20: about India in 1975."
   },
   {
    "id": "children",
    "label": "Children per woman",
    "cell": {
     "data": "choices",
     "row": {
      "name": "children"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 8,
    "step": 0.1,
    "unit": "",
    "note": "Start value 6."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Fewer children die, and then?\n\n*This example was made with AI. It is for educational purposes only.*\n\nSouth Korea, 1950. One in three children does not reach the age of five, and women have {{k50.births | decimals 0 | thousands}} children on average. Now fewer than 1 in 300 die, and women have fewer than one child. All over the world the two lines go down together. If more children live, does the world not get fuller and fuller?\n\n**What you learn here:** what the demographic transition is, and why a country can grow fast just when it has fewer children."
   },
   {
    "type": "chart",
    "step": "c_die"
   },
   {
    "type": "chart",
    "step": "c_get"
   },
   {
    "type": "text",
    "text": "First the deaths fall, then the births. Sweden had most of it behind it in 1950. South Korea did in thirty years what took Sweden more than a century. Nigeria is still in the middle."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nDemographers see four stages everywhere. This is called the **demographic transition**:\n\n1. Many children are born and many die. The population hardly grows.\n2. Clean water, food and vaccines come. Fewer children die, but parents still have as many. **Now it grows fast.**\n3. Parents see that their children live, girls go to school, and there is contraception. Births fall.\n4. Few are born and few die. Growth stops.\n\nWhat counts for growth is how many children **grow up**:\n\n**growing up = children per woman × (1 − share that dies)**\n\nWith two that grow up, a generation replaces itself."
   },
   {
    "type": "text",
    "text": "## Your own village\n\nPredict first, then move the sliders.\n\n1. Stage 1: 45% die and women have 4 children. What happens to the village?\n2. Stage 2: bring the deaths down to 5% and leave the births. How many people are there after four generations?\n3. Stage 4: what must the number of children be to keep the village the same size?\n4. South Korea now: 0.3% and 0.8. How many of the 100 are left after four generations?"
   },
   {
    "type": "sliders",
    "text": "**Children who grow up, per woman:** {{own.alive | decimals 1 | thousands}}, with your choices **{{own.alive | choices | decimals 1 | thousands}}**\n\n**Every generation is:** {{own.factor | decimals 2 | thousands}} times as large, with your choices **{{own.factor | choices | decimals 2 | thousands}} times as large**\n\n**100 people become, after four generations:** {{g4.people | decimals 0 | thousands}}, with your choices **{{g4.people | choices | decimals 0 | thousands}}**\n\n**Chance that a mother loses at least one child:** {{own.mourning | percent | decimals 0 | thousands}}, with your choices **{{own.mourning | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_gen"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe fast growth comes from the gap **between** the two changes. As long as many children die, parents have many. Saving children therefore does not lead to a full world. After one or two generations it leads to smaller families."
   },
   {
    "type": "chart",
    "step": "c_dots"
   },
   {
    "type": "text",
    "text": "Every dot is a country now. The same pattern as over time. The line explains {{r2.value | percent | decimals 0 | thousands}} of the differences."
   },
   {
    "type": "chart",
    "step": "map_b"
   },
   {
    "type": "text",
    "text": "In {{few.low | decimals 0 | thousands}} of the {{few.countries | decimals 0 | thousands}} countries and territories women have fewer than 2.1 children. There the population will shrink in the long run, without migration."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 5 children per woman, 20% die. How many grow up? *(4.)* How many times as large does a generation become? *(Twice.)*\n2. **By hand:** 100 people double every generation. How many after four generations? *(1,600.)*\n3. **Look it up:** how many brothers and sisters did your great-grandparents have? How many of them grew up?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nIn the village only children under five die, and everybody else grows old. We count generations, not years, and nobody moves. Part of the figures from before 1980 are estimates."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Our World in Data, child mortality and fertility, based on United Nations, World Population Prospects (2024), CC BY 4.0.\n\n**The theory**\n\n- Our World in Data, [Demographic transition](https://ourworldindata.org/demographic-transition). Why fast growth is temporary.\n- Our World in Data, [The global decline of the fertility rate](https://ourworldindata.org/global-decline-fertility-rate).\n\n**Going further**\n\n- Our World in Data, [One in three Dutch children died before the age of five](https://ourworldindata.org/data-insights/less-than-200-years-ago-one-in-three-dutch-children-died-before-the-age-of-five). Less than 200 years ago.\n- The example 'Travel through a century of families': one country, year by year."
   }
  ],
  "questions": [
   {
    "question": "Why 2.1 and not 2?",
    "answer": "A few children do not become adults, and slightly more boys than girls are born. Together that makes 2.1."
   },
   {
    "question": "Why does a country go on growing when births have fallen?",
    "answer": "Because there are many young people from earlier who still have to have children. That is called momentum. It takes about sixty years."
   },
   {
    "question": "Does this prove that fewer deaths lead to fewer births?",
    "answer": "Not by itself. Schooling, money and contraception come at the same time. But almost nowhere did births fall for long without fewer children dying."
   }
  ],
  "tour": {
   "title": "Our World in Data: fewer children die, and fewer are born: a short tour",
   "steps": [
    {
     "title": "Our World in Data: fewer children die, and fewer are born",
     "text": "Two series of Our World in Data since 1950: how many children die before their fifth birthday, and how many children a woman has. In country after country both fall: the demographic transition.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Two centuries ago more than a third of all children died before the age of five, in rich countries too. When that changes, families change with it. This is the demographic transition: first mortality falls and the population grows fast, a generation or more later the number of births falls too, and growth slows down.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "All on one page",
     "text": "Open the last step of the pipeline, All on one page: the charts of this example together, with the map if it has one.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "relation"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. In which decade did South Korea fall below two children per woman, and when Sweden?\n2. Choose your own six countries in the filter steps and the charts.\n3. How many countries have fewer than 2.1 children per woman, the number at which a population keeps its size?"
    }
   ]
  }
 }
}
