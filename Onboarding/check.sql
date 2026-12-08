-- Load hires.csv as hires. Each row represents one start.
SELECT CASE WHEN CAST(Notice AS INTEGER) < 5 THEN '1-4 days' ELSE '5+ days' END AS notice_group,
 COUNT(*) AS hires, SUM(CASE WHEN AccountLate+DeviceLate+AccessLate=0 THEN 1 ELSE 0 END) AS ready,
 ROUND(100.0*AVG(CASE WHEN AccountLate+DeviceLate+AccessLate=0 THEN 1 ELSE 0 END),1) AS ready_pct,
 SUM(AccountLate) AS account_late, SUM(DeviceLate) AS device_late, SUM(AccessLate) AS access_late
FROM hires GROUP BY 1 ORDER BY 1;