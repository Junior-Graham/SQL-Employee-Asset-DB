# Were new hires ready on day one?

**Junior Graham · People analytics portfolio · Power BI, Power Query, DAX and SQL**

![Readiness by advance notice](overview.svg)

A new employee can have a laptop and still lose their first morning waiting for access. This case study gives HR and IT a shared definition of readiness. The account, device and role permissions must all be available by the start of the first shift.

## What I would investigate

Across 720 simulated starts, 518 were ready and 202 had at least one delay. With fewer than five calendar days of notice, 96 of 216 were ready (44.4%). With at least five days, 422 of 504 were ready (83.7%).

I would pilot an earlier HR notification in one department. Track readiness and the number of late requests for four weeks, compare similar roles and work arrangements, and check whether urgent hires were overrepresented. The 39.3-point gap is descriptive. The simulation deliberately makes short-notice delays more likely. It cannot establish a real employer outcome or an optimal cutoff.

## Explore the report

1. Download and extract the repository ZIP. Keep both Start folders beside **Start.pbip**. Open that file in a recent Power BI Desktop with project and enhanced report format support. Select **Refresh**. The sample CSV is embedded in Power Query, so no credentials or path changes are needed.
2. On **Day-one readiness**, select a department and compare notice groups. Clear the slicers to recover the totals above.
3. On **Where starts break down**, compare the three task counts. Slicers apply separately on each page. A hire missing both a device and permissions contributes two late tasks and one delayed start.
4. To share a single Desktop file, use Save As and choose PBIX after checking the totals.

The graphic above is a calculated summary. Desktop rendering and refresh still need verification.

## How the numbers work

[Sample records](hires.csv) contain one row per fictional hire, a unique ID, start month, department, work arrangement, calendar days of notice and three binary late flags. No employee or employer records were used. This standalone scenario complements the parent SQL project.

[Power Query and eight DAX measures](Start.SemanticModel/model.bim) type the fields, group notice periods and calculate readiness. DIVIDE recomputes the rate from counts under each filter. Averaging departmental percentages would give small departments too much weight. Missing task statuses would need a separate unknown category in a production feed.

Import the CSV as hires in SQLite and run [check.sql](check.sql) to reconcile both cohorts. Editing the external CSV alone will not change the embedded snapshot. To use another approved extract, replace the Raw step with a CSV source using the same columns.

Built with AI assistance. The findings describe a simulated process.
