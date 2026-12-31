{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "world3",
 "title": "World3: the Limits to Growth model (1974), standard run",
 "version": 1,
 "assistant": {
  "aliases": {
   "bevolking": "pop",
   "wereldbevolking": "pop",
   "levensverwachting": "le",
   "geboorten": "b",
   "sterfte": "d",
   "voedsel per persoon": "fpc",
   "voedsel": "f",
   "vervuiling": "ppolx",
   "grondstoffen": "nrfr",
   "industriële productie per persoon": "iopc",
   "industriële productie": "io",
   "diensten per persoon": "sopc",
   "landbouwgrond": "al"
  }
 },
 "data": {
  "world3_constants": {
   "title": "World3 constants",
   "description": "The 64 constants of the published model. Those marked 'after pyear' act only after the policy year.",
   "read_only": true,
   "licence": "LicenseRef-Facts",
   "attribution": "Meadows et al., The Limits to Growth (1972); Dynamics of Growth in a Finite World (1974)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "sector",
     "acts",
     "description"
    ],
    "rows": [
     [
      "p1i",
      650000000,
      "population",
      "always",
      "Initial population aged 0-14 (persons)"
     ],
     [
      "p2i",
      700000000,
      "population",
      "always",
      "Initial population aged 15-44 (persons)"
     ],
     [
      "p3i",
      190000000,
      "population",
      "always",
      "Initial population aged 45-64 (persons)"
     ],
     [
      "p4i",
      60000000,
      "population",
      "always",
      "Initial population aged 65 and over (persons)"
     ],
     [
      "dcfsn",
      4,
      "population",
      "always",
      "Desired completed family size, normal (children)"
     ],
     [
      "fcest",
      4000,
      "population",
      "always",
      "Year fertility control becomes fully effective (4000 = never)"
     ],
     [
      "hsid",
      20,
      "population",
      "always",
      "Health services impact delay (years)"
     ],
     [
      "ieat",
      3,
      "population",
      "always",
      "Income expectation averaging time (years)"
     ],
     [
      "len",
      28,
      "population",
      "always",
      "Life expectancy, normal (years)"
     ],
     [
      "lpd",
      20,
      "population",
      "always",
      "Lifetime perception delay (years)"
     ],
     [
      "mtfn",
      12,
      "population",
      "always",
      "Maximum total fertility, normal (children)"
     ],
     [
      "pet",
      4000,
      "population",
      "always",
      "Year births are set equal to deaths (4000 = never)"
     ],
     [
      "rlt",
      30,
      "population",
      "always",
      "Reproductive lifetime (years)"
     ],
     [
      "sad",
      20,
      "population",
      "always",
      "Social adjustment delay (years)"
     ],
     [
      "zpgt",
      4000,
      "population",
      "always",
      "Year desired family size becomes 2 children (4000 = never)"
     ],
     [
      "ici",
      210000000000,
      "capital",
      "always",
      "Initial industrial capital (dollars)"
     ],
     [
      "sci",
      144000000000,
      "capital",
      "always",
      "Initial service capital (dollars)"
     ],
     [
      "iet",
      4000,
      "capital",
      "always",
      "Year consumption follows the desired output per capita (4000 = never)"
     ],
     [
      "iopcd",
      400,
      "capital",
      "always",
      "Industrial output per capita desired (dollars per person-year)"
     ],
     [
      "lfpf",
      0.75,
      "capital",
      "always",
      "Labour force participation fraction"
     ],
     [
      "lufdt",
      2,
      "capital",
      "always",
      "Labour utilisation fraction delay time (years)"
     ],
     [
      "icor1",
      3,
      "capital",
      "always",
      "Industrial capital-output ratio before the policy year (years)"
     ],
     [
      "icor2",
      3,
      "capital",
      "after pyear",
      "Industrial capital-output ratio after the policy year (years)"
     ],
     [
      "scor1",
      1,
      "capital",
      "always",
      "Service capital-output ratio before the policy year (years)"
     ],
     [
      "scor2",
      1,
      "capital",
      "after pyear",
      "Service capital-output ratio after the policy year (years)"
     ],
     [
      "alic1",
      14,
      "capital",
      "always",
      "Average lifetime of industrial capital before the policy year (years)"
     ],
     [
      "alic2",
      14,
      "capital",
      "after pyear",
      "Average lifetime of industrial capital after the policy year (years)"
     ],
     [
      "alsc1",
      20,
      "capital",
      "always",
      "Average lifetime of service capital before the policy year (years)"
     ],
     [
      "alsc2",
      20,
      "capital",
      "after pyear",
      "Average lifetime of service capital after the policy year (years)"
     ],
     [
      "fioac1",
      0.43,
      "capital",
      "always",
      "Fraction of industrial output to consumption before the policy year"
     ],
     [
      "fioac2",
      0.43,
      "capital",
      "after pyear",
      "Fraction of industrial output to consumption after the policy year"
     ],
     [
      "ali",
      900000000,
      "agriculture",
      "always",
      "Initial arable land (hectares)"
     ],
     [
      "pali",
      2300000000,
      "agriculture",
      "always",
      "Initial potentially arable land (hectares)"
     ],
     [
      "lfh",
      0.7,
      "agriculture",
      "always",
      "Land fraction harvested"
     ],
     [
      "palt",
      3200000000,
      "agriculture",
      "always",
      "Potentially arable land, total (hectares)"
     ],
     [
      "pl",
      0.1,
      "agriculture",
      "always",
      "Processing loss"
     ],
     [
      "alai1",
      2,
      "agriculture",
      "always",
      "Average lifetime of agricultural inputs before the policy year (years)"
     ],
     [
      "alai2",
      2,
      "agriculture",
      "after pyear",
      "Average lifetime of agricultural inputs after the policy year (years)"
     ],
     [
      "io70",
      790000000000,
      "agriculture",
      "always",
      "Industrial output in 1970 (dollars per year)"
     ],
     [
      "lyf1",
      1,
      "agriculture",
      "always",
      "Land yield factor before the policy year"
     ],
     [
      "lyf2",
      1,
      "agriculture",
      "after pyear",
      "Land yield factor after the policy year"
     ],
     [
      "sd",
      0.07,
      "agriculture",
      "always",
      "Social discount (per year)"
     ],
     [
      "uili",
      8200000,
      "agriculture",
      "always",
      "Initial urban-industrial land (hectares)"
     ],
     [
      "alln",
      6000,
      "agriculture",
      "always",
      "Average life of land, normal (years)"
     ],
     [
      "uildt",
      10,
      "agriculture",
      "always",
      "Urban-industrial land development time (years)"
     ],
     [
      "lferti",
      600,
      "agriculture",
      "always",
      "Initial land fertility (vegetable-equivalent kg per hectare-year)"
     ],
     [
      "ilf",
      600,
      "agriculture",
      "always",
      "Inherent land fertility (vegetable-equivalent kg per hectare-year)"
     ],
     [
      "fspd",
      2,
      "agriculture",
      "always",
      "Food shortage perception delay (years)"
     ],
     [
      "sfpc",
      230,
      "agriculture",
      "always",
      "Subsistence food per capita (vegetable-equivalent kg per person-year)"
     ],
     [
      "ppoli",
      25000000,
      "pollution",
      "always",
      "Initial persistent pollution (pollution units)"
     ],
     [
      "ppol70",
      136000000,
      "pollution",
      "always",
      "Persistent pollution in 1970 (pollution units)"
     ],
     [
      "ahl70",
      1.5,
      "pollution",
      "always",
      "Assimilation half-life in 1970 (years)"
     ],
     [
      "amti",
      1,
      "pollution",
      "always",
      "Agricultural materials toxicity index"
     ],
     [
      "imti",
      10,
      "pollution",
      "always",
      "Industrial materials toxicity index"
     ],
     [
      "imef",
      0.1,
      "pollution",
      "always",
      "Industrial materials emission factor"
     ],
     [
      "fipm",
      0.001,
      "pollution",
      "always",
      "Fraction of agricultural inputs that are persistent materials"
     ],
     [
      "frpm",
      0.02,
      "pollution",
      "always",
      "Fraction of resources that are persistent materials"
     ],
     [
      "ppgf1",
      1,
      "pollution",
      "always",
      "Persistent pollution generation factor before the policy year"
     ],
     [
      "ppgf2",
      1,
      "pollution",
      "after pyear",
      "Persistent pollution generation factor after the policy year"
     ],
     [
      "pptd1",
      20,
      "pollution",
      "always",
      "Persistent pollution transmission delay before the policy year (years)"
     ],
     [
      "pptd2",
      20,
      "pollution",
      "after pyear",
      "Persistent pollution transmission delay after the policy year (years)"
     ],
     [
      "nri",
      1000000000000,
      "resource",
      "always",
      "Initial nonrenewable resources (resource units)"
     ],
     [
      "nruf1",
      1,
      "resource",
      "always",
      "Nonrenewable resource usage factor before the policy year"
     ],
     [
      "nruf2",
      1,
      "resource",
      "after pyear",
      "Nonrenewable resource usage factor after the policy year"
     ]
    ]
   }
  },
  "world3_variables": {
   "title": "World3 variables",
   "description": "Readable title and sector of each of the 147 variables; the chart step uses them as chart titles.",
   "read_only": true,
   "licence": "LicenseRef-Facts",
   "attribution": "Meadows et al., The Limits to Growth (1972); Dynamics of Growth in a Finite World (1974)",
   "embedded": {
    "columns": [
     "name",
     "group",
     "title"
    ],
    "rows": [
     [
      "pop",
      "population",
      "Population [persons]"
     ],
     [
      "p1",
      "population",
      "Population aged 0-14"
     ],
     [
      "p2",
      "population",
      "Population aged 15-44"
     ],
     [
      "p3",
      "population",
      "Population aged 45-64"
     ],
     [
      "p4",
      "population",
      "Population aged 65+"
     ],
     [
      "d1",
      "population",
      "Deaths aged 0-14 [per year]"
     ],
     [
      "d2",
      "population",
      "Deaths aged 15-44 [per year]"
     ],
     [
      "d3",
      "population",
      "Deaths aged 45-64 [per year]"
     ],
     [
      "d4",
      "population",
      "Deaths aged 65+ [per year]"
     ],
     [
      "mat1",
      "population",
      "Maturation from 0-14 to 15-44 [per year]"
     ],
     [
      "mat2",
      "population",
      "Maturation from 15-44 to 45-64 [per year]"
     ],
     [
      "mat3",
      "population",
      "Maturation from 45-64 to 65+ [per year]"
     ],
     [
      "m1",
      "population",
      "Mortality aged 0-14 [per year]"
     ],
     [
      "m2",
      "population",
      "Mortality aged 15-44 [per year]"
     ],
     [
      "m3",
      "population",
      "Mortality aged 45-64 [per year]"
     ],
     [
      "m4",
      "population",
      "Mortality aged 65+ [per year]"
     ],
     [
      "d",
      "population",
      "Deaths [per year]"
     ],
     [
      "cdr",
      "population",
      "Crude death rate [per 1000 per year]"
     ],
     [
      "b",
      "population",
      "Births [per year]"
     ],
     [
      "cbr",
      "population",
      "Crude birth rate [per 1000 per year]"
     ],
     [
      "le",
      "population",
      "Life expectancy [years]"
     ],
     [
      "lmf",
      "population",
      "Lifetime multiplier from food"
     ],
     [
      "hsapc",
      "population",
      "Health services per person [$ per person per year]"
     ],
     [
      "ehspc",
      "population",
      "Effective health services per person"
     ],
     [
      "lmhs",
      "population",
      "Lifetime multiplier from health services"
     ],
     [
      "lmhs1",
      "population",
      "Lifetime multiplier from health services, before iphst"
     ],
     [
      "lmhs2",
      "population",
      "Lifetime multiplier from health services, after iphst"
     ],
     [
      "fpu",
      "population",
      "Fraction of population urban"
     ],
     [
      "cmi",
      "population",
      "Crowding multiplier from industrialisation"
     ],
     [
      "lmc",
      "population",
      "Lifetime multiplier from crowding"
     ],
     [
      "lmp",
      "population",
      "Lifetime multiplier from pollution"
     ],
     [
      "tf",
      "population",
      "Total fertility [children per woman]"
     ],
     [
      "mtf",
      "population",
      "Maximum total fertility"
     ],
     [
      "fm",
      "population",
      "Fecundity multiplier"
     ],
     [
      "dtf",
      "population",
      "Desired total fertility"
     ],
     [
      "cmple",
      "population",
      "Compensatory multiplier from perceived life expectancy"
     ],
     [
      "ple",
      "population",
      "Perceived life expectancy [years]"
     ],
     [
      "dcfs",
      "population",
      "Desired completed family size"
     ],
     [
      "sfsn",
      "population",
      "Social family size norm"
     ],
     [
      "diopc",
      "population",
      "Delayed industrial output per person"
     ],
     [
      "frsn",
      "population",
      "Family response to social norm"
     ],
     [
      "fie",
      "population",
      "Family income expectation"
     ],
     [
      "aiopc",
      "population",
      "Average industrial output per person"
     ],
     [
      "nfc",
      "population",
      "Need for fertility control"
     ],
     [
      "fsafc",
      "population",
      "Fraction of services allocated to fertility control"
     ],
     [
      "fcapc",
      "population",
      "Fertility control allocations per person"
     ],
     [
      "fcfpc",
      "population",
      "Fertility control facilities per person"
     ],
     [
      "fce",
      "population",
      "Fertility control effectiveness"
     ],
     [
      "io",
      "capital",
      "Industrial output [$ per year]"
     ],
     [
      "iopc",
      "capital",
      "Industrial output per person [$ per person per year]"
     ],
     [
      "ic",
      "capital",
      "Industrial capital [$]"
     ],
     [
      "icir",
      "capital",
      "Industrial capital investment [$ per year]"
     ],
     [
      "icdr",
      "capital",
      "Industrial capital depreciation [$ per year]"
     ],
     [
      "icor",
      "capital",
      "Industrial capital-output ratio [years]"
     ],
     [
      "alic",
      "capital",
      "Average lifetime of industrial capital [years]"
     ],
     [
      "fioai",
      "capital",
      "Fraction of industrial output to industry"
     ],
     [
      "fioac",
      "capital",
      "Fraction of industrial output to consumption"
     ],
     [
      "fioacc",
      "capital",
      "Fraction of industrial output to consumption, constant"
     ],
     [
      "fioacv",
      "capital",
      "Fraction of industrial output to consumption, variable"
     ],
     [
      "sc",
      "capital",
      "Service capital [$]"
     ],
     [
      "scir",
      "capital",
      "Service capital investment [$ per year]"
     ],
     [
      "scdr",
      "capital",
      "Service capital depreciation [$ per year]"
     ],
     [
      "alsc",
      "capital",
      "Average lifetime of service capital [years]"
     ],
     [
      "scor",
      "capital",
      "Service capital-output ratio [years]"
     ],
     [
      "so",
      "capital",
      "Service output [$ per year]"
     ],
     [
      "sopc",
      "capital",
      "Service output per person [$ per person per year]"
     ],
     [
      "isopc",
      "capital",
      "Indicated service output per person"
     ],
     [
      "isopc1",
      "capital",
      "Indicated service output per person, before pyear"
     ],
     [
      "isopc2",
      "capital",
      "Indicated service output per person, after pyear"
     ],
     [
      "fioas",
      "capital",
      "Fraction of industrial output to services"
     ],
     [
      "fioas1",
      "capital",
      "Fraction of industrial output to services, before pyear"
     ],
     [
      "fioas2",
      "capital",
      "Fraction of industrial output to services, after pyear"
     ],
     [
      "j",
      "capital",
      "Jobs"
     ],
     [
      "pjis",
      "capital",
      "Potential jobs in industry"
     ],
     [
      "jpicu",
      "capital",
      "Jobs per industrial capital unit [per $]"
     ],
     [
      "pjss",
      "capital",
      "Potential jobs in services"
     ],
     [
      "jpscu",
      "capital",
      "Jobs per service capital unit [per $]"
     ],
     [
      "pjas",
      "capital",
      "Potential jobs in agriculture"
     ],
     [
      "jph",
      "capital",
      "Jobs per hectare"
     ],
     [
      "lf",
      "capital",
      "Labour force"
     ],
     [
      "luf",
      "capital",
      "Labour utilisation fraction"
     ],
     [
      "lufd",
      "capital",
      "Labour utilisation fraction, delayed"
     ],
     [
      "cuf",
      "capital",
      "Capital utilisation fraction"
     ],
     [
      "al",
      "agriculture",
      "Arable land [hectares]"
     ],
     [
      "pal",
      "agriculture",
      "Potentially arable land [hectares]"
     ],
     [
      "lfc",
      "agriculture",
      "Land fraction cultivated"
     ],
     [
      "f",
      "agriculture",
      "Food [vegetable-equivalent kg per year]"
     ],
     [
      "fpc",
      "agriculture",
      "Food per person [kg per person per year]"
     ],
     [
      "ifpc",
      "agriculture",
      "Indicated food per person"
     ],
     [
      "ifpc1",
      "agriculture",
      "Indicated food per person, before pyear"
     ],
     [
      "ifpc2",
      "agriculture",
      "Indicated food per person, after pyear"
     ],
     [
      "tai",
      "agriculture",
      "Total agricultural investment [$ per year]"
     ],
     [
      "fioaa",
      "agriculture",
      "Fraction of industrial output to agriculture"
     ],
     [
      "fioaa1",
      "agriculture",
      "Fraction of industrial output to agriculture, before pyear"
     ],
     [
      "fioaa2",
      "agriculture",
      "Fraction of industrial output to agriculture, after pyear"
     ],
     [
      "ldr",
      "agriculture",
      "Land development rate [hectares per year]"
     ],
     [
      "dcph",
      "agriculture",
      "Development cost per hectare [$ per hectare]"
     ],
     [
      "cai",
      "agriculture",
      "Current agricultural inputs [$ per year]"
     ],
     [
      "ai",
      "agriculture",
      "Agricultural inputs [$ per year]"
     ],
     [
      "alai",
      "agriculture",
      "Average lifetime of agricultural inputs [years]"
     ],
     [
      "aiph",
      "agriculture",
      "Agricultural inputs per hectare [$ per hectare per year]"
     ],
     [
      "lymc",
      "agriculture",
      "Land yield multiplier from capital"
     ],
     [
      "ly",
      "agriculture",
      "Land yield [kg per hectare per year]"
     ],
     [
      "lyf",
      "agriculture",
      "Land yield factor"
     ],
     [
      "lymap",
      "agriculture",
      "Land yield multiplier from air pollution"
     ],
     [
      "lymap1",
      "agriculture",
      "Land yield multiplier from air pollution, before pyear"
     ],
     [
      "lymap2",
      "agriculture",
      "Land yield multiplier from air pollution, after pyear"
     ],
     [
      "fiald",
      "agriculture",
      "Fraction of inputs to land development"
     ],
     [
      "mpld",
      "agriculture",
      "Marginal productivity of land development"
     ],
     [
      "mpai",
      "agriculture",
      "Marginal productivity of agricultural inputs"
     ],
     [
      "mlymc",
      "agriculture",
      "Marginal land yield multiplier from capital"
     ],
     [
      "all",
      "agriculture",
      "Average life of land [years]"
     ],
     [
      "llmy",
      "agriculture",
      "Land life multiplier from yield"
     ],
     [
      "llmy1",
      "agriculture",
      "Land life multiplier from yield, before pyear"
     ],
     [
      "llmy2",
      "agriculture",
      "Land life multiplier from yield, after pyear"
     ],
     [
      "ler",
      "agriculture",
      "Land erosion rate [hectares per year]"
     ],
     [
      "uilpc",
      "agriculture",
      "Urban-industrial land per person [hectares]"
     ],
     [
      "uilr",
      "agriculture",
      "Urban-industrial land required [hectares]"
     ],
     [
      "lrui",
      "agriculture",
      "Land removal for urban-industrial use [hectares per year]"
     ],
     [
      "uil",
      "agriculture",
      "Urban-industrial land [hectares]"
     ],
     [
      "lfert",
      "agriculture",
      "Land fertility [kg per hectare per year]"
     ],
     [
      "lfdr",
      "agriculture",
      "Land fertility degradation rate [per year]"
     ],
     [
      "lfd",
      "agriculture",
      "Land fertility degradation"
     ],
     [
      "lfr",
      "agriculture",
      "Land fertility regeneration"
     ],
     [
      "lfrt",
      "agriculture",
      "Land fertility regeneration time [years]"
     ],
     [
      "falm",
      "agriculture",
      "Fraction of inputs to land maintenance"
     ],
     [
      "fr",
      "agriculture",
      "Food ratio"
     ],
     [
      "pfr",
      "agriculture",
      "Perceived food ratio"
     ],
     [
      "ppol",
      "pollution",
      "Persistent pollution [pollution units]"
     ],
     [
      "ppolx",
      "pollution",
      "Persistent pollution index (1970 = 1)"
     ],
     [
      "ppgr",
      "pollution",
      "Persistent pollution generation [per year]"
     ],
     [
      "ppgio",
      "pollution",
      "Persistent pollution from industry [per year]"
     ],
     [
      "ppgao",
      "pollution",
      "Persistent pollution from agriculture [per year]"
     ],
     [
      "ppgf",
      "pollution",
      "Persistent pollution generation factor"
     ],
     [
      "pptd",
      "pollution",
      "Persistent pollution transmission delay [years]"
     ],
     [
      "ppapr",
      "pollution",
      "Persistent pollution appearance rate [per year]"
     ],
     [
      "ppasr",
      "pollution",
      "Persistent pollution assimilation rate [per year]"
     ],
     [
      "ahl",
      "pollution",
      "Assimilation half-life [years]"
     ],
     [
      "ahlm",
      "pollution",
      "Assimilation half-life multiplier"
     ],
     [
      "nr",
      "resource",
      "Nonrenewable resources [resource units]"
     ],
     [
      "nrfr",
      "resource",
      "Nonrenewable resources left (fraction)"
     ],
     [
      "nrur",
      "resource",
      "Nonrenewable resource use [per year]"
     ],
     [
      "nruf",
      "resource",
      "Nonrenewable resource use factor"
     ],
     [
      "pcrum",
      "resource",
      "Resource use per person multiplier"
     ],
     [
      "fcaor",
      "resource",
      "Fraction of capital to obtaining resources"
     ],
     [
      "fcaor1",
      "resource",
      "Fraction of capital to obtaining resources, before pyear"
     ],
     [
      "fcaor2",
      "resource",
      "Fraction of capital to obtaining resources, after pyear"
     ]
    ]
   }
  },
  "world3_tables": {
   "title": "World3 lookup tables",
   "description": "The 46 lookup tables, one row per point. Between points the model interpolates linearly; outside the table it keeps the end value.",
   "read_only": true,
   "licence": "LicenseRef-Facts",
   "attribution": "Meadows et al., The Limits to Growth (1972); Dynamics of Growth in a Finite World (1974)",
   "embedded": {
    "columns": [
     "table",
     "sector",
     "input",
     "x",
     "y"
    ],
    "rows": [
     [
      "m1",
      "population",
      "LE",
      20,
      0.0567
     ],
     [
      "m1",
      "population",
      "LE",
      30,
      0.0366
     ],
     [
      "m1",
      "population",
      "LE",
      40,
      0.0243
     ],
     [
      "m1",
      "population",
      "LE",
      50,
      0.0155
     ],
     [
      "m1",
      "population",
      "LE",
      60,
      0.0082
     ],
     [
      "m1",
      "population",
      "LE",
      70,
      0.0023
     ],
     [
      "m1",
      "population",
      "LE",
      80,
      0.001
     ],
     [
      "m2",
      "population",
      "LE",
      20,
      0.0266
     ],
     [
      "m2",
      "population",
      "LE",
      30,
      0.0171
     ],
     [
      "m2",
      "population",
      "LE",
      40,
      0.011
     ],
     [
      "m2",
      "population",
      "LE",
      50,
      0.0065
     ],
     [
      "m2",
      "population",
      "LE",
      60,
      0.004
     ],
     [
      "m2",
      "population",
      "LE",
      70,
      0.0016
     ],
     [
      "m2",
      "population",
      "LE",
      80,
      0.0008
     ],
     [
      "m3",
      "population",
      "LE",
      20,
      0.0562
     ],
     [
      "m3",
      "population",
      "LE",
      30,
      0.0373
     ],
     [
      "m3",
      "population",
      "LE",
      40,
      0.0252
     ],
     [
      "m3",
      "population",
      "LE",
      50,
      0.0171
     ],
     [
      "m3",
      "population",
      "LE",
      60,
      0.0118
     ],
     [
      "m3",
      "population",
      "LE",
      70,
      0.0083
     ],
     [
      "m3",
      "population",
      "LE",
      80,
      0.006
     ],
     [
      "m4",
      "population",
      "LE",
      20,
      0.13
     ],
     [
      "m4",
      "population",
      "LE",
      30,
      0.11
     ],
     [
      "m4",
      "population",
      "LE",
      40,
      0.09
     ],
     [
      "m4",
      "population",
      "LE",
      50,
      0.07
     ],
     [
      "m4",
      "population",
      "LE",
      60,
      0.06
     ],
     [
      "m4",
      "population",
      "LE",
      70,
      0.05
     ],
     [
      "m4",
      "population",
      "LE",
      80,
      0.04
     ],
     [
      "lmf",
      "population",
      "FPC/SFPC",
      0,
      0
     ],
     [
      "lmf",
      "population",
      "FPC/SFPC",
      1,
      1
     ],
     [
      "lmf",
      "population",
      "FPC/SFPC",
      2,
      1.2
     ],
     [
      "lmf",
      "population",
      "FPC/SFPC",
      3,
      1.3
     ],
     [
      "lmf",
      "population",
      "FPC/SFPC",
      4,
      1.35
     ],
     [
      "lmf",
      "population",
      "FPC/SFPC",
      5,
      1.4
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      0,
      0
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      250,
      20
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      500,
      50
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      750,
      95
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      1000,
      140
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      1250,
      175
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      1500,
      200
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      1750,
      220
     ],
     [
      "hsapc",
      "population",
      "SOPC",
      2000,
      230
     ],
     [
      "lmhs1",
      "population",
      "EHSPC",
      0,
      1
     ],
     [
      "lmhs1",
      "population",
      "EHSPC",
      20,
      1.1
     ],
     [
      "lmhs1",
      "population",
      "EHSPC",
      40,
      1.4
     ],
     [
      "lmhs1",
      "population",
      "EHSPC",
      60,
      1.6
     ],
     [
      "lmhs1",
      "population",
      "EHSPC",
      80,
      1.7
     ],
     [
      "lmhs1",
      "population",
      "EHSPC",
      100,
      1.8
     ],
     [
      "lmhs2",
      "population",
      "EHSPC",
      0,
      1
     ],
     [
      "lmhs2",
      "population",
      "EHSPC",
      20,
      1.4
     ],
     [
      "lmhs2",
      "population",
      "EHSPC",
      40,
      1.6
     ],
     [
      "lmhs2",
      "population",
      "EHSPC",
      60,
      1.8
     ],
     [
      "lmhs2",
      "population",
      "EHSPC",
      80,
      1.95
     ],
     [
      "lmhs2",
      "population",
      "EHSPC",
      100,
      2
     ],
     [
      "fpu",
      "population",
      "POP",
      0,
      0
     ],
     [
      "fpu",
      "population",
      "POP",
      2000000000,
      0.2
     ],
     [
      "fpu",
      "population",
      "POP",
      4000000000,
      0.4
     ],
     [
      "fpu",
      "population",
      "POP",
      6000000000,
      0.5
     ],
     [
      "fpu",
      "population",
      "POP",
      8000000000,
      0.58
     ],
     [
      "fpu",
      "population",
      "POP",
      10000000000,
      0.65
     ],
     [
      "fpu",
      "population",
      "POP",
      12000000000,
      0.72
     ],
     [
      "fpu",
      "population",
      "POP",
      14000000000,
      0.78
     ],
     [
      "fpu",
      "population",
      "POP",
      16000000000,
      0.8
     ],
     [
      "cmi",
      "population",
      "IOPC",
      0,
      0.5
     ],
     [
      "cmi",
      "population",
      "IOPC",
      200,
      0.05
     ],
     [
      "cmi",
      "population",
      "IOPC",
      400,
      -0.1
     ],
     [
      "cmi",
      "population",
      "IOPC",
      600,
      -0.08
     ],
     [
      "cmi",
      "population",
      "IOPC",
      800,
      -0.02
     ],
     [
      "cmi",
      "population",
      "IOPC",
      1000,
      0.05
     ],
     [
      "cmi",
      "population",
      "IOPC",
      1200,
      0.1
     ],
     [
      "cmi",
      "population",
      "IOPC",
      1400,
      0.15
     ],
     [
      "cmi",
      "population",
      "IOPC",
      1600,
      0.2
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      0,
      1
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      10,
      0.99
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      20,
      0.97
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      30,
      0.95
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      40,
      0.9
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      50,
      0.85
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      60,
      0.75
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      70,
      0.65
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      80,
      0.55
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      90,
      0.4
     ],
     [
      "lmp",
      "population",
      "PPOLX",
      100,
      0.2
     ],
     [
      "fm",
      "population",
      "LE",
      0,
      0
     ],
     [
      "fm",
      "population",
      "LE",
      10,
      0.2
     ],
     [
      "fm",
      "population",
      "LE",
      20,
      0.4
     ],
     [
      "fm",
      "population",
      "LE",
      30,
      0.6
     ],
     [
      "fm",
      "population",
      "LE",
      40,
      0.8
     ],
     [
      "fm",
      "population",
      "LE",
      50,
      0.9
     ],
     [
      "fm",
      "population",
      "LE",
      60,
      1
     ],
     [
      "fm",
      "population",
      "LE",
      70,
      1.05
     ],
     [
      "fm",
      "population",
      "LE",
      80,
      1.1
     ],
     [
      "cmple",
      "population",
      "PLE",
      0,
      3
     ],
     [
      "cmple",
      "population",
      "PLE",
      10,
      2.1
     ],
     [
      "cmple",
      "population",
      "PLE",
      20,
      1.6
     ],
     [
      "cmple",
      "population",
      "PLE",
      30,
      1.4
     ],
     [
      "cmple",
      "population",
      "PLE",
      40,
      1.3
     ],
     [
      "cmple",
      "population",
      "PLE",
      50,
      1.2
     ],
     [
      "cmple",
      "population",
      "PLE",
      60,
      1.1
     ],
     [
      "cmple",
      "population",
      "PLE",
      70,
      1.05
     ],
     [
      "cmple",
      "population",
      "PLE",
      80,
      1
     ],
     [
      "sfsn",
      "population",
      "DIOPC",
      0,
      1.25
     ],
     [
      "sfsn",
      "population",
      "DIOPC",
      200,
      1
     ],
     [
      "sfsn",
      "population",
      "DIOPC",
      400,
      0.9
     ],
     [
      "sfsn",
      "population",
      "DIOPC",
      600,
      0.8
     ],
     [
      "sfsn",
      "population",
      "DIOPC",
      800,
      0.75
     ],
     [
      "frsn",
      "population",
      "FIE",
      -0.2,
      0.5
     ],
     [
      "frsn",
      "population",
      "FIE",
      -0.1,
      0.6
     ],
     [
      "frsn",
      "population",
      "FIE",
      0,
      0.7
     ],
     [
      "frsn",
      "population",
      "FIE",
      0.1,
      0.85
     ],
     [
      "frsn",
      "population",
      "FIE",
      0.2,
      1
     ],
     [
      "fce_toclip",
      "population",
      "FCFPC",
      0,
      0.75
     ],
     [
      "fce_toclip",
      "population",
      "FCFPC",
      0.5,
      0.85
     ],
     [
      "fce_toclip",
      "population",
      "FCFPC",
      1,
      0.9
     ],
     [
      "fce_toclip",
      "population",
      "FCFPC",
      1.5,
      0.95
     ],
     [
      "fce_toclip",
      "population",
      "FCFPC",
      2,
      0.98
     ],
     [
      "fce_toclip",
      "population",
      "FCFPC",
      2.5,
      0.99
     ],
     [
      "fce_toclip",
      "population",
      "FCFPC",
      3,
      1
     ],
     [
      "fsafc",
      "population",
      "NFC",
      0,
      0
     ],
     [
      "fsafc",
      "population",
      "NFC",
      2,
      0.005
     ],
     [
      "fsafc",
      "population",
      "NFC",
      4,
      0.015
     ],
     [
      "fsafc",
      "population",
      "NFC",
      6,
      0.025
     ],
     [
      "fsafc",
      "population",
      "NFC",
      8,
      0.03
     ],
     [
      "fsafc",
      "population",
      "NFC",
      10,
      0.035
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      0,
      0.3
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      0.2,
      0.32
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      0.4,
      0.34
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      0.6,
      0.36
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      0.8,
      0.38
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      1,
      0.43
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      1.2,
      0.73
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      1.4,
      0.77
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      1.6,
      0.81
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      1.8,
      0.82
     ],
     [
      "fioacv",
      "capital",
      "IOPC/IOPCD",
      2,
      0.83
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      0,
      40
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      200,
      300
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      400,
      640
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      600,
      1000
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      800,
      1220
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      1000,
      1450
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      1200,
      1650
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      1400,
      1800
     ],
     [
      "isopc1",
      "capital",
      "IOPC",
      1600,
      2000
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      0,
      40
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      200,
      300
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      400,
      640
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      600,
      1000
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      800,
      1220
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      1000,
      1450
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      1200,
      1650
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      1400,
      1800
     ],
     [
      "isopc2",
      "capital",
      "IOPC",
      1600,
      2000
     ],
     [
      "fioas1",
      "capital",
      "SOPC/ISOPC",
      0,
      0.3
     ],
     [
      "fioas1",
      "capital",
      "SOPC/ISOPC",
      0.5,
      0.2
     ],
     [
      "fioas1",
      "capital",
      "SOPC/ISOPC",
      1,
      0.1
     ],
     [
      "fioas1",
      "capital",
      "SOPC/ISOPC",
      1.5,
      0.05
     ],
     [
      "fioas1",
      "capital",
      "SOPC/ISOPC",
      2,
      0
     ],
     [
      "fioas2",
      "capital",
      "SOPC/ISOPC",
      0,
      0.3
     ],
     [
      "fioas2",
      "capital",
      "SOPC/ISOPC",
      0.5,
      0.2
     ],
     [
      "fioas2",
      "capital",
      "SOPC/ISOPC",
      1,
      0.1
     ],
     [
      "fioas2",
      "capital",
      "SOPC/ISOPC",
      1.5,
      0.05
     ],
     [
      "fioas2",
      "capital",
      "SOPC/ISOPC",
      2,
      0
     ],
     [
      "jpicu",
      "capital",
      "IOPC",
      50,
      0.00037
     ],
     [
      "jpicu",
      "capital",
      "IOPC",
      200,
      0.00018
     ],
     [
      "jpicu",
      "capital",
      "IOPC",
      350,
      0.00012
     ],
     [
      "jpicu",
      "capital",
      "IOPC",
      500,
      9e-05
     ],
     [
      "jpicu",
      "capital",
      "IOPC",
      650,
      7e-05
     ],
     [
      "jpicu",
      "capital",
      "IOPC",
      800,
      6e-05
     ],
     [
      "jpscu",
      "capital",
      "SOPC",
      50,
      0.0011
     ],
     [
      "jpscu",
      "capital",
      "SOPC",
      200,
      0.0006
     ],
     [
      "jpscu",
      "capital",
      "SOPC",
      350,
      0.00035
     ],
     [
      "jpscu",
      "capital",
      "SOPC",
      500,
      0.0002
     ],
     [
      "jpscu",
      "capital",
      "SOPC",
      650,
      0.00015
     ],
     [
      "jpscu",
      "capital",
      "SOPC",
      800,
      0.00015
     ],
     [
      "jph",
      "capital",
      "AIPH",
      2,
      2
     ],
     [
      "jph",
      "capital",
      "AIPH",
      6,
      0.5
     ],
     [
      "jph",
      "capital",
      "AIPH",
      10,
      0.4
     ],
     [
      "jph",
      "capital",
      "AIPH",
      14,
      0.3
     ],
     [
      "jph",
      "capital",
      "AIPH",
      18,
      0.27
     ],
     [
      "jph",
      "capital",
      "AIPH",
      22,
      0.24
     ],
     [
      "jph",
      "capital",
      "AIPH",
      26,
      0.2
     ],
     [
      "jph",
      "capital",
      "AIPH",
      30,
      0.2
     ],
     [
      "cuf",
      "capital",
      "LUFD",
      1,
      1
     ],
     [
      "cuf",
      "capital",
      "LUFD",
      3,
      0.9
     ],
     [
      "cuf",
      "capital",
      "LUFD",
      5,
      0.7
     ],
     [
      "cuf",
      "capital",
      "LUFD",
      7,
      0.3
     ],
     [
      "cuf",
      "capital",
      "LUFD",
      9,
      0.1
     ],
     [
      "cuf",
      "capital",
      "LUFD",
      11,
      0.1
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      0,
      230
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      200,
      480
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      400,
      690
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      600,
      850
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      800,
      970
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      1000,
      1070
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      1200,
      1150
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      1400,
      1210
     ],
     [
      "ifpc1",
      "agriculture",
      "IOPC",
      1600,
      1250
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      0,
      230
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      200,
      480
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      400,
      690
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      600,
      850
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      800,
      970
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      1000,
      1070
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      1200,
      1150
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      1400,
      1210
     ],
     [
      "ifpc2",
      "agriculture",
      "IOPC",
      1600,
      1250
     ],
     [
      "fioaa1",
      "agriculture",
      "FPC/IFPC",
      0,
      0.4
     ],
     [
      "fioaa1",
      "agriculture",
      "FPC/IFPC",
      0.5,
      0.2
     ],
     [
      "fioaa1",
      "agriculture",
      "FPC/IFPC",
      1,
      0.1
     ],
     [
      "fioaa1",
      "agriculture",
      "FPC/IFPC",
      1.5,
      0.025
     ],
     [
      "fioaa1",
      "agriculture",
      "FPC/IFPC",
      2,
      0
     ],
     [
      "fioaa1",
      "agriculture",
      "FPC/IFPC",
      2.5,
      0
     ],
     [
      "fioaa2",
      "agriculture",
      "FPC/IFPC",
      0,
      0.4
     ],
     [
      "fioaa2",
      "agriculture",
      "FPC/IFPC",
      0.5,
      0.2
     ],
     [
      "fioaa2",
      "agriculture",
      "FPC/IFPC",
      1,
      0.1
     ],
     [
      "fioaa2",
      "agriculture",
      "FPC/IFPC",
      1.5,
      0.025
     ],
     [
      "fioaa2",
      "agriculture",
      "FPC/IFPC",
      2,
      0
     ],
     [
      "fioaa2",
      "agriculture",
      "FPC/IFPC",
      2.5,
      0
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0,
      100000
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.1,
      7400
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.2,
      5200
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.3,
      3500
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.4,
      2400
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.5,
      1500
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.6,
      750
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.7,
      300
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.8,
      150
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      0.9,
      75
     ],
     [
      "dcph",
      "agriculture",
      "PAL",
      1,
      50
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      0,
      1
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      40,
      3
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      80,
      3.8
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      120,
      4.4
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      160,
      4.9
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      200,
      5.4
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      240,
      5.7
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      280,
      6
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      320,
      6.3
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      360,
      6.6
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      400,
      6.9
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      440,
      7.2
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      480,
      7.4
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      520,
      7.6
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      560,
      7.8
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      600,
      8
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      640,
      8.2
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      680,
      8.4
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      720,
      8.6
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      760,
      8.8
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      800,
      9
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      840,
      9.2
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      880,
      9.4
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      920,
      9.6
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      960,
      9.8
     ],
     [
      "lymc",
      "agriculture",
      "AIPH",
      1000,
      10
     ],
     [
      "lymap1",
      "agriculture",
      "IO/IO70",
      0,
      1
     ],
     [
      "lymap1",
      "agriculture",
      "IO/IO70",
      10,
      1
     ],
     [
      "lymap1",
      "agriculture",
      "IO/IO70",
      20,
      0.7
     ],
     [
      "lymap1",
      "agriculture",
      "IO/IO70",
      30,
      0.4
     ],
     [
      "lymap2",
      "agriculture",
      "IO/IO70",
      0,
      1
     ],
     [
      "lymap2",
      "agriculture",
      "IO/IO70",
      10,
      1
     ],
     [
      "lymap2",
      "agriculture",
      "IO/IO70",
      20,
      0.7
     ],
     [
      "lymap2",
      "agriculture",
      "IO/IO70",
      30,
      0.4
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      0,
      0
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      0.25,
      0.05
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      0.5,
      0.15
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      0.75,
      0.3
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      1,
      0.5
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      1.25,
      0.7
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      1.5,
      0.85
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      1.75,
      0.95
     ],
     [
      "fiald",
      "agriculture",
      "MPLD/MPAI",
      2,
      1
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      0,
      0.075
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      40,
      0.03
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      80,
      0.015
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      120,
      0.011
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      160,
      0.009
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      200,
      0.008
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      240,
      0.007
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      280,
      0.006
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      320,
      0.005
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      360,
      0.005
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      400,
      0.005
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      440,
      0.005
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      480,
      0.005
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      520,
      0.005
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      560,
      0.005
     ],
     [
      "mlymc",
      "agriculture",
      "AIPH",
      600,
      0.005
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      0,
      1.2
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      1,
      1
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      2,
      0.63
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      3,
      0.36
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      4,
      0.16
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      5,
      0.055
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      6,
      0.04
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      7,
      0.025
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      8,
      0.015
     ],
     [
      "llmy1",
      "agriculture",
      "LY/ILF",
      9,
      0.01
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      0,
      1.2
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      1,
      1
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      2,
      0.63
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      3,
      0.36
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      4,
      0.16
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      5,
      0.055
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      6,
      0.04
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      7,
      0.025
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      8,
      0.015
     ],
     [
      "llmy2",
      "agriculture",
      "LY/ILF",
      9,
      0.01
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      0,
      0.005
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      200,
      0.008
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      400,
      0.015
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      600,
      0.025
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      800,
      0.04
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      1000,
      0.055
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      1200,
      0.07
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      1400,
      0.08
     ],
     [
      "uilpc",
      "agriculture",
      "IOPC",
      1600,
      0.09
     ],
     [
      "lfdr",
      "agriculture",
      "PPOLX",
      0,
      0
     ],
     [
      "lfdr",
      "agriculture",
      "PPOLX",
      10,
      0.1
     ],
     [
      "lfdr",
      "agriculture",
      "PPOLX",
      20,
      0.3
     ],
     [
      "lfdr",
      "agriculture",
      "PPOLX",
      30,
      0.5
     ],
     [
      "lfrt",
      "agriculture",
      "FALM",
      0,
      20
     ],
     [
      "lfrt",
      "agriculture",
      "FALM",
      0.02,
      13
     ],
     [
      "lfrt",
      "agriculture",
      "FALM",
      0.04,
      8
     ],
     [
      "lfrt",
      "agriculture",
      "FALM",
      0.06,
      4
     ],
     [
      "lfrt",
      "agriculture",
      "FALM",
      0.08,
      2
     ],
     [
      "lfrt",
      "agriculture",
      "FALM",
      0.1,
      2
     ],
     [
      "falm",
      "agriculture",
      "PFR",
      0,
      0
     ],
     [
      "falm",
      "agriculture",
      "PFR",
      1,
      0.04
     ],
     [
      "falm",
      "agriculture",
      "PFR",
      2,
      0.07
     ],
     [
      "falm",
      "agriculture",
      "PFR",
      3,
      0.09
     ],
     [
      "falm",
      "agriculture",
      "PFR",
      4,
      0.1
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      0,
      0
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      200,
      0.85
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      400,
      2.6
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      600,
      4.4
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      800,
      5.4
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      1000,
      6.2
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      1200,
      6.8
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      1400,
      7
     ],
     [
      "pcrum",
      "resource",
      "IOPC",
      1600,
      7
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0,
      1
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.1,
      0.9
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.2,
      0.7
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.3,
      0.5
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.4,
      0.2
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.5,
      0.1
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.6,
      0.05
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.7,
      0.05
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.8,
      0.05
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      0.9,
      0.05
     ],
     [
      "fcaor1",
      "resource",
      "NRFR",
      1,
      0.05
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0,
      1
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.1,
      0.9
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.2,
      0.7
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.3,
      0.5
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.4,
      0.2
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.5,
      0.1
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.6,
      0.05
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.7,
      0.05
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.8,
      0.05
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      0.9,
      0.05
     ],
     [
      "fcaor2",
      "resource",
      "NRFR",
      1,
      0.05
     ],
     [
      "ahlm",
      "pollution",
      "PPOLX",
      1,
      1
     ],
     [
      "ahlm",
      "pollution",
      "PPOLX",
      251,
      11
     ],
     [
      "ahlm",
      "pollution",
      "PPOLX",
      501,
      21
     ],
     [
      "ahlm",
      "pollution",
      "PPOLX",
      751,
      31
     ],
     [
      "ahlm",
      "pollution",
      "PPOLX",
      1001,
      41
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "How many raw materials there are, and how dirty production is.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "resources",
      1
     ],
     [
      "dirt",
      1
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "world3",
  "title": "World3 standard run, 1900-2100",
  "description": "Reads the constants and lookup tables from the model file. Each sector step owns its sector's constants and tables (change a constant for one run in its params.constants); the solver integrates the five sectors together, because they are coupled in every time step. The chart step draws the main variables; every other variable can be shown on demand.",
  "steps": [
   {
    "id": "constants",
    "title": "Constants",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "world3_constants"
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
    "id": "con_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The constants with your choices: the choices next to it",
    "inputs": {
     "left": "constants.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "con_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The constants with your choices",
    "inputs": {
     "data": "con_ready_c.data"
    },
    "params": {
     "name": "value",
     "expr": "value * resources if name == 'nri' else (value * dirt if name == 'ppgf1' or name == 'ppgf2' else value)"
    }
   },
   {
    "id": "con_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The constants with your choices",
    "inputs": {
     "data": "con_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "name"
      },
      {
       "column": "value"
      },
      {
       "column": "sector"
      },
      {
       "column": "acts"
      },
      {
       "column": "description"
      }
     ]
    }
   },
   {
    "id": "k_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The constants in one row",
    "inputs": {
     "data": "constants.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "tables",
    "title": "Lookup tables",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "world3_tables"
    }
   },
   {
    "id": "population",
    "title": "Population",
    "group": "World3",
    "module": "sim.world3_sector",
    "version": "1.0.0",
    "inputs": {
     "constants": "con_ready.data",
     "tables": "tables.data"
    },
    "params": {
     "sector": "population"
    }
   },
   {
    "id": "capital",
    "title": "Capital",
    "group": "World3",
    "module": "sim.world3_sector",
    "version": "1.0.0",
    "inputs": {
     "constants": "con_ready.data",
     "tables": "tables.data"
    },
    "params": {
     "sector": "capital"
    }
   },
   {
    "id": "agriculture",
    "title": "Agriculture",
    "group": "World3",
    "module": "sim.world3_sector",
    "version": "1.0.0",
    "inputs": {
     "constants": "con_ready.data",
     "tables": "tables.data"
    },
    "params": {
     "sector": "agriculture"
    }
   },
   {
    "id": "pollution",
    "title": "Pollution",
    "group": "World3",
    "module": "sim.world3_sector",
    "version": "1.0.0",
    "inputs": {
     "constants": "con_ready.data",
     "tables": "tables.data"
    },
    "params": {
     "sector": "pollution"
    }
   },
   {
    "id": "resource",
    "title": "Resource",
    "group": "World3",
    "module": "sim.world3_sector",
    "version": "1.0.0",
    "inputs": {
     "constants": "con_ready.data",
     "tables": "tables.data"
    },
    "params": {
     "sector": "resource"
    }
   },
   {
    "id": "world3",
    "title": "Solve",
    "group": "World3",
    "module": "sim.world3_solve",
    "version": "1.0.0",
    "inputs": {
     "population": "population.sector",
     "capital": "capital.sector",
     "agriculture": "agriculture.sector",
     "pollution": "pollution.sector",
     "resource": "resource.sector"
    },
    "params": {
     "year_min": 1900,
     "year_max": 2100,
     "dt": 0.5,
     "pyear": 1975,
     "iphst": 1940
    },
    "show": {
     "what": "output",
     "rows": 5,
     "sample": "first"
    }
   },
   {
    "id": "w_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In readable units",
    "inputs": {
     "data": "world3.all"
    },
    "params": {
     "name": "pop_bn",
     "expr": "pop / 1000000000"
    }
   },
   {
    "id": "w",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In readable units",
    "inputs": {
     "data": "w_1.data"
    },
    "params": {
     "name": "left",
     "expr": "100 * nrfr"
    }
   },
   {
    "id": "c_left",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Resources left, %",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "left"
     ],
     "type": "line",
     "names": [
      {
       "column": "left",
       "name": "Resources left, %"
      }
     ],
     "colours": [
      {
       "name": "left",
       "colour": "brown"
      }
     ],
     "chart_size": "medium",
     "title": "Raw materials left, % of 1900"
    }
   },
   {
    "id": "c_ppolx",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pollution, 1970 is 1",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "ppolx"
     ],
     "type": "line",
     "names": [
      {
       "column": "ppolx",
       "name": "Pollution, 1970 is 1"
      }
     ],
     "colours": [
      {
       "name": "ppolx",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Lasting pollution, 1970 is 1"
    }
   },
   {
    "id": "c_fpc",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Food per person, kg",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "fpc"
     ],
     "type": "line",
     "names": [
      {
       "column": "fpc",
       "name": "Food per person, kg"
      }
     ],
     "colours": [
      {
       "name": "fpc",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Food per person, kg of grain a year"
    }
   },
   {
    "id": "c_iopc",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Industrial output per person, dollars",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "iopc"
     ],
     "type": "line",
     "names": [
      {
       "column": "iopc",
       "name": "Industrial output per person, dollars"
      }
     ],
     "colours": [
      {
       "name": "iopc",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Industrial output per person, dollars of 1968"
    }
   },
   {
    "id": "c_pop_bn",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People, billions",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "pop_bn"
     ],
     "type": "line",
     "names": [
      {
       "column": "pop_bn",
       "name": "People, billions"
      }
     ],
     "colours": [
      {
       "name": "pop_bn",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People in the world, billions"
    }
   },
   {
    "id": "w_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The year 2100",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "w_max",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The highest values",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "pop_bn",
       "name": "max_pop_bn"
      },
      {
       "fn": "max",
       "column": "iopc",
       "name": "max_iopc"
      },
      {
       "fn": "max",
       "column": "fpc",
       "name": "max_fpc"
      },
      {
       "fn": "max",
       "column": "ppolx",
       "name": "max_ppolx"
      }
     ]
    }
   },
   {
    "id": "w_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to the highest values",
    "inputs": {
     "left": "w.data",
     "right": "w_max.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "w_io_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year with most industrial output",
    "inputs": {
     "data": "w_c.data"
    },
    "params": {
     "name": "at",
     "expr": "time if iopc == max_iopc else 0 / 0"
    }
   },
   {
    "id": "w_io",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The year with most industrial output: the first moment",
    "inputs": {
     "data": "w_io_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "at",
       "name": "at"
      }
     ]
    }
   },
   {
    "id": "w_pop_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year with most people",
    "inputs": {
     "data": "w_c.data"
    },
    "params": {
     "name": "at",
     "expr": "time if pop_bn == max_pop_bn else 0 / 0"
    }
   },
   {
    "id": "w_pop",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The year with most people: the first moment",
    "inputs": {
     "data": "w_pop_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "at",
       "name": "at"
      }
     ]
    }
   },
   {
    "id": "variables",
    "title": "Variable names",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "world3_variables"
    }
   },
   {
    "id": "charts",
    "title": "Charts",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "world3.all",
     "labels": "variables.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "pop",
      "le",
      "cbr",
      "cdr",
      "iopc",
      "sopc",
      "fpc",
      "ppolx",
      "nrfr"
     ],
     "max_points": 401,
     "title": "World3 standard run"
    }
   }
  ]
 },
 "provenance": "Model structure: D. L. Meadows et al., Dynamics of Growth in a Finite World (Wright-Allen Press, 1974), World3 as published there. The equations were written for Quopt Studio from that structure (ADR-0020); no code of other implementations is used. Constants and lookup tables are data of the published model; the table points were taken from the data file of PyWorld3 1.1 (functions_table_world3.json), which Quopt Studio uses only as a test reference. The standard run equals the PyWorld3 1.1 standard run within 1e-12 (python/tests/test_world3_model.py).",
 "description": "World3, the computer model behind The Limits to Growth (1972): people, food, industry, pollution and raw materials from 1900 to 2100. This is the standard run, in which the world goes on as before. This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "resources",
    "label": "Raw materials, compared with the standard run",
    "cell": {
     "data": "choices",
     "row": {
      "name": "resources"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 5,
    "step": 0.1,
    "unit": "×",
    "note": "Start value 1."
   },
   {
    "id": "dirt",
    "label": "Pollution per product, compared with the standard run",
    "cell": {
     "data": "choices",
     "row": {
      "name": "dirt"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 2,
    "step": 0.1,
    "unit": "×",
    "note": "Start value 1."
   },
   {
    "id": "dcfsn",
    "label": "Children that people would like to have",
    "cell": {
     "data": "world3_constants",
     "row": {
      "name": "dcfsn"
     },
     "column": "value"
    },
    "min": 1.5,
    "max": 6,
    "step": 0.1,
    "unit": "",
    "note": "Start value 4."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Can growth go on for ever?\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn 1972 a small group of young researchers in Boston let a computer calculate the world up to the year 2100. If everything went on as before, growth would stop in this century, and then turn into decline. The book sold millions of copies and led to a fierce argument. This is that calculation, number for number.\n\n**What you learn here:** why something that grows within limits can shoot past them, and how to read a famous model without believing it blindly."
   },
   {
    "type": "chart",
    "step": "c_pop_bn"
   },
   {
    "type": "text",
    "text": "The number of people more than triples in the twentieth century. In this calculation the top is around {{w_pop.at | decimals 0}}, and then it goes down."
   },
   {
    "type": "chart",
    "step": "c_iopc"
   },
   {
    "type": "text",
    "text": "Industry comes first. Prosperity per person rises until about {{w_io.at | decimals 0}} and then falls steeply."
   },
   {
    "type": "chart",
    "step": "c_left"
   },
   {
    "type": "text",
    "text": "And this is why. Raw materials run out. The best mines go first, so more and more machines are needed to get the rest out of the ground."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nFive parts push and pull each other:\n\n1. **People** are born and die, depending on food, care and prosperity.\n2. **Industry** builds machines, which make more machines.\n3. **Farming** makes food, from land and machines.\n4. **Pollution** appears, and hurts health and land after about twenty years.\n5. **Raw materials** get used up and do not come back.\n\nThe first two are loops that strengthen themselves: more gives more. The other three are the brakes, but they work **late**. Whoever brakes too late shoots past the limit and then has to go back further than was needed. That is called *overshoot and collapse*. The model has about 150 equations and works in steps of half a year."
   },
   {
    "type": "text",
    "text": "## Another world\n\nPredict first, then move the sliders.\n\n1. Critics said: there are far more raw materials than you think. Set them to 2×. Does the decline go away? Look at the pollution.\n2. Now also make production five times as clean: 0.2×. What is the next limit that you hit?\n3. Let people wish for only 2 children, from 1900 on. Is that enough on its own?"
   },
   {
    "type": "sliders",
    "text": "**Most people:** {{w_max.max_pop_bn | decimals 1 | thousands}} billion, with your choices **{{w_max.max_pop_bn | choices | decimals 1 | thousands}} billion**\n\n**In the year:** {{w_pop.at | decimals 0}}, with your choices **{{w_pop.at | choices | decimals 0}}**\n\n**People in 2100:** {{w_end.pop_bn | decimals 1 | thousands}} billion, with your choices **{{w_end.pop_bn | choices | decimals 1 | thousands}} billion**\n\n**Industrial output per person is highest in:** {{w_io.at | decimals 0}}, with your choices **{{w_io.at | choices | decimals 0}}**"
   },
   {
    "type": "chart",
    "step": "c_pop_bn"
   },
   {
    "type": "chart",
    "step": "c_iopc"
   },
   {
    "type": "chart",
    "step": "c_fpc"
   },
   {
    "type": "chart",
    "step": "c_ppolx"
   },
   {
    "type": "chart",
    "step": "c_left"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith twice as many raw materials growth lasts longer, and then the pollution stops it. The peak is higher and the fall is deeper. If you take away one limit, you hit the next. In this model that is the message: technology buys time, but only when growth itself levels off does the world come to rest."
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
    "text": "## Work it out yourself\n\n1. **By hand:** something grows by 2% a year. How much larger is it after 35 years? *(About twice.)*\n2. **By hand:** there is enough for 100 years at today's use. But use doubles every 20 years. Will it last longer or shorter than 50 years? *(About 43 years.)*\n3. **Debate:** half of the class defends the model of 1972, the other half the critics. What evidence would convince you?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe whole world is one country: rich and poor are thrown together. There are no wars, no prices, no oil and no wind, only 'raw materials'. The makers said it themselves: it is about the **pattern** of rise and fall, not about the year in which something happens."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Meadows, D. H., Meadows, D. L., Randers, J., & Behrens, W. W. (1972). *The Limits to Growth*. Universe Books.\n- Meadows, D. L., et al. (1974). *Dynamics of Growth in a Finite World*. Wright-Allen Press. All equations, with the reasons.\n\n**The theory**\n\n- Club of Rome, [Data check on the world model that forecast global collapse](https://www.clubofrome.org/blog-post/herrington-world-model/). A short article to begin with.\n\n**Going further**\n\n- Herrington, G. (2021). [Update to limits to growth: comparing the World3 model with empirical data](https://dash.harvard.edu/handle/1/37364868). *Journal of Industrial Ecology*, 25(3), 614–626. How far reality has followed the model.\n- The next example, 'Steer the world from 1975': the same model with measures."
   }
  ],
  "questions": [
   {
    "question": "Did it come true?",
    "answer": "The model is no forecast. But in 2021 Gaya Herrington compared it with the real figures, and they still followed some of the runs fairly closely. The next twenty years will tell, because only then do the runs go different ways."
   },
   {
    "question": "What did the critics say?",
    "answer": "That prices are missing. If copper becomes scarce it gets expensive, and then people look for more, recycle it or use something else. The model has a little of that, but critics find it too little."
   },
   {
    "question": "Why is it still used in lessons?",
    "answer": "Because it was the first to show how everything hangs together. And because you can argue with it: anybody can change a number and see what follows."
   }
  ]
 }
}
