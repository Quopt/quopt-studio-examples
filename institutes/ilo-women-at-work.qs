{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "ilo-women-at-work",
 "title": "ILO: where are women missing from the labour market?",
 "version": 1,
 "field": "institutes",
 "description": "Three questions to ILOSTAT about women: how many women in the prime of life neither work nor look for work, how that changed since 1990, and where young women are out of work and school more often than young men. On the world map, over time and per country. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_result": "more_young.data"
 },
 "data": {
  "prime": {
   "title": "Labour force participation at 25 to 54 by sex, ILO modelled estimates",
   "sdmx": {
    "provider": "ILO",
    "flow": "DF_EAP_2WAP_SEX_AGE_RT",
    "key": ".A..SEX_F+SEX_M.AGE_AGGREGATE_Y25-54",
    "start": "2025",
    "end": "2025",
    "keep": [
     "sex"
    ]
   },
   "source": "https://sdmx.ilo.org/rest/data/ILO,DF_EAP_2WAP_SEX_AGE_RT,1.0/.A..SEX_F+SEX_M.AGE_AGGREGATE_Y25-54?startPeriod=2025&endPeriod=2025#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: ILOSTAT",
   "description": "Share of the population aged 25 to 54 in the labour force, women and men, all countries, 2025.",
   "definition": {
    "measure": "Labour force participation rate",
    "unit": "% of the population",
    "age": "25-54",
    "sex": "women, men",
    "method": "ILO modelled estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "history": {
   "title": "Labour force participation at 25 to 54 by sex since 1990, ILO modelled estimates",
   "sdmx": {
    "provider": "ILO",
    "flow": "DF_EAP_2WAP_SEX_AGE_RT",
    "key": "X01+USA+ITA+JPN+NLD+TUR+ZAF.A..SEX_F+SEX_M.AGE_AGGREGATE_Y25-54",
    "start": "1990",
    "end": "2025",
    "keep": [
     "sex"
    ]
   },
   "source": "https://sdmx.ilo.org/rest/data/ILO,DF_EAP_2WAP_SEX_AGE_RT,1.0/X01+USA+ITA+JPN+NLD+TUR+ZAF.A..SEX_F+SEX_M.AGE_AGGREGATE_Y25-54?startPeriod=1990&endPeriod=2025#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: ILOSTAT",
   "description": "Share of the population aged 25 to 54 in the labour force since 1990, women and men: the world and six countries.",
   "definition": {
    "measure": "Labour force participation rate",
    "unit": "% of the population",
    "age": "25-54",
    "sex": "women, men",
    "method": "ILO modelled estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "neet": {
   "title": "Youth not in employment, education or training by sex, ILO modelled estimates",
   "sdmx": {
    "provider": "ILO",
    "flow": "DF_EIP_2EET_SEX_RT",
    "key": ".A..SEX_F+SEX_M",
    "start": "2025",
    "end": "2025",
    "keep": [
     "sex"
    ]
   },
   "source": "https://sdmx.ilo.org/rest/data/ILO,DF_EIP_2EET_SEX_RT,1.0/.A..SEX_F+SEX_M?startPeriod=2025&endPeriod=2025#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: ILOSTAT",
   "description": "Share of people aged 15 to 24 who are not in employment, education or training, women and men, all countries, 2025.",
   "definition": {
    "measure": "NEET rate",
    "unit": "% of the age group",
    "age": "15-24",
    "sex": "women, men",
    "method": "ILO modelled estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "A country of your own.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "women_home",
      35.2
     ],
     [
      "men_home",
      7.7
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
  "id": "ilo-women-at-work",
  "title": "ILO: where are women missing from the labour market?",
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
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your country",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "force",
     "expr": "200 - women_home - men_home"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your country",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "share_w",
     "expr": "(100 - women_home) / force"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your country",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "growth",
     "expr": "(200 - 2 * men_home) / force - 1"
    }
   },
   {
    "id": "prime",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Participation, 25 to 54",
    "params": {
     "data": "prime",
     "value": "rate",
     "keep": [
      "sex"
     ]
    }
   },
   {
    "id": "kind",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Country or group of countries",
    "inputs": {
     "data": "prime.data"
    },
    "params": {
     "name": "kind",
     "expr": "if_else(substr(ref_area, 1, 1) == \"X\", \"group\", \"country\")"
    }
   },
   {
    "id": "lands",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Countries only",
    "inputs": {
     "data": "kind.data"
    },
    "params": {
     "where": [
      {
       "column": "kind",
       "op": "==",
       "value": "country"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "fm",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Women next to men",
    "inputs": {
     "data": "lands.data"
    },
    "params": {
     "rows": [
      "ref_area"
     ],
     "key": "sex",
     "values": "rate",
     "fn": "first"
    }
   },
   {
    "id": "clear",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "fm.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "SEX_F",
       "rename": "women"
      },
      {
       "column": "SEX_M",
       "rename": "men"
      }
     ]
    }
   },
   {
    "id": "named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Country names",
    "inputs": {
     "data": "clear.data"
    },
    "params": {
     "column": "ref_area",
     "into": "country",
     "mapping": [
      {
       "from": "ZWE",
       "to": "Zimbabwe"
      },
      {
       "from": "ZMB",
       "to": "Zambia"
      },
      {
       "from": "ZAF",
       "to": "South Africa"
      },
      {
       "from": "YEM",
       "to": "Yemen"
      },
      {
       "from": "WSM",
       "to": "Samoa"
      },
      {
       "from": "WLF",
       "to": "Wallis and Futuna Is."
      },
      {
       "from": "VUT",
       "to": "Vanuatu"
      },
      {
       "from": "VNM",
       "to": "Vietnam"
      },
      {
       "from": "VIR",
       "to": "U.S. Virgin Is."
      },
      {
       "from": "VGB",
       "to": "British Virgin Is."
      },
      {
       "from": "VEN",
       "to": "Venezuela"
      },
      {
       "from": "VCT",
       "to": "St. Vincent and the Grenadines"
      },
      {
       "from": "VAT",
       "to": "Vatican"
      },
      {
       "from": "UZB",
       "to": "Uzbekistan"
      },
      {
       "from": "USA",
       "to": "United States"
      },
      {
       "from": "URY",
       "to": "Uruguay"
      },
      {
       "from": "UKR",
       "to": "Ukraine"
      },
      {
       "from": "UGA",
       "to": "Uganda"
      },
      {
       "from": "TZA",
       "to": "Tanzania"
      },
      {
       "from": "TWN",
       "to": "Taiwan"
      },
      {
       "from": "TUV",
       "to": "Tuvalu"
      },
      {
       "from": "TUR",
       "to": "Türkiye"
      },
      {
       "from": "TUN",
       "to": "Tunisia"
      },
      {
       "from": "TTO",
       "to": "Trinidad and Tobago"
      },
      {
       "from": "TON",
       "to": "Tonga"
      },
      {
       "from": "TLS",
       "to": "Timor-Leste"
      },
      {
       "from": "TKM",
       "to": "Turkmenistan"
      },
      {
       "from": "TJK",
       "to": "Tajikistan"
      },
      {
       "from": "THA",
       "to": "Thailand"
      },
      {
       "from": "TGO",
       "to": "Togo"
      },
      {
       "from": "TCD",
       "to": "Chad"
      },
      {
       "from": "TCA",
       "to": "Turks and Caicos Is."
      },
      {
       "from": "SYR",
       "to": "Syria"
      },
      {
       "from": "SYC",
       "to": "Seychelles"
      },
      {
       "from": "SXM",
       "to": "Sint Maarten"
      },
      {
       "from": "SWZ",
       "to": "Eswatini"
      },
      {
       "from": "SWE",
       "to": "Sweden"
      },
      {
       "from": "SVN",
       "to": "Slovenia"
      },
      {
       "from": "SVK",
       "to": "Slovakia"
      },
      {
       "from": "SUR",
       "to": "Suriname"
      },
      {
       "from": "STP",
       "to": "São Tomé and Principe"
      },
      {
       "from": "SSD",
       "to": "South Sudan"
      },
      {
       "from": "SRB",
       "to": "Serbia"
      },
      {
       "from": "SPM",
       "to": "St. Pierre and Miquelon"
      },
      {
       "from": "SOM",
       "to": "Somalia"
      },
      {
       "from": "SOL",
       "to": "Somaliland"
      },
      {
       "from": "SMR",
       "to": "San Marino"
      },
      {
       "from": "SLV",
       "to": "El Salvador"
      },
      {
       "from": "SLE",
       "to": "Sierra Leone"
      },
      {
       "from": "SLB",
       "to": "Solomon Islands"
      },
      {
       "from": "SHN",
       "to": "Saint Helena"
      },
      {
       "from": "SGS",
       "to": "S. Geo. and the Is."
      },
      {
       "from": "SGP",
       "to": "Singapore"
      },
      {
       "from": "SEN",
       "to": "Senegal"
      },
      {
       "from": "SDN",
       "to": "Sudan"
      },
      {
       "from": "SAU",
       "to": "Saudi Arabia"
      },
      {
       "from": "RWA",
       "to": "Rwanda"
      },
      {
       "from": "RUS",
       "to": "Russia"
      },
      {
       "from": "ROU",
       "to": "Romania"
      },
      {
       "from": "QAT",
       "to": "Qatar"
      },
      {
       "from": "PYF",
       "to": "French Polynesia"
      },
      {
       "from": "PSE",
       "to": "Palestine"
      },
      {
       "from": "PRY",
       "to": "Paraguay"
      },
      {
       "from": "PRT",
       "to": "Portugal"
      },
      {
       "from": "PRK",
       "to": "North Korea"
      },
      {
       "from": "PRI",
       "to": "Puerto Rico"
      },
      {
       "from": "POL",
       "to": "Poland"
      },
      {
       "from": "PNG",
       "to": "Papua New Guinea"
      },
      {
       "from": "PLW",
       "to": "Palau"
      },
      {
       "from": "PHL",
       "to": "Philippines"
      },
      {
       "from": "PER",
       "to": "Peru"
      },
      {
       "from": "PCN",
       "to": "Pitcairn Is."
      },
      {
       "from": "PAN",
       "to": "Panama"
      },
      {
       "from": "PAK",
       "to": "Pakistan"
      },
      {
       "from": "OMN",
       "to": "Oman"
      },
      {
       "from": "NZL",
       "to": "New Zealand"
      },
      {
       "from": "NRU",
       "to": "Nauru"
      },
      {
       "from": "NPL",
       "to": "Nepal"
      },
      {
       "from": "NOR",
       "to": "Norway"
      },
      {
       "from": "NLD",
       "to": "Netherlands"
      },
      {
       "from": "NIU",
       "to": "Niue"
      },
      {
       "from": "NIC",
       "to": "Nicaragua"
      },
      {
       "from": "NGA",
       "to": "Nigeria"
      },
      {
       "from": "NFK",
       "to": "Norfolk Island"
      },
      {
       "from": "NER",
       "to": "Niger"
      },
      {
       "from": "NCL",
       "to": "New Caledonia"
      },
      {
       "from": "NAM",
       "to": "Namibia"
      },
      {
       "from": "MYS",
       "to": "Malaysia"
      },
      {
       "from": "MWI",
       "to": "Malawi"
      },
      {
       "from": "MUS",
       "to": "Mauritius"
      },
      {
       "from": "MSR",
       "to": "Montserrat"
      },
      {
       "from": "MRT",
       "to": "Mauritania"
      },
      {
       "from": "MOZ",
       "to": "Mozambique"
      },
      {
       "from": "MNP",
       "to": "N. Mariana Is."
      },
      {
       "from": "MNG",
       "to": "Mongolia"
      },
      {
       "from": "MNE",
       "to": "Montenegro"
      },
      {
       "from": "MMR",
       "to": "Myanmar"
      },
      {
       "from": "MLT",
       "to": "Malta"
      },
      {
       "from": "MLI",
       "to": "Mali"
      },
      {
       "from": "MKD",
       "to": "North Macedonia"
      },
      {
       "from": "MHL",
       "to": "Marshall Is."
      },
      {
       "from": "MEX",
       "to": "Mexico"
      },
      {
       "from": "MDV",
       "to": "Maldives"
      },
      {
       "from": "MDG",
       "to": "Madagascar"
      },
      {
       "from": "MDA",
       "to": "Moldova"
      },
      {
       "from": "MCO",
       "to": "Monaco"
      },
      {
       "from": "MAR",
       "to": "Morocco"
      },
      {
       "from": "MAF",
       "to": "St-Martin"
      },
      {
       "from": "MAC",
       "to": "Macao"
      },
      {
       "from": "LVA",
       "to": "Latvia"
      },
      {
       "from": "LUX",
       "to": "Luxembourg"
      },
      {
       "from": "LTU",
       "to": "Lithuania"
      },
      {
       "from": "LSO",
       "to": "Lesotho"
      },
      {
       "from": "LKA",
       "to": "Sri Lanka"
      },
      {
       "from": "LIE",
       "to": "Liechtenstein"
      },
      {
       "from": "LCA",
       "to": "Saint Lucia"
      },
      {
       "from": "LBY",
       "to": "Libya"
      },
      {
       "from": "LBR",
       "to": "Liberia"
      },
      {
       "from": "LBN",
       "to": "Lebanon"
      },
      {
       "from": "LAO",
       "to": "Laos"
      },
      {
       "from": "KWT",
       "to": "Kuwait"
      },
      {
       "from": "KOS",
       "to": "Kosovo"
      },
      {
       "from": "KOR",
       "to": "South Korea"
      },
      {
       "from": "KNA",
       "to": "St. Kitts and Nevis"
      },
      {
       "from": "KIR",
       "to": "Kiribati"
      },
      {
       "from": "KHM",
       "to": "Cambodia"
      },
      {
       "from": "KGZ",
       "to": "Kyrgyzstan"
      },
      {
       "from": "KEN",
       "to": "Kenya"
      },
      {
       "from": "KAZ",
       "to": "Kazakhstan"
      },
      {
       "from": "KAS",
       "to": "Siachen Glacier"
      },
      {
       "from": "JPN",
       "to": "Japan"
      },
      {
       "from": "JOR",
       "to": "Jordan"
      },
      {
       "from": "JEY",
       "to": "Jersey"
      },
      {
       "from": "JAM",
       "to": "Jamaica"
      },
      {
       "from": "ITA",
       "to": "Italy"
      },
      {
       "from": "ISR",
       "to": "Israel"
      },
      {
       "from": "ISL",
       "to": "Iceland"
      },
      {
       "from": "IRQ",
       "to": "Iraq"
      },
      {
       "from": "IRN",
       "to": "Iran"
      },
      {
       "from": "IRL",
       "to": "Ireland"
      },
      {
       "from": "IOT",
       "to": "Br. Indian Ocean Ter."
      },
      {
       "from": "IND",
       "to": "India"
      },
      {
       "from": "IMN",
       "to": "Isle of Man"
      },
      {
       "from": "IDN",
       "to": "Indonesia"
      },
      {
       "from": "HUN",
       "to": "Hungary"
      },
      {
       "from": "HTI",
       "to": "Haiti"
      },
      {
       "from": "HRV",
       "to": "Croatia"
      },
      {
       "from": "HND",
       "to": "Honduras"
      },
      {
       "from": "HMD",
       "to": "Heard I. and McDonald Is."
      },
      {
       "from": "HKG",
       "to": "Hong Kong"
      },
      {
       "from": "GUY",
       "to": "Guyana"
      },
      {
       "from": "GUM",
       "to": "Guam"
      },
      {
       "from": "GTM",
       "to": "Guatemala"
      },
      {
       "from": "GRL",
       "to": "Greenland"
      },
      {
       "from": "GRD",
       "to": "Grenada"
      },
      {
       "from": "GRC",
       "to": "Greece"
      },
      {
       "from": "GNQ",
       "to": "Equatorial Guinea"
      },
      {
       "from": "GNB",
       "to": "Guinea-Bissau"
      },
      {
       "from": "GMB",
       "to": "Gambia"
      },
      {
       "from": "GIN",
       "to": "Guinea"
      },
      {
       "from": "GHA",
       "to": "Ghana"
      },
      {
       "from": "GGY",
       "to": "Guernsey"
      },
      {
       "from": "GEO",
       "to": "Georgia"
      },
      {
       "from": "GBR",
       "to": "United Kingdom"
      },
      {
       "from": "GAB",
       "to": "Gabon"
      },
      {
       "from": "FSM",
       "to": "Micronesia"
      },
      {
       "from": "FRO",
       "to": "Faeroe Is."
      },
      {
       "from": "FRA",
       "to": "France"
      },
      {
       "from": "FLK",
       "to": "Falkland Is."
      },
      {
       "from": "FJI",
       "to": "Fiji"
      },
      {
       "from": "FIN",
       "to": "Finland"
      },
      {
       "from": "ETH",
       "to": "Ethiopia"
      },
      {
       "from": "EST",
       "to": "Estonia"
      },
      {
       "from": "ESP",
       "to": "Spain"
      },
      {
       "from": "ESH",
       "to": "W. Sahara"
      },
      {
       "from": "ERI",
       "to": "Eritrea"
      },
      {
       "from": "EGY",
       "to": "Egypt"
      },
      {
       "from": "ECU",
       "to": "Ecuador"
      },
      {
       "from": "DZA",
       "to": "Algeria"
      },
      {
       "from": "DOM",
       "to": "Dominican Republic"
      },
      {
       "from": "DNK",
       "to": "Denmark"
      },
      {
       "from": "DMA",
       "to": "Dominica"
      },
      {
       "from": "DJI",
       "to": "Djibouti"
      },
      {
       "from": "DEU",
       "to": "Germany"
      },
      {
       "from": "CZE",
       "to": "Czechia"
      },
      {
       "from": "CYP",
       "to": "Cyprus"
      },
      {
       "from": "CYN",
       "to": "N. Cyprus"
      },
      {
       "from": "CYM",
       "to": "Cayman Is."
      },
      {
       "from": "CUW",
       "to": "Curaçao"
      },
      {
       "from": "CUB",
       "to": "Cuba"
      },
      {
       "from": "CRI",
       "to": "Costa Rica"
      },
      {
       "from": "CPV",
       "to": "Cabo Verde"
      },
      {
       "from": "COM",
       "to": "Comoros"
      },
      {
       "from": "COL",
       "to": "Colombia"
      },
      {
       "from": "COK",
       "to": "Cook Is."
      },
      {
       "from": "COG",
       "to": "Congo"
      },
      {
       "from": "COD",
       "to": "DR Congo"
      },
      {
       "from": "CMR",
       "to": "Cameroon"
      },
      {
       "from": "CIV",
       "to": "Côte d'Ivoire"
      },
      {
       "from": "CHN",
       "to": "China"
      },
      {
       "from": "CHL",
       "to": "Chile"
      },
      {
       "from": "CHE",
       "to": "Switzerland"
      },
      {
       "from": "CAN",
       "to": "Canada"
      },
      {
       "from": "CAF",
       "to": "Central African Republic"
      },
      {
       "from": "BWA",
       "to": "Botswana"
      },
      {
       "from": "BTN",
       "to": "Bhutan"
      },
      {
       "from": "BRN",
       "to": "Brunei"
      },
      {
       "from": "BRB",
       "to": "Barbados"
      },
      {
       "from": "BRA",
       "to": "Brazil"
      },
      {
       "from": "BOL",
       "to": "Bolivia"
      },
      {
       "from": "BMU",
       "to": "Bermuda"
      },
      {
       "from": "BLZ",
       "to": "Belize"
      },
      {
       "from": "BLR",
       "to": "Belarus"
      },
      {
       "from": "BLM",
       "to": "St-Barthélemy"
      },
      {
       "from": "BIH",
       "to": "Bosnia and Herzegovina"
      },
      {
       "from": "BHS",
       "to": "Bahamas"
      },
      {
       "from": "BHR",
       "to": "Bahrain"
      },
      {
       "from": "BGR",
       "to": "Bulgaria"
      },
      {
       "from": "BGD",
       "to": "Bangladesh"
      },
      {
       "from": "BFA",
       "to": "Burkina Faso"
      },
      {
       "from": "BEN",
       "to": "Benin"
      },
      {
       "from": "BEL",
       "to": "Belgium"
      },
      {
       "from": "BDI",
       "to": "Burundi"
      },
      {
       "from": "AZE",
       "to": "Azerbaijan"
      },
      {
       "from": "AUT",
       "to": "Austria"
      },
      {
       "from": "AUS",
       "to": "Australia"
      },
      {
       "from": "ATG",
       "to": "Antigua and Barb."
      },
      {
       "from": "ATF",
       "to": "Fr. S. Antarctic Lands"
      },
      {
       "from": "ASM",
       "to": "American Samoa"
      },
      {
       "from": "ARM",
       "to": "Armenia"
      },
      {
       "from": "ARG",
       "to": "Argentina"
      },
      {
       "from": "ARE",
       "to": "United Arab Emirates"
      },
      {
       "from": "AND",
       "to": "Andorra"
      },
      {
       "from": "ALB",
       "to": "Albania"
      },
      {
       "from": "ALA",
       "to": "Åland"
      },
      {
       "from": "AIA",
       "to": "Anguilla"
      },
      {
       "from": "AGO",
       "to": "Angola"
      },
      {
       "from": "AFG",
       "to": "Afghanistan"
      },
      {
       "from": "ABW",
       "to": "Aruba"
      }
     ]
    }
   },
   {
    "id": "women_out",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Women outside the labour force",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "name": "women_out",
     "expr": "round(100 - women, 3)"
    }
   },
   {
    "id": "men_out",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Men outside the labour force",
    "inputs": {
     "data": "women_out.data"
    },
    "params": {
     "name": "men_out",
     "expr": "round(100 - men, 3)"
    }
   },
   {
    "id": "out",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "This example looks at women",
    "inputs": {
     "data": "men_out.data"
    },
    "params": {
     "name": "out",
     "expr": "women_out"
    }
   },
   {
    "id": "more",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Women minus men",
    "inputs": {
     "data": "out.data"
    },
    "params": {
     "name": "more",
     "expr": "round(2 * out - women_out - men_out, 3)"
    }
   },
   {
    "id": "map_o",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Women who do not work or look for work",
    "inputs": {
     "data": "more.data"
    },
    "params": {
     "region": "ref_area",
     "value": "out",
     "level": "country",
     "area": "world",
     "classes": "quantiles",
     "n_classes": 7,
     "chart_size": "medium",
     "title": "Women aged 25–54 who do not work or look for work, %"
    }
   },
   {
    "id": "rank_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "more.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "rank_n_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Is the share higher there?",
    "inputs": {
     "data": "rank_j.data"
    },
    "params": {
     "name": "higher",
     "expr": "1 if out > women_home else 0"
    }
   },
   {
    "id": "rank_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Is the share higher there?",
    "inputs": {
     "data": "rank_n_1.data"
    },
    "params": {
     "name": "one",
     "expr": "1 + 0 * out"
    }
   },
   {
    "id": "rank",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Countries",
    "inputs": {
     "data": "rank_n.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "higher",
       "name": "higher"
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
     "data": "more.data"
    },
    "params": {
     "region": "ref_area",
     "value": "out",
     "level": "country",
     "area": "world",
     "classes": "quantiles",
     "n_classes": 7,
     "title": "Women aged 25–54 who neither work nor look for work, %, 2025"
    }
   },
   {
    "id": "most",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Highest shares",
    "inputs": {
     "data": "more.data"
    },
    "params": {
     "order_by": "out",
     "n": 12,
     "largest": true
    }
   },
   {
    "id": "c_high",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "%",
    "inputs": {
     "data": "most.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "out"
     ],
     "type": "bar",
     "names": [
      {
       "column": "out",
       "name": "%"
      }
     ],
     "colours": [
      {
       "name": "out",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Women who do not work or look for work: the twelve highest, %"
    }
   },
   {
    "id": "c_most",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Highest shares",
    "inputs": {
     "data": "most.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "out"
     ],
     "type": "bar",
     "title": "Women aged 25–54 who neither work nor look for work, %: the twelve highest, 2025"
    }
   },
   {
    "id": "apart",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Women and men compared",
    "inputs": {
     "data": "more.data"
    },
    "params": {
     "order_by": "more",
     "n": 8,
     "largest": true
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Women and men",
    "inputs": {
     "data": "apart.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "women_out",
      "men_out"
     ],
     "type": "bar",
     "names": [
      {
       "column": "women_out",
       "name": "Women"
      },
      {
       "column": "men_out",
       "name": "Men"
      }
     ],
     "colours": [
      {
       "name": "women_out",
       "colour": "purple"
      },
      {
       "name": "men_out",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Women and men who do not work or look for work, %"
    }
   },
   {
    "id": "c_apart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Women and men compared",
    "inputs": {
     "data": "apart.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "women_out",
      "men_out"
     ],
     "type": "column",
     "title": "Women and men aged 25–54 outside the labour force, %: the eight countries where women are furthest above men, 2025"
    }
   },
   {
    "id": "history",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Since 1990",
    "params": {
     "data": "history",
     "value": "rate",
     "keep": [
      "sex"
     ]
    }
   },
   {
    "id": "history_sex",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Only women",
    "inputs": {
     "data": "history.data"
    },
    "params": {
     "where": [
      {
       "column": "sex",
       "op": "==",
       "value": "SEX_F"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "history_out",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Outside the labour force",
    "inputs": {
     "data": "history_sex.data"
    },
    "params": {
     "name": "out",
     "expr": "round(100 - rate, 3)"
    }
   },
   {
    "id": "history_named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Country names",
    "inputs": {
     "data": "history_out.data"
    },
    "params": {
     "column": "ref_area",
     "into": "country",
     "mapping": [
      {
       "from": "X01",
       "to": "World"
      },
      {
       "from": "USA",
       "to": "United States"
      },
      {
       "from": "ITA",
       "to": "Italy"
      },
      {
       "from": "JPN",
       "to": "Japan"
      },
      {
       "from": "NLD",
       "to": "Netherlands"
      },
      {
       "from": "TUR",
       "to": "Türkiye"
      },
      {
       "from": "ZAF",
       "to": "South Africa"
      }
     ]
    }
   },
   {
    "id": "history_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country",
    "inputs": {
     "data": "history_named.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "country",
     "values": "out",
     "fn": "first"
    }
   },
   {
    "id": "history_sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "By year",
    "inputs": {
     "data": "history_wide.data"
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
    "id": "c_when",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Since 1990",
    "inputs": {
     "data": "history_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "World",
      "United States",
      "Italy",
      "Japan",
      "Netherlands",
      "Türkiye",
      "South Africa"
     ],
     "type": "lines",
     "names": [
      {
       "column": "World",
       "name": "World"
      },
      {
       "column": "United States",
       "name": "United States"
      },
      {
       "column": "Italy",
       "name": "Italy"
      },
      {
       "column": "Japan",
       "name": "Japan"
      },
      {
       "column": "Netherlands",
       "name": "Netherlands"
      },
      {
       "column": "Türkiye",
       "name": "Türkiye"
      },
      {
       "column": "South Africa",
       "name": "South Africa"
      }
     ],
     "colours": [
      {
       "name": "World",
       "colour": "blue"
      },
      {
       "name": "United States",
       "colour": "orange"
      },
      {
       "name": "Italy",
       "colour": "green"
      },
      {
       "name": "Japan",
       "colour": "purple"
      },
      {
       "name": "Netherlands",
       "colour": "pink"
      },
      {
       "name": "Türkiye",
       "colour": "teal"
      },
      {
       "name": "South Africa",
       "colour": "brown"
      }
     ],
     "chart_size": "medium",
     "title": "Women aged 25–54 who do not work or look for work, %"
    }
   },
   {
    "id": "h_last",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "history_sorted.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "h_first",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "In 1990",
    "inputs": {
     "data": "history_sorted.data"
    },
    "params": {
     "order_by": "year",
     "n": 1,
     "largest": false
    }
   },
   {
    "id": "c_time",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Since 1990",
    "inputs": {
     "data": "history_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "World",
      "United States",
      "Italy",
      "Japan",
      "Netherlands",
      "Türkiye",
      "South Africa"
     ],
     "type": "lines",
     "title": "Women aged 25–54 who neither work nor look for work, %, since 1990"
    }
   },
   {
    "id": "neet",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Not in work or school",
    "params": {
     "data": "neet",
     "value": "rate",
     "keep": [
      "sex"
     ]
    }
   },
   {
    "id": "neet_fm",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Young women next to young men",
    "inputs": {
     "data": "neet.data"
    },
    "params": {
     "rows": [
      "ref_area"
     ],
     "key": "sex",
     "values": "rate",
     "fn": "first"
    }
   },
   {
    "id": "neet_clear",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "neet_fm.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "SEX_F",
       "rename": "neet_women"
      },
      {
       "column": "SEX_M",
       "rename": "neet_men"
      }
     ]
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Both tables",
    "inputs": {
     "left": "more.data",
     "right": "neet_clear.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "ref_area"
     ]
    }
   },
   {
    "id": "young_out",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Young women out of work and school",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "name": "young_out",
     "expr": "neet_women"
    }
   },
   {
    "id": "more_young",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Young women minus young men",
    "inputs": {
     "data": "young_out.data"
    },
    "params": {
     "name": "more_young",
     "expr": "round(2 * young_out - neet_women - neet_men, 3)"
    }
   },
   {
    "id": "c_dots",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Aged 25–54, %",
    "inputs": {
     "data": "more_young.data"
    },
    "params": {
     "x": "young_out",
     "primary": [
      "out"
     ],
     "type": "scatter",
     "names": [
      {
       "column": "out",
       "name": "Aged 25–54, %"
      }
     ],
     "colours": [
      {
       "name": "out",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Each dot is a country: young women without work or school, and women aged 25–54 outside the labour force, %"
    }
   },
   {
    "id": "young",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "More young women than men",
    "inputs": {
     "data": "more_young.data"
    },
    "params": {
     "order_by": "more_young",
     "n": 12,
     "largest": true
    }
   },
   {
    "id": "c_young",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "More young women than men",
    "inputs": {
     "data": "young.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "more_young"
     ],
     "type": "bar",
     "title": "Young women out of work and school more often than young men, difference in points: the twelve largest, 2025"
    }
   },
   {
    "id": "c_scatter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Does it start young?",
    "inputs": {
     "data": "more_young.data"
    },
    "params": {
     "x": "young_out",
     "primary": [
      "out"
     ],
     "type": "scatter",
     "title": "Young women out of work and school (%, across) and women aged 25–54 outside the labour force (%, up), 2025"
    }
   },
   {
    "id": "relation",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "How strong is the relation?",
    "inputs": {
     "data": "more_young.data"
    },
    "params": {
     "dependent": "out",
     "predictors": [
      "young_out"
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
       "step": "map",
       "width": 2,
       "caption": "Women aged 25–54 who neither work nor look for work, %, 2025"
      },
      {
       "step": "c_time",
       "width": 2,
       "caption": "Women aged 25–54 who neither work nor look for work, %, since 1990"
      },
      {
       "step": "c_most",
       "width": 1,
       "caption": "Women aged 25–54 who neither work nor look for work, %: the twelve highest, 2025"
      },
      {
       "step": "c_apart",
       "width": 1,
       "caption": "Women and men aged 25–54 outside the labour force, %: the eight countries where women are furthest above men, 2025"
      },
      {
       "step": "c_young",
       "width": 1,
       "caption": "Young women out of work and school more often than young men, difference in points: the twelve largest, 2025"
      },
      {
       "step": "c_scatter",
       "width": 1,
       "caption": "Young women out of work and school (%, across) and women aged 25–54 outside the labour force (%, up), 2025"
      }
     ],
     "columns": 2,
     "title": "Where are women missing from the labour market?"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "This example looks at people aged 25 to 54 on purpose: school is over and retirement has not begun. Worldwide 35.2% of the women of that age were outside the labour force in 2025, against 7.7% of the men. Between countries it differs far more for women than for men: in 25 of the 175 countries more than half of the women are outside, in 40 fewer than 15%. Both very poor and rich countries can have a low share, with a peak in between: the U-shaped curve of Claudia Goldin. In a farming economy almost everybody works, with industry women leave paid work, and with education and office work they come back.\n\nSince 1990 the share for the world hardly moved, from 36.9% to 35.2%, but single countries changed a lot: in the Netherlands from 42.1% to 14.3%, in Japan from 35.8% to 15.1%, in Italy from 47.9% to 30.1%. In the United States it fell less, from 26.0% to 22.2%.\n\nAmong the young, women are more often without work and school than men in 137 of the 175 countries, with the largest differences in Yemen, Morocco and Iraq. Where many young women are without work and school, more women aged 25 to 54 are outside the labour force too. That is a relation between countries, not proof that the one causes the other.\n\nThe figures are the ILO's modelled estimates: where a country has no recent survey, a model fills the gap from comparable countries. They are fit to compare, less so to judge a single country in a single year. Unpaid work at home and on the family's own fields for own use does not count as participation. The companion example, ILO: where are men missing from the labour market?, asks the same questions about men, with the same steps.\n\nReferences: ILOSTAT, Labour force participation rate by sex and age, ILO modelled estimates (EAP_2WAP_SEX_AGE_RT); ILOSTAT, Share of youth not in employment, education or training by sex, ILO modelled estimates (EIP_2EET_SEX_RT); Goldin, C. (1995). The U-shaped female labor force function in economic development and economic history. In T. P. Schultz (Ed.), Investment in women's human capital. University of Chicago Press\n\nData: Read live from ILOSTAT when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. The three tables: CC BY 4.0, source ILOSTAT. Map: Natural Earth (public domain).",
  "theory": "This example looks at people aged 25 to 54 on purpose: school is over and retirement has not begun. Worldwide 35.2% of the women of that age were outside the labour force in 2025, against 7.7% of the men. Between countries it differs far more for women than for men: in 25 of the 175 countries more than half of the women are outside, in 40 fewer than 15%. Both very poor and rich countries can have a low share, with a peak in between: the U-shaped curve of Claudia Goldin. In a farming economy almost everybody works, with industry women leave paid work, and with education and office work they come back.\n\nSince 1990 the share for the world hardly moved, from 36.9% to 35.2%, but single countries changed a lot: in the Netherlands from 42.1% to 14.3%, in Japan from 35.8% to 15.1%, in Italy from 47.9% to 30.1%. In the United States it fell less, from 26.0% to 22.2%.\n\nAmong the young, women are more often without work and school than men in 137 of the 175 countries, with the largest differences in Yemen, Morocco and Iraq. Where many young women are without work and school, more women aged 25 to 54 are outside the labour force too. That is a relation between countries, not proof that the one causes the other.\n\nThe figures are the ILO's modelled estimates: where a country has no recent survey, a model fills the gap from comparable countries. They are fit to compare, less so to judge a single country in a single year. Unpaid work at home and on the family's own fields for own use does not count as participation. The companion example, ILO: where are men missing from the labour market?, asks the same questions about men, with the same steps.",
  "references": [
   "ILOSTAT, Labour force participation rate by sex and age, ILO modelled estimates (EAP_2WAP_SEX_AGE_RT)",
   "ILOSTAT, Share of youth not in employment, education or training by sex, ILO modelled estimates (EIP_2EET_SEX_RT)",
   "Goldin, C. (1995). The U-shaped female labor force function in economic development and economic history. In T. P. Schultz (Ed.), Investment in women's human capital. University of Chicago Press"
  ],
  "exercises": [
   "Map men_out instead of out: which regions stand out for both women and men?",
   "Look at the poorest countries on the map: why are so few women outside the labour force there?",
   "In which countries are young men more often without work or school than young women? Sort more_young the other way round."
  ],
  "data": "Read live from ILOSTAT when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. The three tables: CC BY 4.0, source ILOSTAT. Map: Natural Earth (public domain)."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "women_home",
    "label": "Women outside the labour force",
    "cell": {
     "data": "choices",
     "row": {
      "name": "women_home"
     },
     "column": "value"
    },
    "min": 0,
    "max": 95,
    "step": 0.1,
    "unit": "%",
    "note": "Start value 35.2: the world."
   },
   {
    "id": "men_home",
    "label": "Men outside the labour force",
    "cell": {
     "data": "choices",
     "row": {
      "name": "men_home"
     },
     "column": "value"
    },
    "min": 0,
    "max": 50,
    "step": 0.1,
    "unit": "%",
    "note": "Start value 7.7: the world."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Half of the talent stays at home\n\n*This example was made with AI. It is for educational purposes only.*\n\nWorldwide {{h_last.World | decimals 0 | thousands}} in 100 women between 25 and 54 have no paid work and are not looking for it. In the Netherlands it was {{h_first.Netherlands | decimals 0 | thousands}} in 1990 and it is {{h_last.Netherlands | decimals 0 | thousands}} now. Elsewhere hardly anything has changed. What does a country miss?\n\n**What you learn here:** what the labour force is, why poor and rich countries can look alike, and how large the hidden reserve is."
   },
   {
    "type": "chart",
    "step": "map_o"
   },
   {
    "type": "text",
    "text": "Dark means: many women are outside the labour force. Look at the belt from Morocco to India. And see how light many very poor countries in Africa are."
   },
   {
    "type": "chart",
    "step": "c_when"
   },
   {
    "type": "text",
    "text": "The Netherlands and Japan changed completely in thirty years. The world as a whole hardly moved."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEvery adult belongs to one of three groups: those who **work**, those who **look for work**, and those who do **neither**. The first two are the *labour force*. This example is about the third group.\n\n**Why are poor countries light on the map?** On a farm everybody has to work, women too. With factories far from home many women stop. With schooling, offices and childcare they come back. High, low, and high again: Claudia Goldin called it the **U-shape**. She won the Nobel Prize in economics in 2023 for her research into women's work.\n\nWatch out: housework and care are not counted. Whoever is 'outside the labour force' may be working from early to late."
   },
   {
    "type": "text",
    "text": "## A country of your own\n\nPredict first, then move the sliders.\n\n1. What if women take part as often as men? How much larger does the labour force become?\n2. Make your own country (look it up in the chart or on the map). How many countries have a higher share of women outside?\n3. All women start working tomorrow. Who then looks after the children and the elderly?"
   },
   {
    "type": "sliders",
    "text": "**Women in the labour force:** {{own.share_w | percent | decimals 0 | thousands}}, with your choices **{{own.share_w | choices | percent | decimals 0 | thousands}}**\n\n**If women took part as often as men, the labour force would grow by:** {{own.growth | percent | decimals 0 | thousands}}, with your choices **{{own.growth | choices | percent | decimals 0 | thousands}}**\n\n**Countries where more women are outside:** {{rank.higher | decimals 0 | thousands}} of {{rank.countries | decimals 0 | thousands}}, with your choices **{{rank.higher | choices | decimals 0 | thousands}} of {{rank.countries | decimals 0 | thousands}}**"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith the figures of the world the labour force would become some 18% larger. That is why economists speak of a hidden reserve. But the hours do not come from nowhere: somebody has to do the work at home, or be paid for it."
   },
   {
    "type": "chart",
    "step": "c_high"
   },
   {
    "type": "chart",
    "step": "c_both"
   },
   {
    "type": "text",
    "text": "The eight countries with the largest difference between women and men."
   },
   {
    "type": "chart",
    "step": "c_dots"
   },
   {
    "type": "text",
    "text": "Where many young women have no work or school, more women aged 25 to 54 are outside too. The line through the dots explains {{r2.value | percent | decimals 0 | thousands}} of the differences."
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
    "text": "## Work it out yourself\n\n1. **By hand:** out of 100 women 60 take part, out of 100 men 90. What share of the labour force is female? *(60 ÷ 150 = 40%.)*\n2. **By hand:** by how much does the labour force grow if women also reach 90? *(180 ÷ 150: 20%.)*\n3. **Ask:** did your grandmother have a paid job after she had children? Count the answers in your class."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nWhere a country has no recent survey, the ILO estimates the figure with a model from countries that are similar. Good for comparing, less good for judging one country. If a figure is far away from all others, look at the source first."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- ILOSTAT, participation by sex and age (EAP_2WAP_SEX_AGE_RT) and young people without work or school (EIP_2EET_SEX_RT), modelled estimates of the International Labour Organization, CC BY 4.0.\n\n**The theory**\n\n- Verick, S. [Female labor force participation and development](https://wol.iza.org/articles/female-labor-force-participation-and-development/long). *IZA World of Labor*. About the U-shape.\n- Goldin, C. (1995). The U-shaped female labor force function in economic development and economic history. In T. P. Schultz (Ed.), *Investment in Women's Human Capital*. University of Chicago Press.\n\n**Going further**\n\n- Our World in Data, [Women in the labour force](https://ourworldindata.org/grapher/female-labor-force-participation-rates). A line for every country.\n- The example 'The men who no longer look': the same questions about men."
   }
  ],
  "questions": [
   {
    "question": "Do women in poor countries have it better, then?",
    "answer": "No. They often have to work, on the land or in the market, without a contract and for little money. A high participation is not the same as a good job."
   },
   {
    "question": "What made the difference in the Netherlands?",
    "answer": "More girls went on to study, the law changed, childcare came, and above all: part-time work. Most Dutch women work part time, and these figures do not show that."
   },
   {
    "question": "Is it a matter of choice?",
    "answer": "Partly. In some countries women need permission, or it is not safe to travel. Elsewhere childcare costs more than the job pays. Figures do not show the reason."
   }
  ],
  "tour": {
   "title": "ILO: where are women missing from the labour market?: a short tour",
   "steps": [
    {
     "title": "ILO: where are women missing from the labour market?",
     "text": "Three questions to ILOSTAT about women: how many women in the prime of life neither work nor look for work, how that changed since 1990, and where young women are out of work and school more often than young men. On the world map, over time and per country.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "This example looks at people aged 25 to 54 on purpose: school is over and retirement has not begun. Worldwide 35.2% of the women of that age were outside the labour force in 2025, against 7.7% of the men. Between countries it differs far more for women than for men: in 25 of the 175 countries more than half of the women are outside, in 40 fewer than 15%. Both very poor and rich countries can have a low share, with a peak in between: the U-shaped curve of Claudia Goldin. In a farming economy almost everybody works, with industry women leave paid work, and with education and office work they come back.",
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
     "text": "Try these:\n\n1. Map men_out instead of out: which regions stand out for both women and men?\n2. Look at the poorest countries on the map: why are so few women outside the labour force there?\n3. In which countries are young men more often without work or school than young women? Sort more_young the other way round."
    }
   ]
  }
 }
}
