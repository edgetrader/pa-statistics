# PA Statistics

A local web page showing private assets data request statistics, driven by one Excel file.

## Open the dashboard

Works on Windows and Mac with nothing to install. Keep `dashboard.html` and the `data` folder together, and use an up-to-date Chrome or Edge if you can.

1. Double-click `dashboard.html`.
2. The first time on each computer, click **Connect Excel file** and select `data/pa_statistics.xlsx`. Browsers require this before a page may read a file.

After that, the page opens straight to the last figures it read.

**After changing the workbook,** save it, open the page and click **Update from Excel**. In Chrome and Edge, allow access if asked; the page then follows every save while it is open. Safari and Firefox ask you to select the file at each update.

The top left of the page says when the workbook on show was saved. The figures are remembered in that browser only; moving the folder or clearing browser data means connecting again.

If the page is opened from a web address, it reads the workbook directly and needs no connecting.

The page is one self-contained file. It works offline, and its security policy allows requests only to the site it was opened from, so it cannot send figures anywhere else.

`sample/sample_statistics.xlsx` has the same layout with invented names and figures. To try it or start a new file, copy it to `data/pa_statistics.xlsx`, keeping a backup of any file already there. Only that workbook is committed from `data/`, everything else there is ignored.

## Fit to screen

The report is a 16:9 page that scales to the window, so nothing scrolls. Click **Full screen** (or press F11 on Windows) to fill a 16:9 monitor and hide the buttons; press Esc (or F11 again) to return. Windows narrower than 900 pixels show a stacked, scrolling layout instead.

## Update the figures

The page reads a sheet named `Statistics`, laid out like the pivot tables in the source workbook. Use either method.

**A. Paste into the data file.** In the source workbook, choose Data > Refresh All, set the report date, select the whole `Statistics` sheet and copy it. In `data/pa_statistics.xlsx`, select cell A1 of `Statistics`, choose Paste Special > Values, and save.

**B. Use a copy of the source workbook.** Copy the `Settings` and `Notes` sheets into the source workbook once. After that, refresh the pivot tables, save, and put a copy in `data/` named `pa_statistics.xlsx`. A workbook encrypted by its sensitivity label cannot be read; use method A for that.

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
