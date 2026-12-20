# EyeBreak: what the evidence says

A literature review of EyeBreak 3.1's health behaviour, October 2026: eye breaks, blinking, interruptions, movement,
feedback and water. Each feature gets the evidence, a verdict (Keep / Change / Remove / Add) and the change to make.

**Method.** Three independent reviews (eyes; breaks, interruptions and habits; water) searched PubMed, PMC, the ACM
Digital Library, Cochrane and position statements (AOA, AAO, TFOS, EFSA, IOM, WHO, ACSM, NIOSH, ESPEN). The studies
that would change the app's defaults were then checked against their PubMed abstracts or full text:
Johnson & Rosenfield 2023, Talens-Estarelles 2023, Redondo 2025, Wolffsohn 2025, Xu 2025, Desai 2026 (PUSH) and the
Yamada 2022 equation (PMC full text).

**Evidence quality.** **Strong**: several controlled studies or meta-analyses agree. **Moderate**: one good
meta-analysis or a few controlled trials. **Weak**: small, uncontrolled or indirect. **None**: nothing found.

Nothing here is medical advice; it's what the app should and shouldn't claim.

## Verdicts at a glance

| Feature today | Evidence | Verdict | Change |
|---|---|---|---|
| 20 s break every 20 min (default) | Weak, conflicting | **Change** | 30 s: look ≥3 m away, then two close–squeeze–open blinks |
| Long breaks off by default; Pomodoro's every 4th | Moderate for ~5 min an hour | **Change** | A 5 min "stand, refill, look out of a window" break about every hour |
| Nothing for the body beyond "stand up" | Moderate for legs and glucose; Weak to Moderate for neck, shoulders, back | **Add** | Two 40 s moves open the hourly break: one in the chair, one on your feet, or both seated (§3) |
| Eye Exercise style (follow a dot) | None for the dot; Weak for eye exercises | **Change** | Rebuild as "Look away + blink"; no target on screen |
| "Blink" / "Look left" pills every 10 min | None for this form | **Remove** (default) | Blinks live inside each break; optional dry-eye mode |
| Bloodshot eye after 2 skips | Fear without an action backfires; the claim is inaccurate | **Remove** | A neutral, action-first card, at most once a day |
| Full-screen break by default | None either way; ~50% of software breaks get skipped | **Change** | A dismissible window by default; full screen for long breaks or a "strict" mode |
| Breaks on a fixed clock | Strong for timing at breakpoints | **Change** | Wait for a pause in typing (≤2 min); stay quiet in calls and screen sharing |
| ~13 prompts an hour by default | Moderate: fewer, bundled prompts work better | **Change** | ≤3 an hour; water rides inside the hourly break |
| No "later" for a break (skip is counted) | Moderate | **Add** | "5 more minutes", at most twice, never a skip |
| Rhythm line (dips at a miss, recovers) | Fits self-monitoring and forgiving-miss findings | **Keep** | Mark the recovery ("back in rhythm") |
| Streak of calendar days | Moderate: broken streaks demotivate | **Change** | Count work days only, with grace; "5 of the last 7 work days" |
| Fixed goal of 15 breaks | Moderate for goals; range goals retain better | **Change** | Derive from today's shift; show a range |
| Shift countdown | Weak (no direct studies) | **Keep** | Calm: no seconds, no urgent colour |
| Water goal = 33 ml/kg + 350 ml/30 min + 500 ml heat | The rule is for total water, not drinks | **Change** | Drinks goal: sex base + 10 ml/kg; exercise by intensity |
| Reminder pace down to every 10 min | Kidneys clear ~0.5–0.9 L/h | **Change** | Never prompt more than ~500 ml an hour |
| Esc on a water reminder = instant dip | A single miss doesn't matter (Lally) | **Change** | Esc still means "not now"; the line dips only when a glass behind pace |
| Only water counts | Strong: tea and coffee hydrate | **Change** | Count all non-alcoholic drinks |
| Quotes ("Twenty seconds of rest, twenty hours of clarity") | None | **Remove** | Replace with the break's instruction |

## 1. Eye breaks

**The 20-20-20 rule has little direct support.**
- Johnson & Rosenfield 2023 (*Optom Vis Sci*, crossover, n=30, 40 min reading task): 20 s breaks every 5, 10 or 20 min
  made no difference to symptoms (P=.70), reading speed or accuracy, compared with no break. **Weak.**
- Talens-Estarelles 2023 (*Cont Lens Anterior Eye*, single arm, n=29, 2 weeks of reminders): symptoms fell (CVS-Q 11→8,
  OSDI 24.6→19.0), signs didn't (tear break-up, staining, redness); benefits faded a week after stopping. **Weak.**
- Redondo 2025 (*Exp Eye Res*, crossover, n=24): breaks every 10 min or self-paced reduced burning and eye strain and
  the short-lived blur after near work. **Weak–Moderate.**
- TFOS Lifestyle report (Wolffsohn 2023, *Ocul Surf*): support for the rule is "limited". Reviews (Sheppard &
  Wolffsohn 2018; Coles-Brennan 2019; Kaur 2022) recommend frequent breaks on the strength of occupational trials.

**Longer, hourly breaks have the better record.**
- Galinsky 2000 (*Ergonomics*, n=42) and 2007 (*Am J Ind Med*, n=51): four extra 5 min breaks a day (about one an hour)
  lowered eye strain and discomfort with no loss of output. **Moderate.**
- Balci & Aghazadeh 2003 (n=10): 30 min on, 5 min off gave the least eye strain. **Weak.**
- Albulescu 2022 (*PLoS ONE* meta-analysis, N=2,335): breaks of ≤10 min raised vigour (d=0.36) and lowered fatigue
  (d=0.35); longer breaks predicted better performance. **Moderate.**

**Distance and length.** Focusing demand is 0.17 D at 6 m, 0.33 D at 3 m and 1.7 D at 60 cm, so anything past ~3 m
is effectively as good as 20 ft (optics, **Strong**). The blur left after near work takes 30 s to ~2 min to clear
(Lin 2012), so 20 s is at the short end.

**Blinking is the active ingredient the app under-uses.**
- Screen work cuts blinking from ~15–18 to ~4–9 a minute (Patel 1991; Tsubota & Nakamori 1993; Freudenthaler 2003),
  and raises incomplete blinks (Argilés 2015). Incomplete blinks track symptoms better than blink rate (Portello 2013).
- Kim 2021 (*Cont Lens Anterior Eye*, n=41): a 10 s blink exercise every 20 min for 4 weeks cut OSDI 36→22 and
  incomplete blinks 54%→34%. Wolffsohn 2025 (*CLAE*, RCT): adding a squeeze step helped; the best routine was 15
  close–squeeze–open repetitions 3× a day. Xu 2025 (*npj Digit Med*, RCT, n=40): a prompt every 5 s for two squeeze
  blinks cut OSDI 31→19. **Moderate** (all in people with dry eye).
- One "Blink" pill every 10 min has no direct evidence: tested cues run every 5–8 s or are structured exercises.

**Eye exercises.** TFOS 2023 calls the evidence "insufficient or unconvincing" outside convergence problems. Following a
dot keeps the eyes focused at screen distance, which is the opposite of resting them. **Weak/None.**

**What the app should do.** Every break: "look out of a window or across the room" for 20 s, then two close (2 s),
squeeze (2 s), open cycles; about 30 s in all, with the instruction in place of the quote. About every hour, a 5 min
break. Optional dry-eye mode: 15 squeeze blinks, 3× a day.

**Other advice worth one-time tips:** screen 50–70 cm away, top at or below eye level (AOA; Rempel 2007);
brightness matched to the room; text ≥12 pt; a desk humidifier (Wang 2017, RCT); see an optometrist for persistent
strain (uncorrected astigmatism matters). **Don't claim**: blue-light filters help (Cochrane, Singh 2023: probably
not); outdoor time helps adult eye strain (its evidence is for myopia in children).

## 2. Interruptions

- **Timing.** The same interruption costs 3–27% more time, about twice the errors and up to twice the annoyance
  mid-task than at a task boundary (Bailey & Konstan 2006; Adamczyk & Bailey 2004). Deferring notifications to a
  detected breakpoint (mean 89 s) cut frustration (Iqbal & Bailey 2008, *CHI*). **Strong.**
- **Volume.** Even 2.8 s interruptions double sequence errors (Altmann 2014). Batching notifications 3× a day improved
  attention and mood (Fitz 2019, RCT n=237). Acceptance of reminders fell 30% for each extra one in the same encounter
  (Ancker 2017). **Moderate.**
- **Compliance.** People take about half of software breaks (SuperBreak, Morris 2008: 50–66%; Time for Break, Luo 2018:
  40% yes). The top reasons for no were "busy", "in a meeting" and "just had a break". Break software improved
  perceived recovery in a cluster RCT (van den Heuvel 2003, n=268). **Moderate.**
- **Forced vs. voluntary.** System-timed breaks beat self-timed ones (Henning 1989; McLean 2001; Biwer 2023), but no
  trial compares full-screen blocking with a dismissible prompt, and autonomy over breaks predicted their benefit
  (Trougakos 2014). People mostly use snooze for short same-day delays (Weber 2018).

**EyeBreak today** sends about 13 prompts an hour: 3 breaks, 3 warning toasts, ~1.3 water toasts and 6 nudges.
**Change:** ≤3 an hour; wait for a typing pause (up to 2 min); stay quiet with the camera or microphone on, while
screen sharing or presenting; carry the blink and the water prompt inside the break; turn the warning into a menu-bar
cue; add "5 more minutes" (at most twice, not a skip); and don't schedule a break right after a natural one.

**The Pomodoro timer (added November 2026).** 25 minutes of focus and 5 of break, with 15 after every fourth, is a
productivity convention (Cirillo), not a health finding, and EyeBreak makes no claim for it. Run as one timer, it
keeps to the findings above: one break per block instead of a second set of prompts, so a block is never interrupted
(volume, timing); 5 minutes on your feet every half hour, more than the ~5 minutes an hour of §3; and a 25-minute
block stretches the 20-minute look-away by 5 minutes, inside the Weak evidence for any exact interval (§1). So while
it runs its breaks replace the usual ones, open with standing up, and carry the water prompt.

## 3. Movement

Breaking up sitting with light walking lowers post-meal glucose and blood pressure and improves mood: 2 min every
20 min (Dunstan 2012, *Diabetes Care*, n=19); 5 min every 30 min (Duran 2023, *MSSE*, n=11). Prompts to stand cut long
sitting bouts (Cochrane, Shrestha 2018, low quality; Evans 2012). **Moderate** for short-term effects. **Add:** make
the hourly break "stand up, refill your water, look out of a window": posture, water and far focus in one interruption.

**Desk moves (added December 2026).** What long sitting does, and what a move without equipment can do about each.
Moving often is the main effect; no move "fixes" sitting, and the app doesn't say so.

| Problem | Move | Evidence | Grade |
|---|---|---|---|
| Blood sugar and fats after meals; idle leg muscles | Sit down and stand up (chair squat), heel raises | 3 min of half-squats, calf raises and knee raises every 30 min cut glucose, insulin and triglycerides over a day (Dempsey 2016, *Diabetes Care*, n=24, type 2 diabetes); 6 min every 60 min also worked (Homer 2021). Squats every 45 min beat one 30-min walk, and the effect tracked thigh and gluteal muscle activity (Gao 2024, n=18) | **Moderate**, short-term |
| Blood flow in the legs | Heel raises | Small leg movements while seated kept the popliteal artery's function, which 3 h of still sitting impaired (Morishima 2016, n=11, young adults) | **Weak** |
| Neck and shoulder pain | Chest opener, shoulder-blade squeeze, chin tuck | Neck, shoulder and scapular strengthening reduces neck pain in office workers (Jones 2024 meta-analysis, low certainty). 2 min a day of band exercise for 10 weeks matched 12 min (Andersen 2011, *Pain*, n=198, people with pain). The app's moves use no band, so expect less | **Weak to Moderate** |
| New neck and low-back pain | Any of them: changing position | Prompted active breaks or postural shifts: new neck pain 17% vs 44%, low-back 9% vs 33% over 6 months (Waongenngarm 2021, cluster RCT, n=193, high-risk office workers). Against it: extra breaks may make little or no difference in healthy workers (Cochrane, Luger 2019, very uncertain) | **Weak to Moderate**, conflicting |
| Stiff hips | Hip stretch | Long sitting with low activity goes with about 6° less hip extension (Boukabache 2021, cross-sectional). No trial shows stretching in breaks prevents pain | **Weak** |
| Lower back | Lean back gently | Rests on Waongenngarm's postural shifts; no trial of this move in breaks | **Weak** |
| Idle legs, for someone who can't or won't stand for a move | Seated heel raises, straightening one leg under the desk | Leg movement while seated kept leg artery function (Morishima 2016). Continuous seated calf contractions for hours improved glucose after a meal in a laboratory (Hamilton 2022, *iScience*, n=25); 40 seconds an hour is nowhere near that dose, so no such claim | **Weak** |
| Wrists and forearms | Wrist stretch | No evidence that stretching prevents carpal tunnel syndrome; exercise for existing symptoms is very low certainty (Cochrane, Page 2012). Kept as a comfort move, with no claim | **None** for prevention |

**Add:** each long break (and each Pomodoro break) opens with one move in the chair and, after standing up, one on your
feet, 40 seconds each, a different pair every time; about 3 minutes are left for walking and water. Every move can be
switched off. **Seated only** (off by default) keeps the second move in the chair too, under the desk, for an open
office or a body that would rather not; it is the weaker option, and the break still asks you to stand up afterwards. The dose (a few repetitions about once an hour) is well under the trials' (3 min every 30 min for
glucose; 2 min of resisted work a day for the neck), so the copy claims only that the moves add to walking about.
Moves were chosen to be done without equipment and without drawing attention in an open office.

## 4. Feedback and goals

- Monitoring progress raises goal attainment (Harkin 2016, *Psychol Bull*, k=138, d=0.40). **Strong.**
- Missing one day doesn't materially affect habit formation (Lally 2010, n=96). Seeing a broken streak lowers later
  engagement, less so when the streak can be repaired (Silverman & Barasch 2023, *J Consumer Res*). A "welcome back"
  bonus after a miss was the best of 54 gym interventions (Milkman 2021, *Nature*). **Moderate.**
- Feedback about the task helps; feedback about the person can hurt (Kluger & DeNisi 1996). Range goals ("2–4") keep
  people engaged longer than a single number (Scott & Nowlis 2013). **Moderate–Strong.**

**Keep** the rhythm line: a miss looks recoverable, which is what the evidence favours. **Change** the streak: it
counts calendar days, so on a Sunday–Thursday week it resets every weekend; count work days with grace instead.
Derive the daily goal from the shift (a fixed 15 is ~62% of an 8 h day at 20 min, ~94% under Pomodoro). Keep insights
factual ("Most skips came between 2 and 4 pm"), not judgemental.

**The dry-eye image.** Fear appeals help a little (Tannenbaum 2015, d=0.29) and only with a clear action; threat
without efficacy produces avoidance (Witte & Allen 2000; Peters 2013). Nothing shows two skipped breaks cause bloodshot
eyes. **Remove**; replace with: "Screens cut blinking by about two-thirds. Two slow, full blinks now?" [Do it] [Later].

## 5. Water

**The calculator.** "30–35 ml/kg" is a clinical rule for *total* water (food and drink); NICE uses 25–30 ml/kg for IV
maintenance. EFSA's 2.0/2.5 L, IOM's 2.7/3.7 L and WHO's figures all include food water (20–30%); ESPEN 2022 converts
EFSA to drinks at 1.6 L (women) and 2.0 L (men). Water turnover rises only ~14 ml per kg of body weight (Yamada 2022,
*Science*, n=5,604, eq. 1: `1076·PAL + 14.34·kg + 374.9·male + 5.823·RH% + 1070·athlete + 104.6·HDI + 0.4726·alt −
0.3529·age² + 24.78·age + 1.865·T² − 19.66·T − 713.1`). So 33 ml/kg runs ~25% high for most people and much higher for
heavy people (120 kg → 3.96 L vs ~2.6 L).

**Recommended drinks goal:** `base + 10 × (kg − ref) + exercise + heat`, base 1,600 ml / ref 60 kg (women),
2,000 / 70 (men), 1,800 / 65 (not stated); exercise 200 ml (moderate) or 400 ml (vigorous) per 30 min of deliberate
exercise (ACSM: tailor to losses; ~1–1.5 ml/kcal); +500 ml only in heat without air conditioning (Yamada's temperature
term; NIOSH guidance for physical work in heat). Round to 50 ml, keep the calculator within 1,200–4,000 ml.

**Safety.** Kidneys clear about 0.5–0.9 L an hour (Noakes 2001; Perez-Gomez 2022); hyponatraemia comes from drinking
beyond losses (Hew-Butler 2015). A 10 min interval with 250 ml glasses prompts 1.5 L/h. Keep prompted drinking under
~500 ml an hour (minimum interval = glass ÷ 500 ml × 60 min), glasses ≤500 ml, and warn above 4 L a day.

**Does it matter at a desk?** Mild dehydration (≥1.4% body mass) worsens mood and fatigue (Armstrong 2012; Ganio 2011)
and, above 2%, attention (Wittbrodt 2018 meta-analysis, d=−0.28). Below 2% the cognitive effect is uncertain. Thirst
works for most healthy adults (IOM). There's no evidence that drinking more helps dry eye (TFOS 2023; Nguyen 2023), so
water stays out of the eye messaging.

**Do reminders work?** Modestly: a smart bottle with reminders added ~0.6 L of urine a day in stone formers (Stout
2022); the 1,658-person PUSH trial (Desai 2026, *Lancet*) raised urine volume a little and didn't reduce stones. Logging
progress itself helps (Harkin 2016).

**Logging.** Count tea, coffee and other non-alcoholic drinks one-for-one (Killer 2014; Maughan 2016; IOM; WHO). Reset
the reminder whenever any drink is logged. Judge "behind" from the running total
(`expected = shift target × elapsed ÷ shift`), and dip the line only when a glass behind; Esc keeps meaning "not
drinking now".

## 6. Focus sounds

**Background noise can help or hurt, depending on the person.**
- Söderlund, Sikström & Smart 2007 (*J Child Psych Psychiatry* 48:840–847) and Söderlund et al. 2010
  (*Behavioral and Brain Functions* 6:55): white noise at 65–78 dB improved memory in children with ADHD
  symptoms via stochastic resonance — external noise compensating for low internal dopamine-driven neural
  noise. Helps et al. 2014 replicated at 65 dB. **Moderate.**
- A 2024 meta-analysis (13 studies, n=335) found white and pink noise improved task performance in people
  with ADHD symptoms (effect size g=0.249) but *worsened* it in neurotypical participants (g=−0.212).
  **Moderate.**
- Mehta, Zhu & Cheema 2012 (*J Consumer Research* 39:784–799): moderate ambient noise (~70 dB) improved
  creative performance; louder noise (~85 dB) impaired it. **Moderate** (creativity, not sustained attention).
- Braasch 2015 (Acoustical Society of America): a mountain-stream sound masked speech as well as white noise
  in offices and was preferred 6:1. **Weak** (conference paper).

**Pink noise** (1/f spectrum, −3 dB/octave rolloff): the best evidence-to-pleasantness ratio. Equal energy
per octave, perceived as balanced and natural. Small studies show benefits for sustained attention.

**Brown noise** (1/f², −6 dB/octave): deep and warm. No controlled studies on focus; popularity is
anecdotal. The low-frequency emphasis is perceived as calming.

**White noise** (flat spectrum): the most studied but can sound harsh at higher volumes. The original
stochastic-resonance studies used it.

**Steady water sounds** (rain, streams): comparable to white noise for speech masking (Braasch 2015),
strongly preferred by users, though evidence is thin.

**Volume.** The evidence-supported range is 45–65 dB — a comfortable background level, not louder than
conversation. Prolonged exposure above 85 dB risks hearing damage.

**Continuous, not intermittent.** All positive studies used continuous noise. The masking mechanism requires
a steady sound; intermittent noise is itself a distractor.

**What the app should do.** Offer pink, brown and white noise plus steady rain and stream as optional
background sound during work intervals. Default to a moderate volume. Play continuously while work is
active; stop during breaks (a break should be quiet). Frame sounds as a personal tool, not a recommendation:
some people focus better without them.

## Sources

Eyes: [Johnson & Rosenfield 2023](https://doi.org/10.1097/OPX.0000000000001971) ·
[Talens-Estarelles 2023](https://doi.org/10.1016/j.clae.2022.101744) · [Redondo 2025](https://doi.org/10.1016/j.exer.2025.110463) ·
[TFOS Lifestyle 2023](https://doi.org/10.1016/j.jtos.2023.04.004) · [Sheppard & Wolffsohn 2018](https://doi.org/10.1136/bmjophth-2018-000146) ·
[Coles-Brennan 2019](https://doi.org/10.1111/cxo.12798) · [Kaur 2022](https://doi.org/10.1007/s40123-022-00540-9) ·
[Lin 2012](https://doi.org/10.1097/OPX.0b013e3182775e05) · [Patel 1991](https://doi.org/10.1097/00006324-199111000-00010) ·
[Tsubota & Nakamori 1993](https://doi.org/10.1056/NEJM199302253280817) · [Freudenthaler 2003](https://pubmed.ncbi.nlm.nih.gov/14586592/) ·
[Argilés 2015](https://doi.org/10.1167/iovs.15-16967) · [Portello 2013](https://doi.org/10.1097/OPX.0b013e31828f09a7) ·
[Kim 2021](https://doi.org/10.1016/j.clae.2020.04.014) · [Wolffsohn 2025](https://doi.org/10.1016/j.clae.2025.102453) ·
[Xu 2025](https://doi.org/10.1038/s41746-025-02053-8) · [Rempel 2007](https://doi.org/10.1518/001872007X230208) ·
[Wang 2017](https://doi.org/10.1097/OPX.0000000000001136) · [Singh 2023 (Cochrane)](https://doi.org/10.1002/14651858.CD013244.pub2) ·
[AOA](https://www.aoa.org/healthy-eyes/eye-and-vision-conditions/computer-vision-syndrome) ·
[AAO](https://www.aao.org/eye-health/tips-prevention/computer-usage)

Breaks and interruptions: [Albulescu 2022](https://doi.org/10.1371/journal.pone.0272460) ·
[Galinsky 2000](https://doi.org/10.1080/001401300184297) · [Galinsky 2007](https://doi.org/10.1002/ajim.20472) ·
[Balci & Aghazadeh 2003](https://doi.org/10.1080/0014013021000047557) · [Henning 1997](https://doi.org/10.1080/001401397188396) ·
[McLean 2001](https://doi.org/10.1016/S0003-6870(00)00071-5) · [Biwer 2023](https://pubmed.ncbi.nlm.nih.gov/36859717/) ·
[Bailey & Konstan 2006](https://doi.org/10.1016/j.chb.2005.12.009) · [Adamczyk & Bailey 2004](https://doi.org/10.1145/985692.985727) ·
[Iqbal & Bailey 2008](https://doi.org/10.1145/1357054.1357070) · [Altmann 2014](https://pubmed.ncbi.nlm.nih.gov/23294345/) ·
[Fitz 2019](https://doi.org/10.1016/j.chb.2019.07.016) · [Ancker 2017](https://doi.org/10.1186/s12911-017-0430-8) ·
[Morris 2008 (SuperBreak)](https://doi.org/10.1145/1357054.1357337) · [Luo 2018 (Time for Break)](https://doi.org/10.1145/3173574.3173701) ·
[van den Heuvel 2003](https://pubmed.ncbi.nlm.nih.gov/12718496/) · [Trougakos 2014](https://doi.org/10.5465/amj.2011.1072) ·
[Weber 2018](https://doi.org/10.1145/3229434.3229436)

Movement: [Dunstan 2012](https://pubmed.ncbi.nlm.nih.gov/22374636/) · [Duran 2023](https://doi.org/10.1249/MSS.0000000000003109) ·
[Shrestha 2018 (Cochrane)](https://doi.org/10.1002/14651858.CD010912.pub5) · [Evans 2012](https://doi.org/10.1016/j.amepre.2012.05.010)

Desk moves: [Dempsey 2016](https://pubmed.ncbi.nlm.nih.gov/27208318/) · [Homer 2021](https://pmc.ncbi.nlm.nih.gov/articles/PMC8247505) ·
[Gao 2024](https://doi.org/10.1111/sms.14628) · [Morishima 2016](https://pmc.ncbi.nlm.nih.gov/articles/PMC4967200) ·
[Hamilton 2022](https://doi.org/10.1016/j.isci.2022.104869) ·
[Jones 2024](https://pubmed.ncbi.nlm.nih.gov/38219373/) · [Andersen 2011](https://research.regionh.dk/da/publications/effectiveness-of-small-daily-amounts-of-progressive-resistance-tr/) ·
[Waongenngarm 2021](https://pubmed.ncbi.nlm.nih.gov/33906239/) · [Luger 2019 (Cochrane)](https://www.cochrane.org/CD012886/OCCHEALTH_work-breaks-preventing-musculoskeletal-symptoms-and-disorders-healthy-workers) ·
[Boukabache 2021](https://pubmed.ncbi.nlm.nih.gov/33188982/) · [Page 2012 (Cochrane)](https://pubmed.ncbi.nlm.nih.gov/22696387/)

Feedback: [Harkin 2016](https://doi.org/10.1037/bul0000025) · [Lally 2010](https://doi.org/10.1002/ejsp.674) ·
[Silverman & Barasch 2023](https://doi.org/10.1093/jcr/ucac029) · [Milkman 2021](https://doi.org/10.1038/s41586-021-04128-4) ·
[Kluger & DeNisi 1996](https://doi.org/10.1037/0033-2909.119.2.254) · [Scott & Nowlis 2013](https://doi.org/10.1086/670766) ·
[Tannenbaum 2015](https://doi.org/10.1037/a0039729) · [Witte & Allen 2000](https://doi.org/10.1177/109019810002700506) ·
[Peters, Ruiter & Kok 2013](https://doi.org/10.1080/17437199.2012.703527)

Water: [EFSA 2010](https://doi.org/10.2903/j.efsa.2010.1459) · [ESPEN 2022](https://doi.org/10.1016/j.clnu.2022.01.024) ·
[NICE CG174](https://www.nice.org.uk/guidance/cg174/chapter/recommendations) · [Yamada 2022](https://doi.org/10.1126/science.abm8668) ·
[Sawka 2007 (ACSM)](https://pubmed.ncbi.nlm.nih.gov/17277604/) · [NIOSH heat stress](https://www.cdc.gov/niosh/heat-stress/recommendations/index.html) ·
[Noakes 2001](https://pubmed.ncbi.nlm.nih.gov/11732457/) · [Perez-Gomez 2022](https://pmc.ncbi.nlm.nih.gov/articles/PMC9155218/) ·
[Hew-Butler 2015](https://pubmed.ncbi.nlm.nih.gov/26102445/) · [Wittbrodt 2018](https://pubmed.ncbi.nlm.nih.gov/29933347/) ·
[Armstrong 2012](https://pubmed.ncbi.nlm.nih.gov/22190027/) · [Ganio 2011](https://pubmed.ncbi.nlm.nih.gov/21736786/) ·
[Nguyen 2023](https://pubmed.ncbi.nlm.nih.gov/35941821/) · [Stout 2022](https://pubmed.ncbi.nlm.nih.gov/35283036/) ·
[Desai 2026 (PUSH)](https://pubmed.ncbi.nlm.nih.gov/41864748/) · [Killer 2014](https://pubmed.ncbi.nlm.nih.gov/24416202/) ·
[Maughan 2016](https://pubmed.ncbi.nlm.nih.gov/26702122/)

Focus sounds: [Söderlund, Sikström & Smart 2007](https://doi.org/10.1111/j.1469-7610.2007.01749.x) ·
[Söderlund et al. 2010](https://doi.org/10.1186/1744-9081-6-55) ·
[Helps et al. 2014](https://doi.org/10.1007/s10802-013-9751-8) ·
[Mehta, Zhu & Cheema 2012](https://doi.org/10.1086/665048) ·
[Braasch 2015](https://doi.org/10.1121/1.4933685)
