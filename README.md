# Rush Hour on Two Wheels: How E-Bikes and Commuters Are Reshaping D.C. Bikeshare

**By Aimee Dastin**

Across the Washington, D.C. region, Capital Bikeshare has evolved from a weekend tourist amenity into a core piece of daily commuter infrastructure—and electric bikes are driving much of that shift.

To examine how riders across the DMV are using the system today, I analyzed **[TOTAL 2026 TRIPS]** official trip records from Capital Bikeshare’s public system data, comparing a full month of rides against the same period two years prior.

---

### The 8 AM and 5 PM Commute Spike

Hourly trip patterns show a sharp divide between weekday commuters and weekend riders. On weekdays, ridership surges in two distinct rush-hour peaks—at **8:00 AM** and **5:00 PM**—mirroring traditional Metro and office schedules. On weekends, trips build gradually through the late morning and peak in a broad afternoon plateau between **1:00 PM and 4:00 PM**.

![Weekday vs. Weekend Hourly Ridership](chart1_commute_peaks.png)

Annual members accounted for **[MEMBER %]%** of all trips in the latest month, underscoring how heavily the network relies on regular local commuters rather than one-time casual riders.

---

### E-Bikes Capture a Larger Share of Rides

Comparing trip records across the two-year window shows a clear shift in fleet preference: electric bikes grew from **[2024 E-BIKE %]%** of all trips in 2024 to **[2026 E-BIKE %]%** in 2026, while overall monthly ridership rose **[GROWTH %]%**.

![E-Bike Share Growth](chart2_ebike_share.png)  
**[Explore the interactive version of this chart on Datawrapper →](YOUR-DATAWRAPPER-LINK)**

---

### Busiest Hubs Across the District

Station-level demand remains heavily concentrated around major Metro transfer hubs, downtown employment corridors, and high-density residential neighborhoods. The five busiest starting stations in the latest month were:

1. **[Station 1]** ([Count] trips)
2. **[Station 2]** ([Count] trips)
3. **[Station 3]** ([Count] trips)
4. **[Station 4]** ([Count] trips)
5. **[Station 5]** ([Count] trips)

---

### Methodology & Limitations

* **Data Source:** Public Capital Bikeshare system trip data (`capitalbikeshare-tripdata`), comparing two matched monthly snapshots two years apart.
* **Data Cleaning:** Trips lasting under 1 minute (false starts/docking checks) or over 24 hours were excluded prior to analysis.
* **Limitations:** Trip records reflect dock-to-dock and GPS-tracked bikeshare rides across the regional network (D.C., Arlington, Alexandria, Montgomery, and Prince George's counties) and do not capture privately owned e-bikes or scooters. Furthermore, dockless e-bike parking outside physical stations can slightly undercount station-level start totals compared to classic docked bikes.
* **Source Code:** [View the full R script (`bikeshare_analysis.R`)](bikeshare_analysis.R)
