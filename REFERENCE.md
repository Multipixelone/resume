# Resume Reference

Master reference of jobs, skills, training, certifications, and credits for use when tailoring new resume variants. This is the single place to look when writing a new variant: it pulls together every concrete detail across the existing TOML data, plus things that aren't yet captured anywhere (certifications, additional context, equipment, etc.).

When writing a new variant, lift facts from this file rather than re-deriving them. Existing summary phrasings are included so you can see how the same job has been pitched to different audiences.

---

## Personal

- **Name:** Finn Rutis
- **Pronouns:** they / them
- **Phone:** 503-267-5052
- **Email (primary / acting):** me@finnrut.is
- **Email (work / hospitality / childcare):** work@finnrut.is
- **Email (tech):** tech@finnrut.is
- **Website:** www.finnrut.is
- **Instagram:** @finnrutis
- **GitHub:** Multipixelone
- **Current location:** Brooklyn, NY (also referenced as NYC)
- **Hometown / prior location:** Portland, OR
- **Vocal part:** Tenor (G2-G4 chest, falsetto to C5)
- **Height:** 6'

---

## Education

### Bachelor of Fine Arts in Musical Theatre

- **Institution:** CAP21 / Molloy University
- **Location:** NYC
- **Dates:** 2022 - 2026
- **Status:** Completed in 2026; confirmed by Finn on 2026-09-06. Exact conferral date is not recorded here.

---

## Certifications & Licenses

- **NYC Food Protection Certificate** (Department of Health & Mental Hygiene)
- **American Red Cross First Aid / CPR** (2022)
- **U.S. Driver's License** (manual transmission capable)
- **Valid U.S. Passport**

**Astor Place Theatre application (confirmed 2026-09-29):** Willing to obtain FDNY F-03, F-07, and S-95 certificates as a condition of employment. This records willingness, not certificates currently held.

---

## Jobs (Reverse Chronological)

Each entry includes the canonical facts, every summary variant that's been written, and a bulleted list of concrete things actually done in the role. When tailoring a new variant, pull from the concrete bullets rather than rephrasing the summaries.

### Developer Relations Manager (Contract) - Prem AI

- **Dates:** June 2026 - September 2026
- **Display as:** "June 2026 - Present" until 2026-09-29, then switch to "June 2026 - September 2026". Independent contractor engagement, not salaried.
- **Location:** New York, NY (remote; company HQ Lugano, Switzerland)
- **Product:** Fluso, Prem's private AI workspace. Runs on open-weight models, keeps data inside the customer's boundary. Safe public framings only: "open-weight" (never "open source"), "50+ connectors" (never a larger number), "Swiss-hosted" (never "EU-based").
- **Repos:** prem-research/fluso-skills is PUBLIC and linkable. The brand-kit and tweet-engine repos are private; describe the work, never link or name a URL.

**Existing summary variants:**

- *Novig:* service specifications and operation, review of agent-written implementation, audit triage and CI checks, public skills contributions, and cross-team release coordination. See `metadata/novig-experience.toml`; the 2026-09-09 corrections below govern its scope.

**Concrete tasks performed:**

- Ran a claims check on Fluso's messaging against Prem's own public sources and killed a false "EU-based servers" line sitting in the executive tier. Prem's public posture is Swiss, and Switzerland is not in the EU. The fix landed in the fact sheet and the messaging ladder before either went team-facing.
- Corrected a connector count from "115+" to the verified "50+" and "open-source" to "open-weight", then wrote those exact framings into a fact sheet that every script and post had to clear before it shipped.
- Pulled live product docs before building a demo and found the ticket's premise was wrong: the integration was already a managed app, so the custom-server story did not hold. Three of five gates died on a two-minute docs check. The false framing never made it to camera and a verified story shipped that night instead.
- Earlier materials recorded a custom MCP connector demo based on validation of five public endpoints, with publication unconfirmed. The 2026-09-09 follow-up characterizes the troubleshooting work as thin and withdraws that application framing. Do not promote demo validation into API issue reproduction or developer support.
- Specified, reviewed and operated a Python publishing service with SQLite state, Telegram approvals, Claude Agent SDK drafting, and a direct X API v2 client with OAuth2 user-context authentication. Coding agents wrote the implementation under Finn's specifications and review. Two account identities were supported, but only the personal account had a working API posting grant; brand posts used a manual copy-paste path. Active publishing was July-August 2026; the service remained running but was not actively posting at the September 9 audit.
- Specified and reviewed the human-approval gate: an explicit Telegram tap froze the approved text for either publishing path. Earlier records describe 307 reviewed drafts, 115 approvals, 188 rejections and 101 edit diffs; these are review-workflow counts, not API publishing counts or engagement results.
- Ran an agent-driven audit with 33 findings, prioritized approval and duplicate-post risks, dispatched fixes to coding agents, and reviewed and shipped fixes through lint, type-check and test gates in CI. Implemented mechanisms included compare-and-swap state transitions, crash reconciliation, and serialized OAuth2 refresh with atomic owner-only token persistence. Do not equate 33 findings with 33 completed fixes or complete elimination of risks.
- Specified and reviewed an agent-built engagement-graph crawler on X recent-search that ranked accounts by PageRank personalised on an approved seed list, then exported ranked outreach briefs. Earlier records count 4,914 nodes, 16,960 edges and 7,021 crawled posts; these are dataset counts, not outreach results.
- Specified and reviewed an agent-built reply desk that swept five topical lanes, filtered candidates, drafted reply cards, and rendered a self-contained HTML page with a ledger of rejections.
- Built the static-graphics half of the brand kit: 25 HTML layout archetypes, a headless-Chrome renderer, and an 815-line auditor that checks about 30 brand rules against both the DOM and the rendered pixels and fails the build on a violation. Nine investor and social graphics shipped through it, each with a manifest recording what was checked. The copy linter runs as a required CI job.
- Built the motion system as code: a Remotion renderer in React and TypeScript that takes a beats.json definition and emits an on-brand MP4. Fifteen film and template definitions, a JSON schema with a validator, and a token generator driven off a single brand canon file.
- Sole author of Prem's internal brand-kit repo. Split the verbal canon (voice, register, banned language) from the machine-readable design canon and the generated assets, and shipped it back into the org repo through reviewed pull requests. Automated releases off commit history, replacing hand-bumped versions.
- Shipped two skills to Prem's public skills repo at github.com/prem-research/fluso-skills: a security-questionnaire skill and an ai-mark-scrubber skill, both merged. Also added that repo's quality infrastructure: a GitHub Actions workflow, a pre-commit suite (JSON/YAML/TOML checks, typos, gitleaks, markdownlint), a JSON schema for the marketplace file, and a 179-line validator that checks marketplace, directory and frontmatter consistency on every pull request and push to main.
- Public evidence verified September 6, 2026: [security-questionnaire PR #1](https://github.com/prem-research/fluso-skills/pull/1) includes a Python CSV/XLSX helper; [ai-mark-scrubber PR #3](https://github.com/prem-research/fluso-skills/pull/3) supplies the second merged skill. Both were authored and self-merged by Multipixelone, without recorded human reviews. [Commit 3e62447](https://github.com/prem-research/fluso-skills/commit/3e6244709899f440222499001f24d28f8f2cf88c) adds the CI workflow; [commit 3175fed](https://github.com/prem-research/fluso-skills/commit/3175fed418475872afac4f8aeba12379567a5cce) adds pre-commit, the schema, and the Python validator. Do not imply independent review or infer manual code authorship from Git attribution alone.
- Directed agent runs against the official X API to pull complete 60-day timelines for 11 accounts, seven competitor brands plus three founders and one auxiliary account, and turned the output into seven dated per-competitor calendars, a merged cross-competitor calendar and a messaging matrix. Built a re-runnable skill so the pull could be repeated rather than redone.
- Directed the research that established where the target developer community actually lives, down to each venue's self-promotion rules and moderation precedent, then ran a seven-agent fact-check against live sources before any of it was used. The check resized two venues by 4x, killed a competitor community that turned out not to exist, and narrowed the headline claim to one that holds.
- Planned, shot, edited and published four videos on my own X account, retweeted by the brand account: a mobile app demo, a skill drop, a model announcement and a security-scan demo.
- Defined a repeatable skill-drop video format built around a real work artifact rather than a feature tour, briefed a six-episode script slate against it, and shipped the first drop alongside its free skill file in the public repo.
- Wrote the script, a 29-beat Figma storyboard package and an editor brief with rights-clearance and claim-verification gates for a company intro film, and briefed an external editor against it.
- Worked release and content coordination in Linear across marketing and engineering, and built the release-media kits behind the bi-weekly release-notes protocol: shot lists, staging datasets and rendered frame cards.

**Strongest five for a technical or DevRel variant:**

1. The approval-gated API service and 33-finding audit: specifications, operation, review of agent-written fixes and CI validation, with explicit ownership boundaries.
2. The brand auditor (~30 automated checks, DOM plus pixel analysis, CI-gated).
3. The claims-verification cluster (Swiss/EU catch and the docs-check demo correction).
4. Two merged skills plus the CI and validator in a public repo.
5. The engagement-graph crawler, or the four published videos if the role is content-facing.

**Transferable angles:** human-in-the-loop AI systems and the guardrails that make them safe to ship; API integration and hands-on verification (X API v2, live docs checks); CI and automated quality gates; technical accuracy review and claim verification; competitive and community research; content and video production end to end; working across marketing, engineering and leadership on a remote, distributed team.

**Corrections supplied by Finn on 2026-09-09, superseding the September 6 account:**

- Source: the user-supplied repository audit and follow-up discussion, sections 1-2. This resume review relied on that supplied evidence; it did not independently inspect or run the private service. Do not copy the separate private interview-preparation section into this repository or application materials.
- There was no unofficial-to-official X API migration. The prior workflow read X through a tool server and used manual posting. The new work added a direct API posting client.
- Finn specified and reviewed the token lifecycle; coding agents wrote every line of its implementation. Withdraw the earlier claim that Finn wrote the token-rotation function. Manual implementation is not established by commit attribution.
- Only one live API posting grant existed. Two supported account identities do not establish two API-connected accounts, and seeded history records do not prove API delivery. A prior snapshot's delivery summary was explicitly corrected by this audit.
- Duplicate-post protection is supported as design and tested behavior, not as an observed successful recovery under failure. Keep failure-handling claims bounded; do not claim exactly-once posting.
- The audit reports approximately 28k lines of service code, 20k lines of tests and 1,380 tests as of September 9. These describe the agent-written codebase, not Finn's personal output, coverage percentage or runtime reliability; omit them from the Novig resume.
- Remove MCP troubleshooting from the Novig summary, skills and experience. The confirmed stronger evidence is specifications, code review, operation, audit triage and delivery through CI.

**Do not claim:**

- **No growth or audience metrics of any kind.** The brand account went from ~55 followers with no later measurement. Lifetime engagement across 258 posts was about 50k impressions and 4 bookmarks. Citing any of this makes the record worse, not better.
- **No "five-video launch series."** A five-episode plan was written and promoted to Notion. Zero of the five were made. The plan is the deliverable, not the series.
- **No "eight skill drops."** Six were scripted, one shipped.
- **No micro-drop cadence claim.** Zero shipped against an every-other-day commitment.
- **No delivery-to-marketing claims.** No handoff receipt exists for any artifact, including the finished App Store clip, which was never sent.
- **No composer release clips** (four clips and two shorts, none captured), and no HubSpot demo video (never shot).
- **No developer support, partner engineering, or customer-facing integration work.** Every brand-account reply was AI-drafted, and no thread shows a developer question being answered.
- **No PRs or hotfixes to Prem product code.** None exist.
- **Never claim the finished intro film.** The script, storyboard and editor brief are the work; no editor delivery is evidenced.
- **Never claim manual authorship of the publishing service's implementation, including token rotation.** Claim the design, the specifications, the review and the operation of it.
- **No unofficial API migration, two live API posting grants, present-tense active publishing, or all-risks-resolved claim.** These contradict the September 9 corrections.
- **Never link or name the private repos.** Only fluso-skills is public.
- **No internal ticket numbers, targets, or quotas** in any outward-facing document.

**Novig application context, confirmed or clarified on 2026-09-06:**

- Finn reports no sports engagement and no participation in relevant sports or prediction-market communities. Do not claim sports interest or domain-community involvement.
- Hands-on prediction-market API work, liquidity-provider or market-maker relationships, RFQ pricing and trading-system operations remain unsupported. Reading about limit orders or time-in-force does not establish practical trading experience.
- Finn prefers working in person and confirmed willingness to meet the four-day NYC office schedule and occasional nights/weekends. The exact full-time start date is still unconfirmed.

---

### Shift Coordinator - Salt & Straw

- **Dates:** May 7, 2026 - Present. Finn confirmed on 2026-12-09 that this is both the employment start and the Shift Coordinator start; Finn has held the Shift Coordinator role the entire time. The earlier "April 2026" date is superseded but still appears in other variants' experience files.
- **Location:** New York, NY (West Village)
- **Source:** Title, location and shift responsibilities retained from `metadata/novig-experience.toml`; guest issue resolution is also recorded in `metadata/tech-experience.toml`. Finn confirmed current employment and customer upselling in the 2026-09-09 request for a broad communications and systems resume.

**Concrete tasks performed:**

- Run shifts, coordinate service and train new hires
- Manage the team's station rotations and make sure everyone follows the schedule and Daily Visual Planner (clarified by Finn on 2026-11-18)
- Open and close the shop solo on some shifts (confirmed 2026-09-29)
- Adjust the plan during peak demand
- Resolve guest issues during service
- Customer communication and customer upselling

**Scope:** Customer upselling is Finn's only stated sales experience. Do not turn it into enterprise sales, account management, or business development experience. Team coaching, task delegation, and conflict resolution are also recorded under Leadership / Coordination below.

---

### Student Ambassador - Molloy University

- **Dates:** October 2022 - May 2026
- **Location:** Rockville Centre, NY

**Existing summary variants:**

- *Acting / general:* "Guide prospective students and their families around campus, sharing genuine insights into student life and academic programs. Support the admissions team with daily outreach and help run welcome events."
- *Nanny:* "Give campus tours to prospective students and their families. Answer their questions, calm their nerves, and help them picture themselves here. Talk to everyone from nervous high schoolers to their even more nervous parents, adjusting on the fly depending on who I'm with."
- *Salt & Straw:* "Give campus tours to prospective students and families, reading the room and adjusting my pitch depending on who I'm talking to. Handle questions on the spot from nervous parents and excited high schoolers alike. Help run welcome events and open houses for the admissions office."
- *Salt & Straw SC:* "Give campus tours to prospective students and families, reading the room and adjusting my approach depending on who I'm talking to. Help run welcome events and open houses, setting up the space, keeping things moving, and stepping in wherever the admissions team needs me."

**Concrete tasks performed:**

- Lead campus tours for prospective students and parents
- Adjust pitch and energy depending on the audience (nervous high schoolers vs. anxious parents)
- Field unscripted questions about academics, student life, dorms, etc.
- Help admissions run welcome events and open houses
- Set up event spaces, keep things moving during events
- Daily outreach with the admissions team
- Public-facing role representing the university

**Transferable angles:** customer service, public speaking, hospitality, event ops, calm-under-pressure communication.

---

### House & Facilities Manager - Bridgetown Conservatory of Musical Theatre

- **Dates:** October 2021 - September 2022
- **Location:** Portland, OR

**Existing summary variants:**

- *Acting / general:* "Ran front-of-house logistics for live shows and managed daily facility operations. Handled everything from keeping the theatre and rehearsal spaces in top shape to acting as the main point of contact for patrons, renters, and building management."
- *Nanny:* "Ran the day-to-day of the building: kept things clean, handled setup and breakdown, greeted everyone who walked through the door. Was the person people came to when something went wrong, whether that was a broken prop or a lost kid. Worked mostly on my own and figured things out as they came up."
- *Salt & Straw:* "Ran front-of-house for live shows and managed the building day-to-day. Greeted every patron who walked in, kept the space clean and stocked, and was the go-to person when anything went sideways. Worked mostly solo shifts and learned to stay on top of everything without being told."
- *Salt & Straw SC:* "Ran front-of-house for live shows and managed the building day-to-day. Opened and closed the space, kept it clean and stocked, and handled whatever came up during events. Was the only staff member on shift most of the time, so I got comfortable making calls on my own, staying on top of a task list, and making sure every patron left happy."

**Concrete tasks performed:**

- Front-of-house operations for live performances (greeting, ticketing, ushering, intermission, lobby)
- Opening and closing the venue
- Cleaning, restocking, and general upkeep of theatre and rehearsal spaces
- Setup and breakdown for shows and events
- Primary point of contact for patrons, space renters, and building management
- Solo shifts: full responsibility for the building during the shift
- Triage of unexpected issues (broken props, equipment failure, lost kids, patron complaints)
- Maintained safety and cleanliness standards
- Worked concessions
- Supported food and beverage service at galas and fundraisers; set tables and served food at a couple of donor galas
- Coordinated with caterers for donor events

**Scope:** Hands-on food service at galas is limited to a couple of donor galas. Do not present gala service as frequent or ongoing beverage service.

**Transferable angles:** solo hospitality work, opening/closing procedures, live event ops, customer service under pressure, facilities management, autonomous decision-making.

---

### Mastering Engineer - Portland Spirit

- **Dates:** November 2021
- **Location:** Portland, OR

**Existing summary:**

- "Produced and mixed the official theme song for the Portland Spirit river cruise. Managed the audio workflow from the initial recording to the final polish, delivering a crisp, broadcast-ready track."

**Concrete tasks performed:**

- Tracked, mixed, and mastered the official theme song for the Portland Spirit river cruise company
- Managed the full audio workflow from recording session through final delivery
- Delivered a broadcast-ready master

**Transferable angles:** audio engineering, deliverable-driven freelance work, paid client work.

---

### Lighting Designer - The Rosetta Project

- **Dates:** July 2021
- **Location:** Portland, OR
- **Director:** Merideth Kaye Clark

**Existing summary:**

- "Designed and ran the lighting for a live stage production. Handled the full technical process from hanging and focusing fixtures to programming and executing cues during the run."

**Concrete tasks performed:**

- Designed the full lighting plot for a live stage production
- Hung and focused fixtures
- Programmed cues
- Operated the board live during performances

**Transferable angles:** technical theatre, live event tech, production design, hands-on equipment work.

---

### Video Editor & Sound Engineer - Oregon Children's Theatre

- **Dates:** May 2020 - July 2020
- **Location:** Portland, OR
- **Productions:** *In The Forest She Grew Fangs* (dir. Andrea White), *Young Professionals Showcase* (dir. Matthew Zrebski)

**Existing summary variants:**

- *Acting / general:* "Ran on-site video and audio recording for two professional theatre productions. Managed the technical setup on recording days and edited the final footage for the theatre's digital distribution."
- *Nanny:* "Edited video and mixed sound for two OCT productions on tight turnarounds. Small team, so I got practice wearing a lot of hats and had to be someone they could count on to just get it done."
- *Salt & Straw / SC:* "Small team, tight deadlines. Handled video and audio production for two professional shows, managing the whole workflow from recording day through final delivery."

**Concrete tasks performed:**

- On-site video recording for two professional theatre productions
- On-site audio recording and mixing
- Multi-camera editing and post-production
- Color and audio polish for digital distribution
- Met tight deadlines on a small team (wore multiple hats)

**Transferable angles:** A/V production, deadline-driven creative work, small-team versatility, professional client work.

---

### Video Editor - Virtual Choir, Bridgetown Conservatory of Musical Theatre

- **Dates:** April 2020
- **Location:** Portland, OR
- **Director:** Rick Lewis

**Existing summary:**

- "Edited and synced remote audio and video from 20 isolated performers to build a full virtual concert during the pandemic lockdowns. Worked directly with the cast and director to troubleshoot tech issues and deliver a polished video on a tight deadline."

**Concrete tasks performed:**

- Coordinated audio/video submissions from 20 remote performers during COVID lockdowns
- Synced and edited a multi-track virtual choir performance
- Worked one-on-one with cast members to troubleshoot recording setups remotely
- Delivered a finished concert video on a tight deadline

**Transferable angles:** remote collaboration, project coordination, tech support for non-technical people, video post-production.

---

### Freelance Voiceover Artist - Fiverr

- **Dates:** 2013 - Present
- **Platform:** www.fiverr.com/tunnelmaker
- **Headline credit:** Over 1,000 5-star reviews from clients worldwide

**Concrete tasks performed:**

- Long-running solo freelance voiceover business on Fiverr
- Built up 1,000+ verified 5-star reviews over a decade-plus
- Recorded, edited, and delivered VO for international clients
- Self-managed all client communication, quoting, scheduling, revisions, and delivery
- Home studio setup (Scarlett 8i6 interface, Blue Bluebird mic, Adobe Audition)

**Transferable angles:** sustained client work, self-employment, audio engineering, professionalism at a distance, reliability across years, working with international clients, async communication.

---

### Usher & Concessions - Northwest Children's Theatre

- **Dates:** 2017 - 2019 (exact months unconfirmed)
- **Location:** Portland, OR

**Concrete tasks performed:**

- Ushered at performances
- Ran the concession stand, selling hot and cold food

**Scope:** Separate from the performer and camp assistant role below. Finn believes they worked all the shows during this period but is not sure; do not claim every show. Exact months, shift frequency and paid status are unconfirmed. Not a leadership role.

---

### Performer & Camp Assistant - Northwest Children's Theatre

- **Dates:** 2018 - 2021 (performer); Summer 2018 (camp assistant)
- **Location:** Portland, OR

**Existing summary variants:**

- *Nanny (performer):* "Played lead and ensemble roles in A Midsummer Night's Dream and Matilda alongside cast members aged 12-18. Long rehearsal days with a mixed-age group. Learned to keep things moving and stay patient when the energy in the room shifted."
- *Nanny (camp assistant):* "Helped lead teachers run acting camps: warm-ups, theatre games, choreography, and blocking. Supervised 10-15 kids during lunch and snack breaks and played games with them at recess."
- *Salt & Straw / SC (combined):* "Performed in children's productions and helped run summer acting camps for kids ages 8-15. Led warm-ups, supervised breaks, and kept the energy up for groups of 10-15 kids at a time. Got comfortable being the fun, patient adult in a chaotic room."

**Concrete tasks performed:**

- Performed in *A Midsummer Night's Dream* (Oberon), *Matilda* (Sergei / Ensemble), and *Curtains* (Bobby Pepper) on the company's mainstage
- Worked alongside cast members ages 12-18 in long rehearsal processes
- Assisted lead teachers with summer acting camps for kids ages 8-15
- Ran warm-ups and theatre games
- Supervised 10-15 kids during lunch, snack breaks, and recess
- Helped teach choreography and blocking
- Was the patient, energetic adult in high-energy rooms

**Transferable angles:** childcare, group leadership, teaching, working with mixed-age groups, sustained patience.

---

## Skills (Categorized)

### Programming & Tech (deepest expertise)

- **Languages:** Python, Nix, Bash / Shell scripting, TypeScript / React (Remotion)
- **Virtualization:** Docker, VMware ESXi, KVM, VirtualBox
- **Networking:** TCP/IP, VLANs, DNS / DDNS, NAT, Load balancing (MetalLB), Firewall administration (FortiGate)
- **DevOps & Tools:** Nix ecosystem (Flakes, Nixpkgs, Home Manager), Declarative infrastructure / IaC, Reproducible builds, CI/CD pipelines, Git, GitHub Actions, pre-commit, pytest, Typst
- **APIs & Data:** X API v2, MCP / JSON-RPC, Telegram Bot API, SQLite, Puppeteer / headless Chrome
- **Operating Systems:** Linux (Ubuntu, NixOS), Windows, macOS, iOS
- **AI / Automation:** LLM workflow integration, structured-output prompt engineering (JSON), Python automation tooling, agent-directed research, human-in-the-loop approval systems, LLM output review and calibration

### Audio / Video / Technical Theatre

- Audio production and mastering (home studio: Scarlett 8i6 interface, Blue Bluebird mic, Adobe Audition)
- Video editing
- Lighting design and board operation
- Live sound
- Multi-cam recording / editing
- Programmatic motion graphics (Remotion, React)
- Automated brand-compliance checking
- Programming (in the technical-theatre sense and the software sense)
- Website design

### Performance / Acting

- **Vocal:** Tenor, G2-G4 chest range, falsetto to C5
- **Dialects:** PNW (native), Australian, Generic British
- **Voice training:** Linklater, voiceover artistry
- **Acting techniques:** Meisner, improvisation
- **Dance:** Jazz (Intermediate), Ballet (Intermediate), Tap (Beginner)
- **Special skills:** Ukulele, beatboxing, fantastic whistler, storytelling, make-believe / pretend play, improv

### Languages

- English (Native)
- ASL (Intermediate)

### Hospitality / Customer Service

- Front-of-house operations
- Guest interaction across age ranges
- Event setup and breakdown
- Opening and closing procedures
- POS systems
- Cash handling
- Solo and team shift comfort
- Long shifts on feet
- Flexible schedule (evenings, weekends, holidays)
- Confirmed evening/weekend availability and comfort with solo closing for the Astor Place Theatre application on 2026-09-29
- Microsoft Word, Excel, and Outlook (comfortable using all three; confirmed 2026-09-29)

### Food Service

- NYC Food Protection Certificate
- Comfortable working around common allergens
- Kitchen cleanliness and food safety awareness

### Childcare / Safety

- American Red Cross First Aid / CPR (2022)
- Working with kids ages 8-15 (camps, performance)
- Working with teens ages 12-18 (productions)
- Improv and make-believe play
- Storytelling, music, art-based engagement
- Comfortable de-escalating chaotic rooms
- Facility and event safety experience

### Leadership / Coordination (Salt & Straw SC variant)

- Team coaching
- Shift coordination
- Task delegation
- Training new staff
- Setting the tone on the floor
- Real-time conflict resolution

### Logistics / General

- Driver's license
- Manual transmission driving
- Valid passport
- Comfortable on solo shifts
- Comfortable making decisions under pressure

---

## Performance Training (with Instructors)

### Voice

- **Techniques:** Linklater, VO Artist
- **Instructors:** Julia Kershetsky, Chris Citera, Farah Alvin, Rick Lewis

### Acting

- **Techniques:** Meisner, Improvisation
- **Instructors:** Andy Schneeflock, Melissa Firlit, Helen Farmer, Aimée Francis, Michelle Beck, Peter Marciano, Del Lewis, Sarah Jane Hardy

### Dance

- **Jazz (Intermediate):** Kristyn Pope, Lori Leshner, Bethany Moore, Laura Hizcynskyj
- **Ballet (Intermediate):** Eureka Nakano, Marilyn D'Honau, James Bulleri
- **Tap (Beginner):** Kristyn Pope, John Scacchetti

### Concerts / Workshops / Programs

- Private Voice Lessons - Julia Kershetsky (CAP21 / Molloy)
- BFA Musical Theatre, completed 2026 (CAP21 / Molloy)
- Career Path Training - Del Lewis (Bridgetown Conservatory)
- Young Professionals - Dani Baldwin (Oregon Children's Theatre)
- Mainstage Company - Sarah Jane Hardy (NW Children's Theatre)
- Musical Theatre Dance - Laura Hizcynskyj (Bridgetown Conservatory)
- Private Voice Lessons - Rick Lewis

---

## Theatre / Performance Credits

### Mainstage / Professional

| Show | Role | Company | Director |
| --- | --- | --- | --- |
| Joseph & the Technicolor Dreamcoat | Simeon | Madison Theatre | Maizy Post |
| Wedding Singer | Ensemble | CAP21 / Molloy Univ. | Melissa Firlit |
| Seussical | Cat in the Hat | CAP21 / Molloy Univ. | Darren Lee |
| Kiss Me Kate | Gangster #2 | Madison Theatre | Angelo Fraboni |
| Legally Blonde | Aaron / Dewey | Madison Theatre | Angelo Fraboni |
| Pirates of Penzance | Pirate | CAP21 / Molloy Univ. | Melissa Firlit |
| In Pieces | Grey | Bridgetown Conservatory | Kevin Paul Clark |
| Theory of Relativity | Ryan | Bridgetown Conservatory | Rick Lewis |
| Tuck Everlasting | Jesse Tuck | Broadway Rose | Isaac Lamb |
| Curtains | Bobby Pepper | NW Children's Theatre | Dustin Brown |
| A Midsummer Night's Dream | Oberon | NW Children's Theatre | Sarah Jane Hardy |
| Matilda | Sergei / Ensemble | NW Children's Theatre | Sarah Jane Hardy |

### Cabaret / Revues / Readings

| Show | Role | Company | Director |
| --- | --- | --- | --- |
| Revisiting Theory of Relativity Cabaret | Self | Producer's Club Sonnet Theater | Justine-Elise Beall |
| Samantha Single Handed | Shelley | First Table Read | Aaron Gandy |
| Christmas Cabaret | Self | Bridgetown Conservatory | Marcus Harbaugh |
| Song & Dance Revue | Self | CAP21 / Molloy Univ. | Lori Leshner |
| Composer Project Revue | Self | CAP21 / Molloy Univ. | Aimée Francis |
| Bridgetown Cabaret 2020 | Self | Bridgetown Conservatory | Rick Lewis |
| Molloy Showcase | Self | CAP21 / Molloy Univ. | Melissa Firlit |

Finn confirmed on 2026-10-23 that the Molloy Showcase was in 2026, directed by Melissa Firlit, with Finn performing as themself, and that Seussical was in 2025. Its "She Loves Me" recording leads the website's performance reel; the showcase stays off the PDF.

Revisiting Theory of Relativity Cabaret is a one-night performance on 2026-11-15 at Producer's Club Sonnet Theater. Finn supplied the date on 2026-10-21 and asked for rehearsal to count from that day; it stays off the PDF and shows on the website's Current projects until closing.

Finn supplied the [ticket booking page](https://partiful.com/e/Cq8fRzRwKhfwgLRYptfr?c=d5y-Yo0k) on 2026-10-21 for the website's ticket stub. The show is also livestreamed, with stream tickets sold on that same page; Finn asked on 2026-10-21 for the stub to say "Livestream available".

### Film / Commercial

| Title | Role | Company | Director |
| --- | --- | --- | --- |
| The Short End | Buster | Short Cuts | Abigail Redlich |
| OnPoint Credit Union (commercial) | Ice Cream Worker | Limbo Films | Gary Nolton |
| All Over Everywhere | Stoner 2 | Alcove Productions | Katie O'Grady |

### Technical Theatre Credits

| Project | Role | Director |
| --- | --- | --- |
| Portland Spirit Theme Song | Audio Production | Rick Lewis |
| The Rosetta Project | Lighting Designer | Merideth Kaye Clark |
| In The Forest She Grew Fangs (OCT) | Video Editor | Andrea White |
| Young Professionals Showcase (OCT) | Virtual Video Editor | Matthew Zrebski |
| Virtual Choir Performance (Bridgetown) | Virtual Video Editor | Rick Lewis |

---

## Personal Tech Projects

### Declarative Infrastructure & Self-Hosting Environment

- **Dates:** Nov 2016 - Present
- Production-grade homelab using VMware ESXi, KVM, Docker
- NixOS + Flakes for Infrastructure as Code (IaC)
- Declarative provisioning of dozens of internet-facing services
- Reproducible builds, zero-downtime deployments
- Finn confirms substantial hands-on ESXi and virtual-machine work on personal systems. Specific tasks, dates, scale, versions and professional use are not established by this statement; do not infer them from the project's overall dates.

### Typst-Generated Resume System

- **Dates:** Oct 2024 - Present
- Automated resume builder in Typst
- GitHub Actions CI for compile + publish
- Currently produces seven distinct tailored variants from shared metadata
- This repository is the system

### Personal Technical Blog

- **Site:** https://blog.finnrut.is/
- **Public source:** https://github.com/Multipixelone/blog
- **Ownership:** Finn identified this as an additional personal artifact on 2026-09-08. Repository creation and dated posts establish that it existed in June 2026; the exact project start date and personal implementation versus agent assistance are unconfirmed.
- **Reviewed public revision:** `36ce65753f99d39a025f4ebed9893b10000b86f8`. The local blog checkout was older, so use this public revision for the evidence below. Live site availability and API responses were not verified.
- **Documentation evidence:** [README](https://github.com/Multipixelone/blog/blob/36ce65753f99d39a025f4ebed9893b10000b86f8/README.md) explains Zola/Nix build commands, deployment, feed checks, build provenance, search indexing, and the Mastodon comments integration. This is a concrete technical documentation sample, transferable to explaining integrations.
- **API code evidence:** [templates/page.html](https://github.com/Multipixelone/blog/blob/36ce65753f99d39a025f4ebed9893b10000b86f8/templates/page.html#L233) retains a link to the original Mastodon thread; lines 251-255 construct the status endpoint and lines 347-355 fetch the status and context concurrently. Non-success HTTP responses, fetch errors, and JSON parsing errors become null. Reply markup is rebuilt from an element allowlist at lines 260-291. The resume-generator post configures this feature in its front matter.
- **Validation code evidence:** [scripts/check_feeds.py](https://github.com/Multipixelone/blog/blob/36ce65753f99d39a025f4ebed9893b10000b86f8/scripts/check_feeds.py) checks XML declarations, parsing, selected required elements, and feedparser acceptance. [scripts/check_frontmatter.py](https://github.com/Multipixelone/blog/blob/36ce65753f99d39a025f4ebed9893b10000b86f8/scripts/check_frontmatter.py) checks missing or duplicate descriptions and cover-title consistency. The public CI workflow invokes both. Code inspection establishes implemented checks, not successful execution in this review.
- **Build tooling evidence:** [scripts/gen_og_cards.py](https://github.com/Multipixelone/blog/blob/36ce65753f99d39a025f4ebed9893b10000b86f8/scripts/gen_og_cards.py) renders social cards with Pillow and verifies referenced card files exist. [scripts/build.sh](https://github.com/Multipixelone/blog/blob/36ce65753f99d39a025f4ebed9893b10000b86f8/scripts/build.sh) shares the Zola, card-generation and Pagefind build sequence between the Nix package and CI audit.
- **Best current placement:** A compact resume link to the public source and build documentation. This adds direct personal-project API/code/documentation evidence; professional partner support remains adjacent rather than established.
- **Writing sample correction before featuring:** [content/resume-gen.md](https://github.com/Multipixelone/blog/blob/36ce65753f99d39a025f4ebed9893b10000b86f8/content/resume-gen.md) slides from structural validation into an assertion that generated output must be correct. Narrow that claim to the actual checks; do not imply factual accuracy or universal portability. The blog itself has not been edited as part of the resume review.
- **Do not infer:** Independent manual authorship, an observed debugging incident, audience or adoption metrics, customer integrations, partner ownership, or trading experience. The Mastodon reader has no explicit timeout, retry/backoff, rate-limit handling, logging, or comprehensive response-schema validation. Do not call the integration security-hardened based only on its reply-markup allowlist.

### Enterprise-Grade Network Architecture & Security

- **Dates:** Aug 2019 - Present
- Segmented network on FortiGate firewall
- Multiple DMZs, isolated VLANs, MetalLB load balancing
- Zero-trust network access (ZTNA) principles applied to home/personal infra

### AI-Driven Automation Pipelines

- **Dates:** Jan 2023 - Present
- Custom Python tooling for LLM workflow integration
- Engineered system prompts and structured JSON output for reliable AI responses
- Used for data parsing and script generation

### Cross-Platform Systems Management (Nix)

- **Dates:** Jun 2023 - Present
- Version-controlled dotfiles + systems management with Home Manager and nix-darwin
- Identical, customized environments across macOS and Linux via CI/CD pipelines

---

## Personal Narrative / Cover Letter Material

Story material that's already been written and used in cover letters. Mine these for future cover letters and personal-touch summaries.

### The Salt & Straw / Portland origin story

- Grew up in Portland, OR
- As a kid, mom surprised them and two friends from elementary school with a trip into the city
- Hike through Forest Park as part of the day
- Reward: a trip to "the hip new ice cream parlor everyone was talking about"
- Salt & Straw was a single shop at that point, with a line that wrapped around the block
- First flavor ever ordered: olive oil ice cream
- The takeaway they pull from this story: Salt & Straw isn't just about ice cream, it's about the adventure to get there, the joy of discovery in every flavor, and the community you build while waiting in line
- Connecting line for hospitality applications: "the product matters, but the people running the room matter just as much"

### NYC / relocation framing

- Portland-raised, now home in NYC (Brooklyn)
- Frames the move as building a life in NYC, not just attending school
- Useful for any job where local roots or commitment to the city matter

### Why people work / show up

- Performer empathy + technician precision: the dual frame used across work resumes
- Solo work comfort: a recurring genuine strength, not a tagline
- Reading the room: comes from years of performing and giving tours, transfers to anything customer-facing

---

## Voice / Tone Reference (for new variant copy)

When writing job descriptions or summaries for a new variant, match the register of the audience:

- **Tech:** direct, precise, named tools, real numbers. No "leveraged" or "spearheaded."
- **Hospitality / Salt & Straw:** energetic, grounded, casual. "Got comfortable making calls on my own." First-person implied.
- **Childcare / Nanny:** warm, patient, specific to kids. First-person is acceptable here.
- **Acting / Artistic:** confident, specific about roles and training. Industry-standard formatting.
- **Events / Work (general):** competent, slightly casual. Performer empathy + technician precision.

Avoid: hollow intensifiers (leveraged, utilized, spearheaded, orchestrated), stacked buzzwords, symmetrical bullet structure, vague impact claims, thesaurus cycling for "managed," em dashes (use hyphens or commas).

When tailoring to a posting: echo the posting's *concepts*, not its exact phrasing. One or two keyword echoes per description, scattered across entries.
