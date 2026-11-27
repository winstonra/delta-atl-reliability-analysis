# Delta ATL Route Reliability Analysis

Which Delta routes out of Hartsfield-Jackson Atlanta International Airport (ATL) underperform the ATL network average in operational reliability? What contributes to that underperformance, and what actions could improve it?

---

## Scope

- **Flights:** Delta-operated domestic flights departing ATL
- **Time period:** Most recent 12 complete months, analyzed by quarter
- **Data:** [BTS On-Time Performance](https://www.transtats.bts.gov/) (every US domestic flight, with delays, cancellations, and delay causes)
- **Minimum volume:** At least 100 scheduled flights per route per quarter

---

## 1. Defining Reliability

**On-time arrival rate (A15):** share of completed flights arriving less than 15 minutes late

$$\text{OTP}_{15} = \frac{\text{completed flights arriving} < 15 \text{ min late}}{\text{completed flights}}$$

### What counts as an underperforming route

A route is flagged if it meets **all** of the following:

- At least 100 scheduled flights in the quarter
- On-time arrival rate at least **5 percentage points below** the ATL network average (network average weighted by flights, not by route)
- This happens in **at least 2 of the 4 quarters**

For every flagged route, I also compare it against ATL flights in the **same departure-time window** to check whether the gap persists after accounting for time of day.

---

## 2. Identifying Causes

For each flagged route, delay minutes are broken down by cause:

$$\text{Share}_c = \frac{\text{delay minutes from cause } c}{\text{total delay minutes}} \times 100$$

**Causes (from BTS):**
- Carrier
- Weather
- National Aviation System (NAS)
- Security
- Late-arriving aircraft

For each route, the dominant cause (largest share above the ATL hub) is combined with its quarterly and time-of-day gaps to form a hypothesis about what drives the gap.

---

## 3. Findings & Recommendations

### Where is the problem?

![Reliability gaps](images/gap_chart.png)

10 routes were flagged. The largest gaps are **DCA (−12.7 pts)**, **ORD (−11.3)**, **MIA (−9.9)**, **MCO (−9.5)**, **SFO (−9.5)**, and **EWR (−8.5)** below the ATL hub on-time rate.

Adjusting for departure time barely changes these gaps (e.g. ORD −11.3 → −11.1), so the underperformance is **not** explained by flying late in the day.

### What explains it?

![Delay causes](images/cause_chart.png)

At the ATL hub, delay minutes are 48% carrier, 23% NAS, and 22% late aircraft.

- **NAS delay is the dominant excess cause for 9 of 10 routes.** It is highest at ORD (+25 pts vs hub), EWR (+24), DCA (+22), and SFO (+18), all congested or slot-constrained airports. The problem is mostly at the **destination**, not at ATL.
- **SNA is the exception:** carrier delay is +10 pts above the hub, pointing to Delta's own operation on that route (crew, aircraft, or turnaround).
- **Late-aircraft delay is below the hub on every flagged route**, so knock-on delays from earlier flights are not driving these gaps.

### What would I recommend?

1. **Congested destinations (ORD, EWR, DCA, SFO):** Delta cannot control air traffic control, but it can add schedule buffer on these routes and avoid departures that arrive during the destination's peak hours. Closing even half of the gap would bring these routes within about 4–6 pts of the hub.
2. **SNA:** Since its gap is carrier-driven, it is within Delta's control. Review turnaround times, crew scheduling, and aircraft assignment on this route.
3. **Florida routes (MIA, MCO, FLL):** NAS is elevated but no single cause dominates. Further analysis by season is needed before recommending changes.

**Limitations:** BTS delay causes are self-reported by airlines, the analysis covers one year, and these hypotheses are not causally tested.

---

## Tools & Workflow

**SQL**
- Filter and clean the flight records
- Aggregate by route, quarter, and departure-time window
- Calculate reliability metrics and baseline gaps
- Rank routes and compare delay causes

**Excel**
- Bar chart of the largest reliability gaps
- Stacked bars of delay-cause composition
