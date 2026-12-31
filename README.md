# PA Statistics

Two local web pages, each driven by its own Excel file:

| Page | Workbook | Shows |
|---|---|---|
| `dashboard.html` | `data/pa_statistics.xlsx` | Private assets data request statistics |
| `custom-re.html` | `data/custom_re.xlsx` | Custom RE template update: counts and data quality |

Both open, update and print the same way. The sections below describe `dashboard.html`; see [Custom RE page](#custom-re-page) for the other workbook.

## Open the dashboard

Works on Windows and Mac with nothing to install. Keep `dashboard.html` and the `data` folder together, and use an up-to-date Chrome or Edge if you can.

Double-click `dashboard.html`. It opens directly with your figures.

Browsers do not let a page opened from a folder read an Excel file by itself, so the page starts from `data/pa_statistics.js`, a copy of the workbook's contents. That copy is rebuilt when the project is published, not when you save in Excel.

**After changing the workbook,** save it, open the page and click **Update from Excel**. The first time on each computer, select `data/pa_statistics.xlsx`; after that Chrome and Edge only ask you to allow access. The page then follows every save while it is open. Safari and Firefox ask you to select the file at each update.

The top left of the page says when the workbook on show was saved. Updated figures are remembered in that browser only; on other computers, or after moving the folder, click **Update from Excel** again.

If the page is opened from a web address, it reads the workbook directly on every load.

The page is one self-contained file. It works offline, and its security policy allows requests only to the site it was opened from, so it cannot send figures anywhere else.

`sample/sample_statistics.xlsx` has the same layout with invented names and figures. To try it or start a new file, copy it to `data/pa_statistics.xlsx`, keeping a backup of any file already there. Only the two workbooks and their copies are committed from `data/`, everything else there is ignored.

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

## Custom RE page

Open `custom-re.html`. It reads the sheet named `custom re`, laid out like the source workbook, so you can paste that sheet's values at cell A1 (Paste Special > Values). For a new quarter, change the period names in the column headings and rows; the title and comparison follow. The page compares the last two period columns.

| Block on `custom re` | Used for |
|---|---|
| Data Files | Overview, with the change between the two periods |
| Data Items | Data items in templates and used by clients |
| Data Quality | Completeness, accuracy and timeliness of the files |
| Data Items used by Clients | The same for each data item |

**Colours** follow the limits and wording on the `Settings` sheet: percentages by their "good from" and "average from" limits, text by the words it starts with. Text that matches neither list is yellow. "As good as the time file is received" takes the timeliness of that period's file.

**Checks** report, for example, when GP funds less missing or invalid templates does not equal templates received.
