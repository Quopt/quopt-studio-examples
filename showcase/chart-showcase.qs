{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "chart-showcase",
 "title": "Chart showcase: every chart type",
 "version": 1,
 "field": "showcase",
 "description": "Every chart type of the Chart step, each with the data it suits: lines, steps and areas over time, bars and columns, stacks, floating bars and bands, scatter and bubbles, a heatmap of correlations, a radar profile, pie, doughnut and polar charts, a population pyramid, a waterfall and the band of a Monte Carlo run. This example was made with AI. It is for educational purposes only.",
 "data": {
  "monthly": {
   "title": "Sales per month by region",
   "description": "Sales in thousands of euro per region; visitors in thousands (another unit, so on a second axis).",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "month",
     "north",
     "south",
     "west",
     "visitors"
    ],
    "rows": [
     [
      1,
      120,
      90,
      60,
      8.1
     ],
     [
      2,
      132,
      95,
      64,
      8.4
     ],
     [
      3,
      150,
      110,
      70,
      9.6
     ],
     [
      4,
      171,
      125,
      82,
      11.0
     ],
     [
      5,
      190,
      150,
      95,
      12.9
     ],
     [
      6,
      214,
      180,
      104,
      15.2
     ],
     [
      7,
      230,
      205,
      118,
      17.4
     ],
     [
      8,
      226,
      210,
      120,
      17.6
     ],
     [
      9,
      199,
      175,
      102,
      14.3
     ],
     [
      10,
      170,
      140,
      88,
      11.8
     ],
     [
      11,
      141,
      105,
      71,
      9.4
     ],
     [
      12,
      128,
      96,
      65,
      8.6
     ]
    ]
   }
  },
  "stock": {
   "title": "Stock level per week",
   "description": "Units in stock: 6 go out each week, and 40 come in when the stock falls below 12.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "week",
     "stock"
    ],
    "rows": [
     [
      1,
      34
     ],
     [
      2,
      28
     ],
     [
      3,
      22
     ],
     [
      4,
      16
     ],
     [
      5,
      50
     ],
     [
      6,
      44
     ],
     [
      7,
      38
     ],
     [
      8,
      32
     ],
     [
      9,
      26
     ],
     [
      10,
      20
     ],
     [
      11,
      14
     ],
     [
      12,
      48
     ],
     [
      13,
      42
     ],
     [
      14,
      36
     ],
     [
      15,
      30
     ],
     [
      16,
      24
     ],
     [
      17,
      18
     ],
     [
      18,
      12
     ],
     [
      19,
      46
     ],
     [
      20,
      40
     ],
     [
      21,
      34
     ],
     [
      22,
      28
     ],
     [
      23,
      22
     ],
     [
      24,
      16
     ],
     [
      25,
      50
     ],
     [
      26,
      44
     ]
    ]
   }
  },
  "quarters": {
   "title": "Sales per quarter by region",
   "description": "Sales in thousands of euro; the margin in percent.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "quarter",
     "north",
     "south",
     "west",
     "margin_pct"
    ],
    "rows": [
     [
      "Q1",
      402,
      295,
      194,
      11.2
     ],
     [
      "Q2",
      575,
      455,
      281,
      13.9
     ],
     [
      "Q3",
      655,
      590,
      340,
      15.1
     ],
     [
      "Q4",
      439,
      341,
      224,
      12.0
     ]
    ]
   }
  },
  "climate": {
   "title": "Temperature per month",
   "description": "Mean daily lowest, highest and mean temperature in °C, for a temperate climate.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "month",
     "low",
     "high",
     "mean"
    ],
    "rows": [
     [
      "Jan",
      -3.1,
      5.2,
      1.4
     ],
     [
      "Feb",
      -3.4,
      6.3,
      1.6
     ],
     [
      "Mar",
      -0.9,
      10.1,
      4.6
     ],
     [
      "Apr",
      2.1,
      14.6,
      8.4
     ],
     [
      "May",
      6.0,
      18.9,
      12.6
     ],
     [
      "Jun",
      9.2,
      21.6,
      15.6
     ],
     [
      "Jul",
      11.4,
      23.9,
      17.7
     ],
     [
      "Aug",
      11.0,
      23.6,
      17.3
     ],
     [
      "Sep",
      8.3,
      19.8,
      14.1
     ],
     [
      "Oct",
      4.9,
      14.7,
      9.9
     ],
     [
      "Nov",
      1.4,
      9.2,
      5.3
     ],
     [
      "Dec",
      -1.6,
      6.0,
      2.2
     ]
    ]
   }
  },
  "climate_num": {
   "title": "Temperature per numbered month",
   "description": "The same temperatures with the months as numbers 1–12, for a band.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "month",
     "mean",
     "low",
     "high"
    ],
    "rows": [
     [
      1,
      1.4,
      -3.1,
      5.2
     ],
     [
      2,
      1.6,
      -3.4,
      6.3
     ],
     [
      3,
      4.6,
      -0.9,
      10.1
     ],
     [
      4,
      8.4,
      2.1,
      14.6
     ],
     [
      5,
      12.6,
      6.0,
      18.9
     ],
     [
      6,
      15.6,
      9.2,
      21.6
     ],
     [
      7,
      17.7,
      11.4,
      23.9
     ],
     [
      8,
      17.3,
      11.0,
      23.6
     ],
     [
      9,
      14.1,
      8.3,
      19.8
     ],
     [
      10,
      9.9,
      4.9,
      14.7
     ],
     [
      11,
      5.3,
      1.4,
      9.2
     ],
     [
      12,
      2.2,
      -1.6,
      6.0
     ]
    ]
   }
  },
  "countries": {
   "title": "Countries",
   "description": "Ten invented countries: income per head in dollars, life expectancy in years, population in millions, children per woman.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "country",
     "gdp_per_capita",
     "life_expectancy",
     "population",
     "fertility"
    ],
    "rows": [
     [
      "Arland",
      12000,
      71.2,
      38,
      4.1
     ],
     [
      "Belmar",
      18500,
      74.0,
      12,
      3.5
     ],
     [
      "Corvia",
      26000,
      76.8,
      65,
      2.9
     ],
     [
      "Dunsk",
      33000,
      79.1,
      9,
      2.2
     ],
     [
      "Elvar",
      41000,
      81.0,
      21,
      1.8
     ],
     [
      "Fenmoor",
      47000,
      82.3,
      5,
      1.6
     ],
     [
      "Galt",
      8000,
      66.5,
      110,
      5.2
     ],
     [
      "Hesper",
      55000,
      82.9,
      44,
      1.5
     ],
     [
      "Istra",
      22000,
      75.4,
      31,
      3.1
     ],
     [
      "Jorvik",
      61000,
      83.4,
      7,
      1.4
     ]
    ]
   }
  },
  "skills": {
   "title": "Skill scores",
   "description": "Scores from 0 to 10.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "skill",
     "team_a",
     "team_b"
    ],
    "rows": [
     [
      "Speed",
      7,
      5
     ],
     [
      "Accuracy",
      6,
      9
     ],
     [
      "Teamwork",
      8,
      7
     ],
     [
      "Planning",
      4,
      8
     ],
     [
      "Creativity",
      9,
      5
     ],
     [
      "Stamina",
      6,
      6
     ]
    ]
   }
  },
  "energy": {
   "title": "Electricity by source",
   "description": "Share of the electricity produced, in percent.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "source",
     "share"
    ],
    "rows": [
     [
      "Wind",
      31.0
     ],
     [
      "Solar",
      18.5
     ],
     [
      "Gas",
      24.0
     ],
     [
      "Nuclear",
      9.5
     ],
     [
      "Hydro",
      6.0
     ],
     [
      "Biomass",
      5.0
     ],
     [
      "Coal",
      4.0
     ],
     [
      "Other",
      2.0
     ]
    ]
   }
  },
  "pyramid": {
   "title": "Population by age and sex",
   "description": "Percent of the population per ten-year age group.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "age",
     "men",
     "women"
    ],
    "rows": [
     [
      "0–9",
      5.1,
      4.9
     ],
     [
      "10–19",
      5.4,
      5.2
     ],
     [
      "20–29",
      6.2,
      6.0
     ],
     [
      "30–39",
      6.8,
      6.6
     ],
     [
      "40–49",
      6.5,
      6.4
     ],
     [
      "50–59",
      6.9,
      7.0
     ],
     [
      "60–69",
      5.8,
      6.1
     ],
     [
      "70–79",
      3.9,
      4.6
     ],
     [
      "80–89",
      1.6,
      2.6
     ],
     [
      "90–99",
      0.3,
      0.8
     ]
    ]
   }
  },
  "bridge": {
   "title": "From revenue to profit",
   "description": "Thousands of euro: revenue, costs (negative) and a subsidy.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "item",
     "amount"
    ],
    "rows": [
     [
      "Revenue",
      1200
     ],
     [
      "Materials",
      -430
     ],
     [
      "Staff",
      -380
     ],
     [
      "Energy",
      -95
     ],
     [
      "Marketing",
      -60
     ],
     [
      "Subsidy",
      45
     ],
     [
      "Tax",
      -70
     ]
    ]
   }
  },
  "equations": {
   "title": "Equations",
   "description": "A savings account: deposits and a yearly return.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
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
      "balance",
      "stock",
      "10000",
      "deposits, interest",
      "",
      "",
      "Savings",
      "euro",
      "Savings balance"
     ],
     [
      "deposits",
      "flow",
      "monthly_deposit * 12",
      "",
      "",
      "",
      "Savings",
      "euro/year",
      "Deposits per year"
     ],
     [
      "interest",
      "flow",
      "balance * average_return",
      "",
      "",
      "",
      "Savings",
      "euro/year",
      "Return per year"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "monthly_deposit",
      250,
      "Deposit per month"
     ],
     [
      "average_return",
      0.05,
      "Average yearly return"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": []
   }
  },
  "renewables": {
   "title": "Renewable energy by country",
   "description": "Share of renewable energy in gross final energy consumption, %. The row EU27_2020 is the EU as a whole, not a country.",
   "attribution": "Eurostat, nrg_ind_ren (share of renewable energy in gross final energy consumption), 2023, updated 2026-12-18",
   "licence": "CC BY 4.0",
   "embedded": {
    "columns": [
     "geo",
     "country",
     "renewables_pct"
    ],
    "rows": [
     [
      "AL",
      "Albania",
      46.6
     ],
     [
      "AT",
      "Austria",
      41.6
     ],
     [
      "BA",
      "Bosnia and Herzegovina",
      40.0
     ],
     [
      "BE",
      "Belgium",
      14.7
     ],
     [
      "BG",
      "Bulgaria",
      23.2
     ],
     [
      "CY",
      "Cyprus",
      20.2
     ],
     [
      "CZ",
      "Czechia",
      18.6
     ],
     [
      "DE",
      "Germany",
      21.5
     ],
     [
      "DK",
      "Denmark",
      43.7
     ],
     [
      "EE",
      "Estonia",
      41.0
     ],
     [
      "EL",
      "Greece",
      25.3
     ],
     [
      "ES",
      "Spain",
      25.0
     ],
     [
      "EU27_2020",
      "European Union - 27 countries (from 2020)",
      24.6
     ],
     [
      "FI",
      "Finland",
      50.8
     ],
     [
      "FR",
      "France",
      22.5
     ],
     [
      "GE",
      "Georgia",
      19.9
     ],
     [
      "HR",
      "Croatia",
      28.1
     ],
     [
      "HU",
      "Hungary",
      17.1
     ],
     [
      "IE",
      "Ireland",
      15.2
     ],
     [
      "IS",
      "Iceland",
      79.4
     ],
     [
      "IT",
      "Italy",
      19.2
     ],
     [
      "LT",
      "Lithuania",
      31.9
     ],
     [
      "LU",
      "Luxembourg",
      14.3
     ],
     [
      "LV",
      "Latvia",
      43.2
     ],
     [
      "MD",
      "Moldova",
      23.0
     ],
     [
      "ME",
      "Montenegro",
      40.9
     ],
     [
      "MK",
      "North Macedonia",
      20.2
     ],
     [
      "MT",
      "Malta",
      15.4
     ],
     [
      "NL",
      "Netherlands",
      17.6
     ],
     [
      "NO",
      "Norway",
      76.7
     ],
     [
      "PL",
      "Poland",
      16.7
     ],
     [
      "PT",
      "Portugal",
      35.2
     ],
     [
      "RO",
      "Romania",
      25.8
     ],
     [
      "RS",
      "Serbia",
      25.4
     ],
     [
      "SE",
      "Sweden",
      66.4
     ],
     [
      "SI",
      "Slovenia",
      25.1
     ],
     [
      "SK",
      "Slovakia",
      17.0
     ],
     [
      "XK",
      "Kosovo*",
      20.2
     ]
    ]
   }
  },
  "life": {
   "title": "Life expectancy by country",
   "description": "Life expectancy at birth in years; the World Bank's regional aggregates are left out. The very low value of the Central African Republic (18.8) is as the World Bank publishes it: check such an outlier at the source before you use it.",
   "attribution": "World Bank, World Development Indicators SP.DYN.LE00.IN (life expectancy at birth), 2022, updated 2026-12-16",
   "licence": "CC BY 4.0",
   "embedded": {
    "columns": [
     "iso3",
     "country",
     "life_expectancy"
    ],
    "rows": [
     [
      "ABW",
      "Aruba",
      76.2
     ],
     [
      "AFG",
      "Afghanistan",
      65.6
     ],
     [
      "AGO",
      "Angola",
      64.2
     ],
     [
      "ALB",
      "Albania",
      78.8
     ],
     [
      "AND",
      "Andorra",
      84.0
     ],
     [
      "ARE",
      "United Arab Emirates",
      80.5
     ],
     [
      "ARG",
      "Argentina",
      75.8
     ],
     [
      "ARM",
      "Armenia",
      74.8
     ],
     [
      "ASM",
      "American Samoa",
      72.8
     ],
     [
      "ATG",
      "Antigua and Barbuda",
      77.5
     ],
     [
      "AUS",
      "Australia",
      83.2
     ],
     [
      "AUT",
      "Austria",
      81.3
     ],
     [
      "AZE",
      "Azerbaijan",
      74.1
     ],
     [
      "BDI",
      "Burundi",
      62.9
     ],
     [
      "BEL",
      "Belgium",
      81.7
     ],
     [
      "BEN",
      "Benin",
      60.5
     ],
     [
      "BFA",
      "Burkina Faso",
      60.7
     ],
     [
      "BGD",
      "Bangladesh",
      74.3
     ],
     [
      "BGR",
      "Bulgaria",
      74.2
     ],
     [
      "BHR",
      "Bahrain",
      81.0
     ],
     [
      "BHS",
      "Bahamas, The",
      74.5
     ],
     [
      "BIH",
      "Bosnia and Herzegovina",
      76.8
     ],
     [
      "BLR",
      "Belarus",
      74.1
     ],
     [
      "BLZ",
      "Belize",
      72.2
     ],
     [
      "BMU",
      "Bermuda",
      82.1
     ],
     [
      "BOL",
      "Bolivia",
      67.4
     ],
     [
      "BRA",
      "Brazil",
      74.9
     ],
     [
      "BRB",
      "Barbados",
      75.7
     ],
     [
      "BRN",
      "Brunei Darussalam",
      72.9
     ],
     [
      "BTN",
      "Bhutan",
      72.8
     ],
     [
      "BWA",
      "Botswana",
      68.7
     ],
     [
      "CAF",
      "Central African Republic",
      18.8
     ],
     [
      "CAN",
      "Canada",
      81.1
     ],
     [
      "CHE",
      "Switzerland",
      83.6
     ],
     [
      "CHL",
      "Chile",
      79.2
     ],
     [
      "CHN",
      "China",
      78.2
     ],
     [
      "CIV",
      "Cote d'Ivoire",
      61.6
     ],
     [
      "CMR",
      "Cameroon",
      62.4
     ],
     [
      "COD",
      "Congo, Dem. Rep.",
      61.0
     ],
     [
      "COG",
      "Congo, Rep.",
      65
     ],
     [
      "COL",
      "Colombia",
      76.5
     ],
     [
      "COM",
      "Comoros",
      66.5
     ],
     [
      "CPV",
      "Cabo Verde",
      75.9
     ],
     [
      "CRI",
      "Costa Rica",
      79.3
     ],
     [
      "CUB",
      "Cuba",
      77.6
     ],
     [
      "CUW",
      "Curacao",
      76.7
     ],
     [
      "CYM",
      "Cayman Islands",
      80.0
     ],
     [
      "CYP",
      "Cyprus",
      80.4
     ],
     [
      "CZE",
      "Czechia",
      78.9
     ],
     [
      "DEU",
      "Germany",
      80.6
     ],
     [
      "DJI",
      "Djibouti",
      65.5
     ],
     [
      "DMA",
      "Dominica",
      71.1
     ],
     [
      "DNK",
      "Denmark",
      81.3
     ],
     [
      "DOM",
      "Dominican Republic",
      74.2
     ],
     [
      "DZA",
      "Algeria",
      76.1
     ],
     [
      "ECU",
      "Ecuador",
      76.6
     ],
     [
      "EGY",
      "Egypt, Arab Rep.",
      71.0
     ],
     [
      "ERI",
      "Eritrea",
      67.8
     ],
     [
      "ESP",
      "Spain",
      83.1
     ],
     [
      "EST",
      "Estonia",
      77.8
     ],
     [
      "ETH",
      "Ethiopia",
      66.9
     ],
     [
      "FIN",
      "Finland",
      81.2
     ],
     [
      "FJI",
      "Fiji",
      67.1
     ],
     [
      "FRA",
      "France",
      82.1
     ],
     [
      "FRO",
      "Faroe Islands",
      82.8
     ],
     [
      "FSM",
      "Micronesia, Fed. Sts.",
      67.0
     ],
     [
      "GAB",
      "Gabon",
      67.7
     ],
     [
      "GBR",
      "United Kingdom",
      81.0
     ],
     [
      "GEO",
      "Georgia",
      74.1
     ],
     [
      "GHA",
      "Ghana",
      65.2
     ],
     [
      "GIN",
      "Guinea",
      60.4
     ],
     [
      "GMB",
      "Gambia, The",
      64.9
     ],
     [
      "GNB",
      "Guinea-Bissau",
      63.6
     ],
     [
      "GNQ",
      "Equatorial Guinea",
      63.4
     ],
     [
      "GRC",
      "Greece",
      80.8
     ],
     [
      "GRD",
      "Grenada",
      75.2
     ],
     [
      "GRL",
      "Greenland",
      71.2
     ],
     [
      "GTM",
      "Guatemala",
      71.2
     ],
     [
      "GUM",
      "Guam",
      77.1
     ],
     [
      "GUY",
      "Guyana",
      69.9
     ],
     [
      "HKG",
      "Hong Kong SAR, China",
      83.7
     ],
     [
      "HND",
      "Honduras",
      72.7
     ],
     [
      "HRV",
      "Croatia",
      77.6
     ],
     [
      "HTI",
      "Haiti",
      63.9
     ],
     [
      "HUN",
      "Hungary",
      75.9
     ],
     [
      "IDN",
      "Indonesia",
      70.9
     ],
     [
      "IMN",
      "Isle of Man",
      81.0
     ],
     [
      "IND",
      "India",
      71.7
     ],
     [
      "IRL",
      "Ireland",
      82.5
     ],
     [
      "IRN",
      "Iran, Islamic Rep.",
      76.8
     ],
     [
      "IRQ",
      "Iraq",
      72.0
     ],
     [
      "ISL",
      "Iceland",
      82.1
     ],
     [
      "ISR",
      "Israel",
      82.7
     ],
     [
      "ITA",
      "Italy",
      82.7
     ],
     [
      "JAM",
      "Jamaica",
      71.5
     ],
     [
      "JOR",
      "Jordan",
      77.1
     ],
     [
      "JPN",
      "Japan",
      84.0
     ],
     [
      "KAZ",
      "Kazakhstan",
      73.5
     ],
     [
      "KEN",
      "Kenya",
      63.5
     ],
     [
      "KGZ",
      "Kyrgyz Republic",
      72.0
     ],
     [
      "KHM",
      "Cambodia",
      70.5
     ],
     [
      "KIR",
      "Kiribati",
      66.3
     ],
     [
      "KNA",
      "St. Kitts and Nevis",
      70.3
     ],
     [
      "KOR",
      "Korea, Rep.",
      82.7
     ],
     [
      "KWT",
      "Kuwait",
      80.6
     ],
     [
      "LAO",
      "Lao PDR",
      68.7
     ],
     [
      "LBN",
      "Lebanon",
      78.0
     ],
     [
      "LBR",
      "Liberia",
      61.9
     ],
     [
      "LBY",
      "Libya",
      74.5
     ],
     [
      "LCA",
      "St. Lucia",
      72.7
     ],
     [
      "LIE",
      "Liechtenstein",
      84.1
     ],
     [
      "LKA",
      "Sri Lanka",
      77.3
     ],
     [
      "LSO",
      "Lesotho",
      56.8
     ],
     [
      "LTU",
      "Lithuania",
      75.6
     ],
     [
      "LUX",
      "Luxembourg",
      82.9
     ],
     [
      "LVA",
      "Latvia",
      74.3
     ],
     [
      "MAC",
      "Macao SAR, China",
      83.1
     ],
     [
      "MAF",
      "St. Martin (French part)",
      80.2
     ],
     [
      "MAR",
      "Morocco",
      75.2
     ],
     [
      "MCO",
      "Monaco",
      85.7
     ],
     [
      "MDA",
      "Moldova",
      71.5
     ],
     [
      "MDG",
      "Madagascar",
      63.1
     ],
     [
      "MDV",
      "Maldives",
      80.8
     ],
     [
      "MEX",
      "Mexico",
      74.0
     ],
     [
      "MHL",
      "Marshall Islands",
      66.7
     ],
     [
      "MKD",
      "North Macedonia",
      74.4
     ],
     [
      "MLI",
      "Mali",
      60.0
     ],
     [
      "MLT",
      "Malta",
      82.3
     ],
     [
      "MMR",
      "Myanmar",
      66.5
     ],
     [
      "MNE",
      "Montenegro",
      76.2
     ],
     [
      "MNG",
      "Mongolia",
      71.9
     ],
     [
      "MNP",
      "Northern Mariana Islands",
      78.5
     ],
     [
      "MOZ",
      "Mozambique",
      63.0
     ],
     [
      "MRT",
      "Mauritania",
      68.3
     ],
     [
      "MUS",
      "Mauritius",
      73.5
     ],
     [
      "MWI",
      "Malawi",
      66.0
     ],
     [
      "MYS",
      "Malaysia",
      75.4
     ],
     [
      "NAM",
      "Namibia",
      64.2
     ],
     [
      "NCL",
      "New Caledonia",
      77.7
     ],
     [
      "NER",
      "Niger",
      60.4
     ],
     [
      "NGA",
      "Nigeria",
      54.1
     ],
     [
      "NIC",
      "Nicaragua",
      74.5
     ],
     [
      "NLD",
      "Netherlands",
      81.6
     ],
     [
      "NOR",
      "Norway",
      82.5
     ],
     [
      "NPL",
      "Nepal",
      70.1
     ],
     [
      "NRU",
      "Naoero",
      61.9
     ],
     [
      "NZL",
      "New Zealand",
      82.0
     ],
     [
      "OMN",
      "Oman",
      77.9
     ],
     [
      "PAK",
      "Pakistan",
      67.4
     ],
     [
      "PAN",
      "Panama",
      79.3
     ],
     [
      "PER",
      "Peru",
      76.8
     ],
     [
      "PHL",
      "Philippines",
      69.5
     ],
     [
      "PLW",
      "Palau",
      68.9
     ],
     [
      "PNG",
      "Papua New Guinea",
      65.3
     ],
     [
      "POL",
      "Poland",
      77.2
     ],
     [
      "PRI",
      "Puerto Rico (US)",
      79.4
     ],
     [
      "PRK",
      "Korea, Dem. People's Rep.",
      73.6
     ],
     [
      "PRT",
      "Portugal",
      81.6
     ],
     [
      "PRY",
      "Paraguay",
      72.3
     ],
     [
      "PSE",
      "West Bank and Gaza",
      76.7
     ],
     [
      "PYF",
      "French Polynesia",
      83.9
     ],
     [
      "QAT",
      "Qatar",
      81.9
     ],
     [
      "ROU",
      "Romania",
      75.2
     ],
     [
      "RUS",
      "Russian Federation",
      72.5
     ],
     [
      "RWA",
      "Rwanda",
      67.5
     ],
     [
      "SAU",
      "Saudi Arabia",
      77.3
     ],
     [
      "SDN",
      "Sudan",
      65.7
     ],
     [
      "SEN",
      "Senegal",
      67.8
     ],
     [
      "SGP",
      "Singapore",
      82.9
     ],
     [
      "SLB",
      "Solomon Islands",
      70.4
     ],
     [
      "SLE",
      "Sierra Leone",
      61.3
     ],
     [
      "SLV",
      "El Salvador",
      72.0
     ],
     [
      "SMR",
      "San Marino",
      85.7
     ],
     [
      "SOM",
      "Somalia, Fed. Rep.",
      53.9
     ],
     [
      "SRB",
      "Serbia",
      75.2
     ],
     [
      "SSD",
      "South Sudan",
      57.2
     ],
     [
      "STP",
      "Sao Tome and Principe",
      69.2
     ],
     [
      "SUR",
      "Suriname",
      73.3
     ],
     [
      "SVK",
      "Slovak Republic",
      77.0
     ],
     [
      "SVN",
      "Slovenia",
      81.3
     ],
     [
      "SWE",
      "Sweden",
      83.1
     ],
     [
      "SWZ",
      "Eswatini",
      63.0
     ],
     [
      "SXM",
      "Sint Maarten (Dutch part)",
      76.2
     ],
     [
      "SYC",
      "Seychelles",
      74.5
     ],
     [
      "SYR",
      "Syrian Arab Republic",
      72.8
     ],
     [
      "TCA",
      "Turks and Caicos Islands",
      77.9
     ],
     [
      "TCD",
      "Chad",
      54.5
     ],
     [
      "TGO",
      "Togo",
      62.3
     ],
     [
      "THA",
      "Thailand",
      75.3
     ],
     [
      "TJK",
      "Tajikistan",
      71.6
     ],
     [
      "TKM",
      "Turkmenistan",
      69.9
     ],
     [
      "TLS",
      "Timor-Leste",
      67.4
     ],
     [
      "TON",
      "Tonga",
      72.6
     ],
     [
      "TTO",
      "Trinidad and Tobago",
      73.3
     ],
     [
      "TUN",
      "Tunisia",
      76.0
     ],
     [
      "TUR",
      "Turkiye",
      77.6
     ],
     [
      "TUV",
      "Tuvalu",
      66.9
     ],
     [
      "TZA",
      "Tanzania",
      66.9
     ],
     [
      "UGA",
      "Uganda",
      67.7
     ],
     [
      "UKR",
      "Ukraine",
      72.7
     ],
     [
      "URY",
      "Uruguay",
      76.5
     ],
     [
      "USA",
      "United States",
      77.4
     ],
     [
      "UZB",
      "Uzbekistan",
      72.1
     ],
     [
      "VCT",
      "St. Vincent and the Grenadines",
      71.2
     ],
     [
      "VEN",
      "Venezuela, RB",
      72.6
     ],
     [
      "VGB",
      "British Virgin Islands",
      77.2
     ],
     [
      "VIR",
      "Virgin Islands (U.S.)",
      80.3
     ],
     [
      "VNM",
      "Viet Nam",
      74.5
     ],
     [
      "VUT",
      "Vanuatu",
      71.3
     ],
     [
      "WSM",
      "Samoa",
      71.5
     ],
     [
      "XKX",
      "Kosovo",
      77.6
     ],
     [
      "YEM",
      "Yemen, Rep.",
      68.0
     ],
     [
      "ZAF",
      "South Africa",
      65.5
     ],
     [
      "ZMB",
      "Zambia",
      65.3
     ],
     [
      "ZWE",
      "Zimbabwe",
      62.4
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Sales of two years, and where the axis begins.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "last_year",
      100
     ],
     [
      "this_year",
      103
     ],
     [
      "cut",
      0
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "votes": {
   "title": "Votes",
   "description": "Votes for four parties, moved by the sliders.",
   "embedded": {
    "columns": [
     "party",
     "votes"
    ],
    "rows": [
     [
      "A",
      26
     ],
     [
      "B",
      24
     ],
     [
      "C",
      23
     ],
     [
      "D",
      27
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
  "id": "chart-showcase",
  "title": "Chart showcase: every chart type",
  "steps": [
   {
    "id": "votes",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Votes",
    "params": {
     "data": "votes"
    }
   },
   {
    "id": "c_votes",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Votes",
    "inputs": {
     "data": "votes.data"
    },
    "params": {
     "x": "party",
     "primary": [
      "votes"
     ],
     "type": "column",
     "names": [
      {
       "column": "votes",
       "name": "Votes"
      }
     ],
     "colours": [
      {
       "name": "votes",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "The same votes as bars"
    }
   },
   {
    "id": "c_votes_pie",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The votes as a pie",
    "inputs": {
     "data": "votes.data"
    },
    "params": {
     "x": "party",
     "primary": [
      "votes"
     ],
     "type": "pie",
     "chart_size": "medium",
     "title": "The votes as a pie"
    }
   },
   {
    "id": "votes_s",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The largest and the second",
    "inputs": {
     "data": "votes.data"
    },
    "params": {
     "order_by": "votes",
     "n": 2
    }
   },
   {
    "id": "gap",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The lead of the winner",
    "inputs": {
     "data": "votes_s.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "votes",
       "name": "first"
      }
     ]
    }
   },
   {
    "id": "gap_2",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The second",
    "inputs": {
     "data": "votes_s.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "votes",
       "name": "second"
      }
     ]
    }
   },
   {
    "id": "lead_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Winner and second",
    "inputs": {
     "left": "gap.data",
     "right": "gap_2.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "lead",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The lead",
    "inputs": {
     "data": "lead_j.data"
    },
    "params": {
     "name": "lead",
     "expr": "first - second"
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
    "id": "cut_n_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How the bars are drawn",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "bar_last",
     "expr": "last_year - cut"
    }
   },
   {
    "id": "cut_n_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How the bars are drawn",
    "inputs": {
     "data": "cut_n_1.data"
    },
    "params": {
     "name": "bar_this",
     "expr": "this_year - cut"
    }
   },
   {
    "id": "cut_n_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How the bars are drawn",
    "inputs": {
     "data": "cut_n_2.data"
    },
    "params": {
     "name": "real",
     "expr": "(this_year / last_year - 1) * 100"
    }
   },
   {
    "id": "cut_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How the bars are drawn",
    "inputs": {
     "data": "cut_n_3.data"
    },
    "params": {
     "name": "looks",
     "expr": "bar_this / bar_last"
    }
   },
   {
    "id": "cut_r",
    "module": "data.unpivot",
    "version": "1.0.0",
    "title": "Two bars",
    "inputs": {
     "data": "cut_n.data"
    },
    "params": {
     "keep": [],
     "columns": [
      "bar_last",
      "bar_this"
     ],
     "key_name": "bar",
     "value_name": "height"
    }
   },
   {
    "id": "cut_t",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "With their names",
    "inputs": {
     "data": "cut_r.data"
    },
    "params": {
     "column": "bar",
     "mapping": [
      {
       "from": "bar_last",
       "to": "Last year"
      },
      {
       "from": "bar_this",
       "to": "This year"
      }
     ],
     "into": "year"
    }
   },
   {
    "id": "c_cut",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "How tall the bar is drawn",
    "inputs": {
     "data": "cut_t.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "height"
     ],
     "type": "column",
     "names": [
      {
       "column": "height",
       "name": "How tall the bar is drawn"
      }
     ],
     "colours": [
      {
       "name": "height",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Sales: how tall the bars are drawn"
    }
   },
   {
    "id": "monthly",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "monthly"
    },
    "title": "Monthly sales"
   },
   {
    "id": "c_line",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Line",
    "inputs": {
     "data": "monthly.data"
    },
    "params": {
     "x": "month",
     "primary": [
      "north",
      "south",
      "west"
     ],
     "type": "line",
     "title": "line: one small chart per column",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_lines",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Lines",
    "inputs": {
     "data": "monthly.data"
    },
    "params": {
     "x": "month",
     "primary": [
      "north",
      "south",
      "west",
      "visitors"
     ],
     "type": "lines",
     "y2": [
      "visitors"
     ],
     "title": "lines: all regions in one chart, visitors on a second axis (y2)",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_area",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Area",
    "inputs": {
     "data": "monthly.data"
    },
    "params": {
     "x": "month",
     "primary": [
      "north"
     ],
     "type": "area",
     "title": "area: the amount under the line",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_stacked_area",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Stacked area",
    "inputs": {
     "data": "monthly.data"
    },
    "params": {
     "x": "month",
     "primary": [
      "north",
      "south",
      "west"
     ],
     "type": "stacked_area",
     "title": "stacked_area: the regions add up to the total",
     "chart_size": "medium"
    }
   },
   {
    "id": "stock",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "stock"
    },
    "title": "Stock"
   },
   {
    "id": "c_step",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Step",
    "inputs": {
     "data": "stock.data"
    },
    "params": {
     "x": "week",
     "primary": [
      "stock"
     ],
     "type": "step",
     "title": "step: a level that jumps (a delivery comes in)",
     "chart_size": "medium"
    }
   },
   {
    "id": "quarters",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "quarters"
    },
    "title": "Quarterly sales"
   },
   {
    "id": "c_column",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Column",
    "inputs": {
     "data": "quarters.data"
    },
    "params": {
     "x": "quarter",
     "primary": [
      "north",
      "south",
      "west"
     ],
     "type": "column",
     "title": "column: upright bars side by side",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_bar",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Bar",
    "inputs": {
     "data": "quarters.data"
    },
    "params": {
     "x": "quarter",
     "primary": [
      "north",
      "south",
      "west"
     ],
     "type": "bar",
     "title": "bar: lying bars, easy to read with long labels",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_stacked_bar",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Stacked bar",
    "inputs": {
     "data": "quarters.data"
    },
    "params": {
     "x": "quarter",
     "primary": [
      "north",
      "south",
      "west"
     ],
     "type": "stacked_bar",
     "title": "stacked_bar: parts of each quarter's total",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_combo",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Combo",
    "inputs": {
     "data": "quarters.data"
    },
    "params": {
     "x": "quarter",
     "primary": [
      "north",
      "south",
      "margin_pct"
     ],
     "type": "combo",
     "bars": [
      "north",
      "south"
     ],
     "y2": [
      "margin_pct"
     ],
     "title": "combo: sales as bars, the margin as a line on a second axis",
     "chart_size": "medium"
    }
   },
   {
    "id": "climate",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "climate"
    },
    "title": "Climate"
   },
   {
    "id": "c_floating",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Floating bar",
    "inputs": {
     "data": "climate.data"
    },
    "params": {
     "x": "month",
     "primary": [
      "mean"
     ],
     "type": "floating_bar",
     "low": "low",
     "high": "high",
     "title": "floating_bar: from the lowest to the highest value",
     "chart_size": "medium"
    }
   },
   {
    "id": "climate_num",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "climate_num"
    },
    "title": "Climate 1–12"
   },
   {
    "id": "c_band",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Band",
    "inputs": {
     "data": "climate_num.data"
    },
    "params": {
     "x": "month",
     "primary": [
      "mean"
     ],
     "type": "band",
     "low": "low",
     "high": "high",
     "title": "band: the mean with the range from low to high",
     "chart_size": "medium"
    }
   },
   {
    "id": "countries",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "countries"
    },
    "title": "Countries"
   },
   {
    "id": "c_scatter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Scatter",
    "inputs": {
     "data": "countries.data"
    },
    "params": {
     "x": "gdp_per_capita",
     "primary": [
      "life_expectancy"
     ],
     "type": "scatter",
     "title": "scatter: income against life expectancy",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_bubble",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Bubble",
    "inputs": {
     "data": "countries.data"
    },
    "params": {
     "x": "gdp_per_capita",
     "primary": [
      "life_expectancy"
     ],
     "type": "bubble",
     "size": "population",
     "title": "bubble: the same, with the population as the size of each dot",
     "chart_size": "medium"
    }
   },
   {
    "id": "corr",
    "module": "stats.correlation",
    "version": "1.0.0",
    "title": "Correlations",
    "inputs": {
     "data": "countries.data"
    },
    "params": {
     "columns": [
      "gdp_per_capita",
      "life_expectancy",
      "population",
      "fertility"
     ],
     "method": "pearson"
    }
   },
   {
    "id": "c_heatmap",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Heatmap",
    "inputs": {
     "data": "corr.matrix"
    },
    "params": {
     "x": "column",
     "primary": [
      "gdp_per_capita",
      "life_expectancy",
      "population",
      "fertility"
     ],
     "type": "heatmap",
     "title": "heatmap: the correlation matrix in colour",
     "chart_size": "medium"
    }
   },
   {
    "id": "skills",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "skills"
    },
    "title": "Skills"
   },
   {
    "id": "c_radar",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Radar",
    "inputs": {
     "data": "skills.data"
    },
    "params": {
     "x": "skill",
     "primary": [
      "team_a",
      "team_b"
     ],
     "type": "radar",
     "title": "radar: a profile on several axes",
     "chart_size": "medium"
    }
   },
   {
    "id": "energy",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "energy"
    },
    "title": "Energy"
   },
   {
    "id": "c_pie",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pie",
    "inputs": {
     "data": "energy.data"
    },
    "params": {
     "x": "source",
     "primary": [
      "share"
     ],
     "type": "pie",
     "title": "pie: parts of a whole",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_doughnut",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Doughnut",
    "inputs": {
     "data": "energy.data"
    },
    "params": {
     "x": "source",
     "primary": [
      "share"
     ],
     "type": "doughnut",
     "title": "doughnut: parts of a whole with room for the total",
     "chart_size": "medium"
    }
   },
   {
    "id": "c_polar",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Polar",
    "inputs": {
     "data": "energy.data"
    },
    "params": {
     "x": "source",
     "primary": [
      "share"
     ],
     "type": "polar",
     "title": "polar: parts as slices of equal angle, the value as the radius",
     "chart_size": "medium"
    }
   },
   {
    "id": "pyramid",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "pyramid"
    },
    "title": "Population"
   },
   {
    "id": "c_pyramid",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pyramid",
    "inputs": {
     "data": "pyramid.data"
    },
    "params": {
     "x": "age",
     "primary": [
      "men",
      "women"
     ],
     "type": "pyramid",
     "title": "pyramid: men and women back to back",
     "chart_size": "medium"
    }
   },
   {
    "id": "bridge",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "bridge"
    },
    "title": "Profit bridge"
   },
   {
    "id": "c_waterfall",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Waterfall",
    "inputs": {
     "data": "bridge.data"
    },
    "params": {
     "x": "item",
     "primary": [
      "amount"
     ],
     "type": "waterfall",
     "total": true,
     "title": "waterfall: how the steps add up to the result",
     "chart_size": "medium"
    }
   },
   {
    "id": "eq",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "equations"
    },
    "title": "Equations"
   },
   {
    "id": "k",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constants"
    },
    "title": "Constants"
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
    },
    "title": "Tables"
   },
   {
    "id": "sim",
    "module": "sim.system_dynamics",
    "version": "1.1.0",
    "title": "Savings",
    "inputs": {
     "equations": "eq.data",
     "constants": "k.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 0,
     "stop": 30,
     "dt": 0.25,
     "save_every": 4
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "Monte Carlo",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "average_return",
       "distribution": "normal",
       "mean": 0.05,
       "sd": 0.02
      }
     ],
     "runs": 200,
     "sampling": "latin_hypercube",
     "seed": 1,
     "outputs": [
      "balance"
     ],
     "confidence": 0.95
    }
   },
   {
    "id": "c_band_mc",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Band",
    "inputs": {
     "data": "mc.bands"
    },
    "params": {
     "x": "time",
     "primary": [
      "balance_p50"
     ],
     "type": "band",
     "title": "band from a Monte Carlo run: the median with the 5–95 % range",
     "chart_size": "medium"
    }
   },
   {
    "id": "ren",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "renewables"
    },
    "title": "Renewables"
   },
   {
    "id": "ren_c",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Countries only",
    "inputs": {
     "data": "ren.data"
    },
    "params": {
     "where": [
      {
       "column": "geo",
       "op": "!=",
       "value": "EU27_2020"
      }
     ]
    }
   },
   {
    "id": "map_eu",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map of Europe",
    "inputs": {
     "data": "ren_c.data"
    },
    "params": {
     "region": "geo",
     "value": "renewables_pct",
     "level": "country",
     "area": "europe",
     "classes": "natural_breaks",
     "n_classes": 6,
     "title": "map, Europe: share of renewable energy in energy use, 2023 (%)",
     "chart_size": "medium"
    }
   },
   {
    "id": "life",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "life"
    },
    "title": "Life expectancy"
   },
   {
    "id": "map_world",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map of the world",
    "inputs": {
     "data": "life.data"
    },
    "params": {
     "region": "iso3",
     "value": "life_expectancy",
     "level": "country",
     "area": "world",
     "classes": "quantiles",
     "n_classes": 7,
     "title": "map, world: life expectancy at birth, 2022 (years)",
     "chart_size": "medium"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A chart is chosen by the question it answers (Few 2012). Change over time: a line, or a step when the level jumps, an area when the amount matters. Compare categories: columns, or bars when the labels are long. Parts of a total: stacked bars and areas, and for a single total a pie or doughnut; people judge length and position far better than angle and area (Cleveland & McGill 1984), so use a pie for a few parts only (here the rest is grouped as “other” beyond 8).\n\nA range: floating bars (from low to high) or a band around a line, such as the 5–95 % range of a Monte Carlo run. A relation: a scatter, and a bubble chart for a third number as the dot's area. A matrix: a heatmap. A profile over several scores: a radar chart. Two groups back to back: a population pyramid. How amounts add up: a waterfall.\n\nEvery chart here can also be read as text (the ≡ button), zoomed with ⤢, and its points show their values on hover. Ask the assistant “show as pie chart” to change a chart's type, and Tufte (2001) for keeping the ink on the data.\n\nReferences: Few, S. (2012). Show Me the Numbers: Designing Tables and Graphs to Enlighten (2nd ed.). Analytics Press; Cleveland, W. S., & McGill, R. (1984). Graphical perception: theory, experimentation, and application to the development of graphical methods. Journal of the American Statistical Association, 79(387), 531–554; Tufte, E. R. (2001). The Visual Display of Quantitative Information (2nd ed.). Graphics Press\n\nData: Illustrative numbers of a realistic order, made up to show the chart types; they describe no real firm or place. The two maps use real data: Eurostat (renewable energy, 2023) and the World Bank (life expectancy, 2022), both CC BY 4.0.",
  "theory": "A chart is chosen by the question it answers (Few 2012). Change over time: a line, or a step when the level jumps, an area when the amount matters. Compare categories: columns, or bars when the labels are long. Parts of a total: stacked bars and areas, and for a single total a pie or doughnut; people judge length and position far better than angle and area (Cleveland & McGill 1984), so use a pie for a few parts only (here the rest is grouped as “other” beyond 8).\n\nA range: floating bars (from low to high) or a band around a line, such as the 5–95 % range of a Monte Carlo run. A relation: a scatter, and a bubble chart for a third number as the dot's area. A matrix: a heatmap. A profile over several scores: a radar chart. Two groups back to back: a population pyramid. How amounts add up: a waterfall.\n\nEvery chart here can also be read as text (the ≡ button), zoomed with ⤢, and its points show their values on hover. Ask the assistant “show as pie chart” to change a chart's type, and Tufte (2001) for keeping the ink on the data.",
  "references": [
   "Few, S. (2012). Show Me the Numbers: Designing Tables and Graphs to Enlighten (2nd ed.). Analytics Press",
   "Cleveland, W. S., & McGill, R. (1984). Graphical perception: theory, experimentation, and application to the development of graphical methods. Journal of the American Statistical Association, 79(387), 531–554",
   "Tufte, E. R. (2001). The Visual Display of Quantitative Information (2nd ed.). Graphics Press"
  ],
  "exercises": [
   "Turn the column chart into a stacked bar chart: which quarter is largest in total?",
   "Read the pie chart as text (≡): which three sources make up more than 70 %?",
   "In the Monte Carlo band, how wide is the 5–95 % range after 30 years?",
   "Ask the assistant “show as radar chart” on the quarterly sales."
  ],
  "data": "Illustrative numbers of a realistic order, made up to show the chart types; they describe no real firm or place. The two maps use real data: Eurostat (renewable energy, 2023) and the World Bank (life expectancy, 2022), both CC BY 4.0."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "A",
    "label": "Party A",
    "cell": {
     "data": "votes",
     "row": {
      "party": "A"
     },
     "column": "votes"
    },
    "min": 5,
    "max": 60,
    "step": 1,
    "unit": "votes",
    "note": "Start value 26."
   },
   {
    "id": "B",
    "label": "Party B",
    "cell": {
     "data": "votes",
     "row": {
      "party": "B"
     },
     "column": "votes"
    },
    "min": 5,
    "max": 60,
    "step": 1,
    "unit": "votes",
    "note": "Start value 24."
   },
   {
    "id": "C",
    "label": "Party C",
    "cell": {
     "data": "votes",
     "row": {
      "party": "C"
     },
     "column": "votes"
    },
    "min": 5,
    "max": 60,
    "step": 1,
    "unit": "votes",
    "note": "Start value 23."
   },
   {
    "id": "D",
    "label": "Party D",
    "cell": {
     "data": "votes",
     "row": {
      "party": "D"
     },
     "column": "votes"
    },
    "min": 5,
    "max": 60,
    "step": 1,
    "unit": "votes",
    "note": "Start value 27."
   },
   {
    "id": "this_year",
    "label": "Sales this year (last year was 100)",
    "cell": {
     "data": "choices",
     "row": {
      "name": "this_year"
     },
     "column": "value"
    },
    "min": 80,
    "max": 150,
    "step": 1,
    "unit": "",
    "note": "Start value 103."
   },
   {
    "id": "cut",
    "label": "The axis begins at",
    "cell": {
     "data": "choices",
     "row": {
      "name": "cut"
     },
     "column": "value"
    },
    "min": 0,
    "max": 75,
    "step": 5,
    "unit": "",
    "note": "Start value 0, as it should be with bars."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Which chart tells your story?\n\n*This example was made with AI. It is for educational purposes only.*\n\nFour parties get 26, 24, 23 and 27 votes. Who has won? In a pie you have to search. In a bar chart you see it at once. The numbers are the same. The chart decides what somebody sees.\n\n**What you learn here:** which chart fits which question, and how the same numbers can look honest or misleading."
   },
   {
    "type": "chart",
    "step": "c_votes_pie"
   },
   {
    "type": "chart",
    "step": "c_votes"
   },
   {
    "type": "text",
    "text": "Look at the pie first. Who is second? Only the bars settle it. Our eye is good at comparing **lengths**, and poor at comparing **angles**."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nChoose the chart by your question:\n\n1. **How does it change over time?** A line, an area, or steps if the level jumps.\n2. **Which is larger?** Columns, or lying bars if the names are long.\n3. **What is it made of?** Stacked bars. A pie only with a few parts that differ clearly.\n4. **Do two things go together?** A scatter plot, or a heatmap if there are many pairs.\n5. **How sure are we?** A band around the line.\n6. **Where is it?** A map.\n\nBelow the experiment you find an example of each, in this order. Click the button **How is this calculated?** to see how little a chart step asks: a table, a column for the axis, and the columns to draw."
   },
   {
    "type": "text",
    "text": "## See it with your own eyes\n\nPredict first, then move the sliders.\n\n1. Change the votes of the parties a little, by one or two. In which chart do you still see who wins?\n2. Give one party 60 votes and the others 5 to 10. Is the pie any good now?\n3. Sales rose by 3%. Let the axis begin at 75. How much larger does the second bar look?"
   },
   {
    "type": "sliders",
    "text": "**Lead of the winner:** {{lead.lead | decimals 0 | thousands}} votes, with your choices **{{lead.lead | choices | decimals 0 | thousands}} votes**\n\n**Sales really rose by:** {{cut_n.real | decimals 0 | thousands}}%, with your choices **{{cut_n.real | choices | decimals 0 | thousands}}%**\n\n**The second bar looks:** {{cut_n.looks | decimals 2 | thousands}} times as tall, with your choices **{{cut_n.looks | choices | decimals 2 | thousands}} times as tall**"
   },
   {
    "type": "chart",
    "step": "c_votes_pie"
   },
   {
    "type": "chart",
    "step": "c_votes"
   },
   {
    "type": "chart",
    "step": "c_cut"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA pie works for one large part against the rest, not for small differences. And a bar chart whose axis does not begin at zero exaggerates: at 75 the second bar is 12% taller while sales rose only 3%. A **line** may begin higher, because there you look at the slope and not at the length."
   },
   {
    "type": "text",
    "text": "## The gallery\n\nOne example of every chart type.\n\n### Change over time"
   },
   {
    "type": "chart",
    "step": "c_line"
   },
   {
    "type": "text",
    "text": "Three regions, each in its own small chart. Easy to compare the shape."
   },
   {
    "type": "chart",
    "step": "c_lines"
   },
   {
    "type": "text",
    "text": "All in one chart. The visitors have another unit and get an axis on the right. Use that sparingly: with two axes you can suggest almost anything."
   },
   {
    "type": "chart",
    "step": "c_area"
   },
   {
    "type": "text",
    "text": "An area stresses the amount."
   },
   {
    "type": "chart",
    "step": "c_stacked_area"
   },
   {
    "type": "text",
    "text": "Stacked areas show the total and its parts. Only the lowest part has a flat floor, so only that one can be read well."
   },
   {
    "type": "chart",
    "step": "c_step"
   },
   {
    "type": "text",
    "text": "A stock does not slide, it jumps. Then draw steps."
   },
   {
    "type": "text",
    "text": "### Which is larger?"
   },
   {
    "type": "chart",
    "step": "c_column"
   },
   {
    "type": "chart",
    "step": "c_bar"
   },
   {
    "type": "text",
    "text": "Upright or lying: the same information. Lying leaves more room for names."
   },
   {
    "type": "chart",
    "step": "c_combo"
   },
   {
    "type": "text",
    "text": "Amounts as columns and a percentage as a line."
   },
   {
    "type": "text",
    "text": "### What is it made of?"
   },
   {
    "type": "chart",
    "step": "c_stacked_bar"
   },
   {
    "type": "chart",
    "step": "c_pie"
   },
   {
    "type": "text",
    "text": "Eight parts are too many for a pie. Try to rank gas and wind without the numbers."
   },
   {
    "type": "chart",
    "step": "c_doughnut"
   },
   {
    "type": "chart",
    "step": "c_polar"
   },
   {
    "type": "chart",
    "step": "c_waterfall"
   },
   {
    "type": "text",
    "text": "From revenue to profit, step by step: a waterfall shows where the money goes."
   },
   {
    "type": "text",
    "text": "### Do two things go together?"
   },
   {
    "type": "chart",
    "step": "c_scatter"
   },
   {
    "type": "text",
    "text": "Ten made-up countries. Every dot is one country. The richer, the older people become, but with less and less gain."
   },
   {
    "type": "chart",
    "step": "c_bubble"
   },
   {
    "type": "text",
    "text": "The same, with the population as the size of the dot."
   },
   {
    "type": "chart",
    "step": "c_heatmap"
   },
   {
    "type": "text",
    "text": "All pairs at once. A number near 1 or −1 means that two columns go together."
   },
   {
    "type": "chart",
    "step": "c_radar"
   },
   {
    "type": "text",
    "text": "A radar shows a profile. Fun for a few teams, hard to read with more."
   },
   {
    "type": "text",
    "text": "### How far does it reach, and how sure are we?"
   },
   {
    "type": "chart",
    "step": "c_floating"
   },
   {
    "type": "chart",
    "step": "c_band"
   },
   {
    "type": "text",
    "text": "The coldest and warmest temperature per month, as bars and as a band."
   },
   {
    "type": "chart",
    "step": "c_band_mc"
   },
   {
    "type": "text",
    "text": "Saving for thirty years with an uncertain return. The line is the middle, and in 9 out of 10 calculations you end up in the band."
   },
   {
    "type": "chart",
    "step": "c_pyramid"
   },
   {
    "type": "text",
    "text": "Men and women back to back: the shape of a population."
   },
   {
    "type": "text",
    "text": "### Where is it?"
   },
   {
    "type": "chart",
    "step": "map_eu"
   },
   {
    "type": "chart",
    "step": "map_world"
   },
   {
    "type": "text",
    "text": "Colour a map by a **share** or an average, never by a count: otherwise you mainly draw where many people live."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the values are 100 and 110, the axis begins at 90. How many times as tall does the second bar look? *(Twice.)*\n2. **Find it:** look for a chart in the news. Which question does it answer? Does the axis begin at zero?\n3. **Do it:** make two charts of the same numbers, one that calms and one that alarms. Let a classmate guess which is which."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe small tables were made up to suit each chart. The two maps show real figures. A good chart also needs a good title: write in it what the reader should see."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Eurostat, share of renewable energy (nrg_ind_ren), and World Bank, life expectancy (SP.DYN.LE00.IN): the two maps, both CC BY 4.0.\n- All other tables: made-up numbers.\n\n**The theory**\n\n- Wilke, C. O. (2019). [Fundamentals of Data Visualization](https://clauswilke.com/dataviz/). A free book with many good and bad examples.\n- Cleveland, W. S., & McGill, R. (1984). Graphical perception. *Journal of the American Statistical Association*, 79(387), 531–554. The experiments with lengths and angles.\n\n**Going further**\n\n- Financial Times, [Visual Vocabulary](https://github.com/Financial-Times/chart-doctor/blob/main/visual-vocabulary/README.md). A poster to choose a chart by your question."
   }
  ],
  "questions": [
   {
    "question": "How many colours may a chart have?",
    "answer": "As few as possible. Give the thing you are talking about a colour and make the rest grey. With more than five colours the reader keeps going back to the legend."
   },
   {
    "question": "What about people who are colour-blind?",
    "answer": "About one in twelve men have trouble with red and green. Blue and orange are safe. And write the names next to the lines if you can."
   },
   {
    "question": "Why not make it three-dimensional?",
    "answer": "Depth adds nothing and distorts sizes. The part in front looks larger than it is."
   }
  ],
  "tour": {
   "title": "Chart showcase: every chart type: a short tour",
   "steps": [
    {
     "title": "Chart showcase: every chart type",
     "text": "Every chart type of the Chart step, each with the data it suits: lines, steps and areas over time, bars and columns, stacks, floating bars and bands, scatter and bubbles, a heatmap of correlations, a radar profile, pie, doughnut and polar charts, a population pyramid, a waterfall and the band of a Monte Carlo run.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A chart is chosen by the question it answers (Few 2012). Change over time: a line, or a step when the level jumps, an area when the amount matters. Compare categories: columns, or bars when the labels are long. Parts of a total: stacked bars and areas, and for a single total a pie or doughnut; people judge length and position far better than angle and area (Cleveland & McGill 1984), so use a pie for a few parts only (here the rest is grouped as “other” beyond 8).",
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
      "id": "c_lines"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Turn the column chart into a stacked bar chart: which quarter is largest in total?\n2. Read the pie chart as text (≡): which three sources make up more than 70 %?\n3. In the Monte Carlo band, how wide is the 5–95 % range after 30 years?\n4. Ask the assistant “show as radar chart” on the quarterly sales."
    }
   ]
  }
 }
}
