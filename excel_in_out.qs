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
  }
}
