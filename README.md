# PA Statistics

A local web page showing private assets data request statistics, driven by one Excel file.

## Open the dashboard

Double-click `dashboard.html` (Chrome or Edge recommended), then either:

- **Use default file** opens `data/pa_statistics.xlsx`. Browsers do not let a double-clicked page open a file by itself, so the first time you pick that file. After that the button opens it directly; allow access if the browser asks.
- **Choose another file** opens any other workbook. You can also drop a file on the page. The default stays remembered.

In Chrome and Edge the page follows the open file: save in Excel and the figures update within a few seconds. Safari and Firefox cannot remember a file, so pick it again each time and after each save.

If the page is opened from a web address instead, the default file opens automatically. Its path is `DEFAULT_DATA` in `dashboard.html`.

The page is one self-contained file. It works offline, and its security policy allows requests only to the site it was opened from, so it cannot send figures anywhere else.

To try the page without your own data, choose `sample/sample_statistics.xlsx`. Its names and figures are invented. To start your own file, copy it to `data/pa_statistics.xlsx`; only that workbook is committed from `data/`, everything else there is ignored.

## Fit to screen

The report is a 16:9 page that scales to the window, so nothing scrolls. Click **Full screen** (or press F11 on Windows) to fill a 16:9 monitor and hide the buttons; press Esc (or F11 again) to return. Windows narrower than 900 pixels show a stacked, scrolling layout instead.

## Update the figures

The page reads a sheet named `Statistics`, laid out like the pivot tables in the source workbook. Use either method.

**A. Paste into the data file.** In the source workbook, choose Data > Refresh All, set the report date, select the whole `Statistics` sheet and copy it. In `data/pa_statistics.xlsx`, select cell A1 of `Statistics`, choose Paste Special > Values, and save.

**B. Open the source workbook directly.** Copy the `Settings` and `Notes` sheets into it once, then choose that workbook on the page. After that, refresh the pivot tables and save. A workbook encrypted by its sensitivity label cannot be read; use method A for that.

| Block on `Statistics` | Used for |
|---|---|
| Report Date, Request discussed in HK | Date ribbon and headline |
| Unique Request Status | Request totals and status |
| Client Data Items | Identified and total data items |
| Identified ... with clarifications; ... without clarifications but from adhoc requests | Breakdown |
| Total In Scope Data Items | Data items in focus |
| By Data Source, By Purpose (or "Buy Purpose") | Charts |

Blocks are found by their headings, so they can move, but keep the heading text. Keep all By Purpose rows expanded.

`Settings` holds the organisation name, title, bar scale, darker bars and requestor order. `Notes` holds the text. Change these only when the wording or requestors change. Without a `Settings` sheet the page shows a placeholder organisation, "Example Asset Management". Keep real names in the workbook, not in `dashboard.html`.

**Checks.** Figures are never adjusted. If totals disagree, for example because one pivot table was not refreshed, a **figure check** button appears above the report (not in full screen or print). If a value is missing or invalid, the page names the cell and keeps the last valid figures.

## Logo and printing

Save the official logo as `logo.png` beside `dashboard.html` to replace the text wordmark. **Print / PDF** gives one A4 landscape page.
