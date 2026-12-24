---
name: pm-skills
license: MIT
description: >
  Router to 69 product management skills and 37 workflows. Use for PRDs, user
  stories, job stories, OKRs, roadmaps, sprint planning, retros, pre-mortems,
  prioritization, product discovery, customer interviews, assumption testing,
  personas, market sizing, competitor analysis, product strategy, lean canvas,
  SWOT, north star metrics, cohort analysis, go-to-market plans or battlecards.
---

# PM Skills

69 skills and 37 workflows vendored from
[phuryn/pm-skills](https://github.com/phuryn/pm-skills) (commit `9af7bfd`) by
Pawel Huryn. They live in `~/.config/opencode/vendor/pm-skills/`; this file only routes.

## How to use

1. Match the task to an entry below. Use a workflow for an end-to-end job and a
   skill for a single framework or document.
2. Read the file before producing output. `<plugin>` is the `###` heading above the entry:
   - Skill: `~/.config/opencode/vendor/pm-skills/<plugin>/skills/<name>/SKILL.md`
   - Workflow: `~/.config/opencode/vendor/pm-skills/<plugin>/commands/<name>.md`
3. Workflows are not registered slash commands here. Follow the file's steps, and
   treat `$ARGUMENTS` as the user's request.
4. When a file names another skill or `/command`, find it in this index and read it the same way.

Not vendored: `pm-ai-shipping`, which moved to
[phuryn/product-engineering](https://github.com/phuryn/product-engineering).

## Index

### pm-data-analytics

- **`ab-test-analysis`**: Analyze A/B test results with statistical significance, sample size validation, confidence intervals, and ship/extend/stop recommendations
- **`cohort-analysis`**: Perform cohort analysis on user engagement data — retention curves, feature adoption trends, and segment-level insights
- **`sql-queries`**: Generate SQL queries from natural language descriptions

Workflows:

- **`/analyze-cohorts`**: Perform cohort analysis on user data — retention curves, feature adoption, and engagement trends
- **`/analyze-test`**: Analyze A/B test results — statistical significance, sample size validation, and ship/extend/stop recommendations
- **`/write-query`**: Generate SQL queries from natural language — supports BigQuery, PostgreSQL, MySQL, and more

### pm-execution

- **`brainstorm-okrs`**: Brainstorm team-level OKRs aligned with company objectives — qualitative objectives with measurable key results
- **`create-prd`**: Create a lean, decision-ready Product Requirements Document with an 8-section template: summary, contacts, background, objective, market segments, value propositions…
- **`dummy-dataset`**: Generate realistic dummy datasets for testing with customizable columns, constraints, and output formats (CSV, JSON, SQL, Python script)
- **`job-stories`**: Create job stories using the 'When [situation], I want to [motivation], so I can [outcome]' format with detailed acceptance criteria
- **`live-polls`**: A poll or vote in a meeting, workshop or training: 'run a quick poll', dot-voting, a confidence vote, a word cloud, a quiz
- **`live-qa`**: Running audience Q&A at an all-hands, AMA, webinar, launch, sprint review or talk, or turning a session's questions into a FAQ: collect, moderate, answer and follow up…
- **`outcome-roadmap`**: Transform an output-focused roadmap into an outcome-focused one that communicates strategic intent
- **`pre-mortem`**: Run a pre-mortem risk analysis on a PRD or launch plan
- **`prioritization-frameworks`**: Reference guide to 9 prioritization frameworks with formulas, when-to-use guidance, and templates — RICE, ICE, Kano, MoSCoW, Opportunity Score, and more
- **`release-notes`**: Generate user-facing release notes from tickets, PRDs, or changelogs
- **`retro`**: Facilitate a structured sprint retrospective — what went well, what didn't, and prioritized action items with owners and deadlines
- **`sprint-plan`**: Plan a sprint with capacity estimation, story selection, dependency mapping, and risk identification
- **`stakeholder-map`**: Build a stakeholder map using a power/interest grid, identify communication strategies per quadrant, and generate a communication plan
- **`strategy-red-team`**: Red-team a PRD, roadmap, or strategy by attacking its load-bearing assumptions before reality does
- **`summarize-meeting`**: Summarize a meeting transcript into structured notes with date, participants, topic, key decisions, summary points, and action items
- **`test-scenarios`**: Create comprehensive test scenarios from user stories with test objectives, starting conditions, user roles, step-by-step actions, and expected outcomes
- **`user-stories`**: Create user stories following the 3 C's (Card, Conversation, Confirmation) and INVEST criteria with descriptions, design links, and acceptance criteria
- **`wwas`**: Create product backlog items in Why-What-Acceptance format — independent, valuable, testable items with strategic context

Workflows:

- **`/generate-data`**: Generate realistic dummy datasets for testing — CSV, JSON, SQL inserts, or Python scripts
- **`/meeting-notes`**: Summarize a meeting transcript into structured notes with decisions, action items, and follow-ups
- **`/plan-okrs`**: Brainstorm team-level OKRs aligned with company objectives — qualitative objectives with measurable key results
- **`/pre-mortem`**: Run a pre-mortem risk analysis on a PRD, launch plan, or feature — identify what could go wrong before it does
- **`/red-team-prd`**: Red-team a PRD, roadmap, or strategy — attack its load-bearing assumptions and return the cheapest test for each before you commit
- **`/sprint`**: Sprint lifecycle — plan a sprint, run a retrospective, or generate release notes
- **`/stakeholder-map`**: Map stakeholders on a Power × Interest grid and create a tailored communication plan
- **`/test-scenarios`**: Generate comprehensive test scenarios from user stories or feature specs — happy paths, edge cases, and error handling
- **`/transform-roadmap`**: Convert a feature-based roadmap into an outcome-focused roadmap that communicates strategic intent
- **`/write-prd`**: Create a lean Product Requirements Document from a feature idea or problem statement, with a fuller spec on request
- **`/write-stories`**: Break a feature into backlog items — user stories, job stories, or WWA format with acceptance criteria

### pm-go-to-market

- **`beachhead-segment`**: Identify the first beachhead market segment for a product launch
- **`competitive-battlecard`**: Create sales-ready competitive battlecards comparing your product against a specific competitor — positioning, feature comparison, objection handling, and win/loss…
- **`growth-loops`**: Identify growth loops (flywheels) for sustainable traction
- **`gtm-motions`**: Identify the best GTM motions and tools across 7 motion types: Inbound, Outbound, Paid Digital, Community, Partners, ABM, and PLG. Use when selecting marketing channels,…
- **`gtm-strategy`**: Create a go-to-market strategy covering marketing channels, messaging, success metrics, and launch timeline
- **`ideal-customer-profile`**: Identify the Ideal Customer Profile (ICP) from research data with demographics, behaviors, JTBD, and needs

Workflows:

- **`/battlecard`**: Create a sales-ready competitive battlecard — positioning, feature comparison, objection handling, and win strategies
- **`/growth-strategy`**: Design sustainable growth mechanisms — growth loops and GTM motions for product-led and sales-led strategies
- **`/plan-launch`**: Create a full go-to-market strategy — beachhead segment, ICP, messaging, channels, and launch plan

### pm-market-research

- **`competitor-analysis`**: Analyze competitors with strengths, weaknesses, and differentiation opportunities
- **`customer-journey-map`**: Create an end-to-end customer journey map with stages, touchpoints, emotions, pain points, and opportunities
- **`market-segments`**: Identify 3-5 potential customer segments with demographics, JTBD, and product fit analysis
- **`market-sizing`**: Estimate market size using TAM, SAM, and SOM with top-down and bottom-up approaches
- **`sentiment-analysis`**: Analyze user feedback data to identify segments with sentiment scores, JTBD, and product satisfaction insights
- **`survey-design`**: Writing or reviewing a survey or questionnaire: customer feedback, NPS, CSAT, CES, pricing, market research, an in-app survey
- **`user-personas`**: Create refined user personas from research data — 3 personas with JTBD, pains, gains, and unexpected insights
- **`user-segmentation`**: Segment users from feedback data based on behavior, JTBD, and needs

Workflows:

- **`/analyze-feedback`**: Analyze user feedback at scale — sentiment analysis, theme extraction, and segment-level insights
- **`/competitive-analysis`**: Analyze the competitive landscape — identify competitors, compare strengths and weaknesses, find differentiation opportunities
- **`/research-users`**: Comprehensive user research — build personas, segment users, and map the customer journey from research data

### pm-marketing-growth

- **`marketing-ideas`**: Generate 5 creative, cost-effective marketing ideas with channels, messaging, and engagement rationale
- **`north-star-metric`**: Define a North Star Metric and 3-5 supporting input metrics that form a metrics constellation
- **`positioning-ideas`**: Brainstorm product positioning ideas differentiated from competitors
- **`product-name`**: Brainstorm 5 unique, memorable product names with rationale aligned to brand values and target audience
- **`value-prop-statements`**: Generate value proposition statements for marketing, sales, and onboarding from existing value propositions

Workflows:

- **`/market-product`**: Brainstorm marketing ideas, positioning, value prop statements, and product names — creative marketing toolkit
- **`/north-star`**: Define your North Star Metric and supporting input metrics — classify the business game and validate against best practices

### pm-product-discovery

- **`analyze-feature-requests`**: Analyze and prioritize a list of feature requests by theme, strategic alignment, impact, effort, and risk
- **`brainstorm-experiments-existing`**: Design experiments to test assumptions for an existing product — prototypes, A/B tests, spikes, and other low-effort validation methods
- **`brainstorm-experiments-new`**: Design lean startup experiments (pretotypes) for a new product
- **`brainstorm-ideas-existing`**: Brainstorm product ideas for an existing product using multi-perspective ideation from PM, Designer, and Engineer viewpoints
- **`brainstorm-ideas-new`**: Brainstorm feature ideas for a new product in initial discovery from PM, Designer, and Engineer perspectives
- **`identify-assumptions-existing`**: Identify risky assumptions for a feature idea in an existing product across Value, Usability, Viability, and Feasibility
- **`identify-assumptions-new`**: Identify risky assumptions for a new product idea across 8 risk categories including Go-to-Market, Strategy, and Team
- **`interview-script`**: Create a structured customer interview script with JTBD probing questions, warm-up, core exploration, and wrap-up sections
- **`metrics-dashboard`**: Define and design a product metrics dashboard with key metrics, data sources, visualization types, and alert thresholds
- **`opportunity-solution-tree`**: Build an Opportunity Solution Tree (OST) to structure product discovery — map a desired outcome to opportunities, solutions, and experiments
- **`prioritize-assumptions`**: Prioritize assumptions using an Impact × Risk matrix and suggest experiments for each
- **`prioritize-features`**: Prioritize a backlog of feature ideas based on impact, effort, risk, and strategic alignment with top 5 recommendations
- **`summarize-interview`**: Summarize a customer interview transcript into a structured template with JTBD, satisfaction signals, and action items

Workflows:

- **`/brainstorm`**: Brainstorm product ideas or experiments from PM, Designer, and Engineer perspectives — for existing or new products
- **`/discover`**: Run a full product discovery cycle — from ideation through assumption mapping to experiment design
- **`/interview`**: Prepare a customer interview script or summarize an interview transcript into structured insights
- **`/setup-metrics`**: Design a product metrics dashboard with North Star metric, input metrics, health metrics, and alert thresholds
- **`/triage-requests`**: Analyze, categorize, and prioritize a batch of feature requests from customers or stakeholders

### pm-product-strategy

- **`ansoff-matrix`**: Generate an Ansoff Matrix analysis mapping growth strategies across market penetration, market development, product development, and diversification
- **`business-model`**: Generate a Business Model Canvas with all 9 building blocks
- **`lean-canvas`**: Generate a Lean Canvas with problem, solution, metrics, cost structure, UVP, unfair advantage, channels, segments, and revenue
- **`monetization-strategy`**: Brainstorm 3-5 monetization strategies with audience fit, risks, and validation experiments
- **`pestle-analysis`**: Perform a PESTLE analysis covering Political, Economic, Social, Technological, Legal, and Environmental factors
- **`porters-five-forces`**: Perform Porter's Five Forces analysis — competitive rivalry, supplier power, buyer power, threat of substitutes, and threat of new entrants
- **`pricing-strategy`**: Analyze and design pricing strategies including pricing models, competitive pricing analysis, willingness-to-pay estimation, and price elasticity
- **`product-strategy`**: Create a comprehensive product strategy using the 9-section Product Strategy Canvas — vision, segments, costs, value propositions, trade-offs, metrics, growth,…
- **`product-vision`**: Brainstorm an inspiring, achievable, and emotional product vision that motivates teams and aligns stakeholders
- **`startup-canvas`**: Generate a Startup Canvas combining Product Strategy (9 sections) and Business Model (costs + revenue) for a new product
- **`swot-analysis`**: Perform a detailed SWOT analysis — strengths, weaknesses, opportunities, and threats with actionable recommendations
- **`value-proposition`**: Design a detailed value proposition using a 6-part JTBD template — Who, Why, What before, How, What after, Alternatives

Workflows:

- **`/business-model`**: Explore business models using Lean Canvas, Business Model Canvas, Startup Canvas, or Value Proposition frameworks
- **`/market-scan`**: Comprehensive macro environment analysis — SWOT, PESTLE, Porter's Five Forces, and Ansoff Matrix in one scan
- **`/pricing`**: Design a pricing strategy — models, competitive analysis, willingness-to-pay estimation, and pricing experiments
- **`/strategy`**: Create a comprehensive product strategy using the 9-section Strategy Canvas — from vision to defensibility
- **`/value-proposition`**: Design a value proposition using the 6-part JTBD template — Who, Why, What before, How, What after, Alternatives

### pm-toolkit

- **`draft-nda`**: Draft a detailed Non-Disclosure Agreement between two parties covering information types, jurisdiction, and clauses needing legal review
- **`grammar-check`**: Identify grammar, logical, and flow errors in text and suggest targeted fixes without rewriting the entire text
- **`privacy-policy`**: Draft a detailed privacy policy covering data types, jurisdiction, GDPR and compliance considerations, and clauses needing legal review
- **`review-resume`**: Comprehensive PM resume review and tailoring against 10 best practices including XYZ+S formula, keyword optimization, job-specific tailoring, and structure

Workflows:

- **`/draft-nda`**: Draft a Non-Disclosure Agreement between two parties with jurisdiction-appropriate clauses
- **`/privacy-policy`**: Draft a privacy policy covering data collection, usage, storage, and compliance requirements
- **`/proofread`**: Check grammar, logic, and flow in any text — targeted fixes without rewriting
- **`/review-resume`**: Comprehensive PM resume review against 10 best practices — structure, impact metrics, keywords, and actionable feedback
- **`/tailor-resume`**: Tailor a PM resume to a specific job description — keyword alignment, experience reframing, and strategic optimization
