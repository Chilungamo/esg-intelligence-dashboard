# ESG Intelligence Dashboard

> An interactive visualization tool for ESG reporting standards, rating agency methodologies, and sustainability data across global industries.

![License](https://img.shields.io/badge/license-MIT-green) ![Version](https://img.shields.io/badge/version-0.1.0-blue) ![Status](https://img.shields.io/badge/status-active-brightgreen)

---

## 🎯 What This Is

ESG scores are not comparable across providers. The correlation between major ESG raters averages **0.54** — vs. 0.92 for credit ratings (MIT Sloan / OECD 2025). A company rated AAA by MSCI can simultaneously carry a "High Risk" flag from Sustainalytics.

This tool makes that divergence visible, interactive, and explainable.

**Covers:**
- 5 major rating agencies: MSCI, Sustainalytics, LSEG, S&P Global, CDP
- 7 reporting frameworks: GRI, SASB, TCFD, ISSB, CSRD/ESRS, SEC, CDP
- 12 global companies across 9 industries (US + multinational)
- Pillar-level (E / S / G) breakdown per rater

---

## 📊 Features

| Feature | Description |
|---|---|
| **Overview Dashboard** | KPIs, industry benchmarks, company snapshot table |
| **Rater Divergence Explorer** | Select any company — see score spread across all 5 raters with radar chart |
| **Rater Methodology Cards** | What each agency measures, how, and from what sources |
| **Heatmap Table** | Color-coded scores for all companies × all raters |
| **Framework Matrix** | Mandatory vs voluntary, jurisdiction, materiality focus |
| **Adoption Tracker** | Which frameworks each company has adopted |

---

## 🛠️ Tech Stack

```
frontend/
  index.html        ← Single-file React app (no build step required)

data/
  esg_seed_data.json  ← Curated, normalized ESG dataset

notebooks/
  01_data_normalization.ipynb   ← Score normalization pipeline
  02_divergence_analysis.ipynb  ← Statistical divergence analysis
  03_industry_benchmarks.ipynb  ← Sector-level aggregations
```

**Libraries:** React 18 · Recharts (radar, bar, scatter) · IBM Plex fonts

---

## 🚀 Quick Start

```bash
# Clone
git clone https://github.com/YOUR_USERNAME/esg-intelligence-dashboard.git
cd esg-intelligence-dashboard

# Run (no build step needed)
open index.html
# or
python3 -m http.server 3000
# → visit http://localhost:3000
```

---

## 📐 Data Methodology

### Score Normalization
All ratings converted to 0–100 scale for visual comparability:

| Provider | Original Scale | Notes |
|---|---|---|
| MSCI | AAA→CCC (7 tiers) | AAA=91-100, CCC=0-20 |
| Sustainalytics | 0–100 risk score | **Inverted** — lower risk = higher score here |
| LSEG | 0–100 | Direct mapping |
| S&P Global | 0–100 percentile | Industry-relative |
| CDP | A→D- (8 tiers) | A=90-100, D-=0-10 |

⚠️ **Normalization does not make scores equivalent.** It makes them visually comparable. The divergence is real and methodological, not a conversion artifact.

### Data Sources
- **MSCI**: Public ESG Search Tool (msci.com/esg-ratings)
- **Sustainalytics**: Morningstar public ratings (sustainalytics.com)
- **LSEG**: Public ESG scores (lseg.com)
- **S&P Global**: Public ESG Scores (spglobal.com)
- **CDP**: Public disclosure grades (cdp.net)
- **Frameworks**: GRI, SASB, TCFD, ISSB, CSRD official documentation

---

## 🔑 Key Concepts

### Rating Divergence
Three root causes (Berg, Kölbel & Rigobon 2022 / MIT Sloan):
1. **Scope** — Providers disagree on which ESG issues are material for a given industry
2. **Measurement** — Same category, different metrics (e.g., water: intensity vs. absolute)
3. **Weight** — Same data, different aggregation formulas

### Active vs. Passive Raters
- **Active** (MSCI, Sustainalytics, CDP, S&P): Engage companies, send questionnaires
- **Passive** (LSEG): Public disclosures only — penalizes under-reporting, not poor performance

### Double Materiality (EU CSRD)
Unique to the EU framework: companies must disclose both:
- How sustainability risks **affect the company** (financial materiality)
- How the company **affects society and the environment** (impact materiality)

This is broader than the US SEC's purely investor-focused approach.

---

## 🗺️ Roadmap

- [ ] Live data integration via SEC EDGAR API
- [ ] CDP public dataset import pipeline
- [ ] Scope 1/2/3 emissions tracker with intensity benchmarks
- [ ] Regulatory deadline calendar (CSRD, ISSB, SEC timelines)
- [ ] Portfolio-level ESG aggregation
- [ ] Python data pipeline notebooks
- [ ] GitHub Actions → GitHub Pages deploy

---

## 📚 References

- Berg, F., Kölbel, J., Rigobon, R. (2022). *Aggregate Confusion: The Divergence of ESG Ratings.* Review of Finance. MIT Sloan.
- OECD (2025). *Behind ESG Ratings: Unpacking Sustainability Metrics.*
- ERM Group (2025). *Rate the Raters 2025: ESG Ratings in Evolution.*
- EU Regulation 2024/3005 on ESG Rating Activities (in force 2 July 2026)
- IFRS (2023). ISSB Standards S1 and S2.
- SEC (2024). Climate-Related Disclosures for Investors.

---

## 📄 License

MIT — free to use, adapt, and build on. Attribution appreciated.

---

*Built to demonstrate ESG domain knowledge + data visualization skills. Data curated from public sources — not investment advice.*
