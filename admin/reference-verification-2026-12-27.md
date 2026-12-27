# Reference verification — 2026-12-27

Scope: every entry in `manuscript/sections/07-references.md` as it stood after the 2026-10-02 audit (28 entries), re-checked against a primary index on 2026-12-27. This pass resolves the reference-identity flags left by `admin/reference-verification-2026-10-02.md`. It does not touch analysis numbers, tables or figures, and it does not resolve the normalization or Google Trends provenance flags.

Result: 28 old entries → 24 new entries. 17 verified and kept, 7 replaced, 4 removed. No commit or push.

## Method

- Journal articles: record retrieved from PubMed (E-utilities `efetch` for authors, title, journal, year, DOI and abstract; `esummary` for volume, issue and pages) and from Crossref (`api.crossref.org/works/<DOI>`). An entry counts as verified only when authors, title, journal, year, volume/pages and DOI/PMID all match a retrieved record.
- Reports, books and web sources: the publisher page or an open catalog record was fetched. Where a page could not be fetched, that is stated.
- Replacements: the abstract (or the full text, where noted) was read and the citing sentence was rewritten to what the source states.
- Nothing here relies on recall. A source that could not be retrieved was not kept.

Limits of this pass: for verified entries, "verified" refers to the identity of the reference. Whether the citing sentence is supported was re-checked only where noted in the "Claim" column. Existing `[REF?]` / `[CHECK?]` notes about claims attached to references 1, 3, 6, 14 and 18 were left in place.

## Table

Status key: **verified** = identity matches a retrieved record; **replaced** = old entry dropped and a real, retrieved source substituted; **removed** = entry and its in-text citation deleted.

| New # | Old # | Status | Verified against | Entry / claim |
|---|---|---|---|---|
| 1 | 1 | verified | ISAPS page "Global Survey 2024: Full Report and Press Releases" (release dated 2025-06-19), https://www.isaps.org/discover/about-isaps/global-statistics/global-survey-2024-full-report-and-press-releases/ | Report identity confirmed. The page lists skin tightening fourth among non-surgical procedures. The 1.24 million / +38.9% figures were not re-read in the PDF in this pass (they were read on p. 10 in the October audit). The South Korea per-capita claim (13.5 per 1,000) and the "women 45+ core demographic" claim remain flagged in the text. |
| 2 | 2 | **replaced** | PMID 40432360; doi:10.5021/ad.24.167 | See Replacements. |
| 3 | 3 | verified | PMID 24054759; doi:10.1016/j.jaad.2013.06.045 | J Am Acad Dermatol 2013;69(6):965-971. Identity matches. Claim flag retained: a 24-subject décolletage study does not establish a 45+ lifting demographic. |
| — | 4 | **removed** | Not retrievable: the ASDS consumer-survey page redirects to a member login; the October audit found no 2024 edition | See Removed. |
| 4 | 5 | **replaced** | PMID 37457443; PMCID PMC10339083; doi:10.1093/asjof/ojad061 | See Replacements. |
| 5 | 6 | **replaced** | PMID 37963100; doi:10.1093/asj/sjad347 | See Replacements. |
| 6 | 7 | verified | Open Library record for ISBN 9780743222099 (Free Press, 5th edition, 2003-08-16) | The publisher page returned HTTP 403; the catalog record matches. Claim flag retained (a framework, not evidence). |
| 7 | 8 | verified | PMID 19329408; doi:10.2196/jmir.1157 | J Med Internet Res 2009;11(1):e11. |
| 8 | 9 | verified | PMID 21521589; doi:10.1016/j.amepre.2011.02.006 | Am J Prev Med 2011;40(5 Suppl 2):S154-S158. |
| 9 | 11 | **replaced** | PMID 31574152; doi:10.1093/asj/sjz264 | See Replacements. |
| 10 | 12 | **replaced** | PMID 30304356; doi:10.1093/asj/sjy267 | See Replacements. |
| 11 | 10 | verified | PMID 29218476; doi:10.1007/s00266-017-1019-4 | Aesthetic Plast Surg 2018;42(2):598-602. Identity matches. Citing sentence corrected: the paper covers lip fillers, a celebrity death and rhinoplasty seasonality, not botulinum toxin. |
| 12 | 13 | verified | PMID 33162279; doi:10.1016/j.arth.2020.10.024 | J Arthroplasty 2021;36(4):1224-1231. Identity matches. Citing sentence corrected: the paper analyzes Google "frequently asked questions" for arthroplasty, not Google Trends. |
| 13 | 14 | verified | PMID 30401664; doi:10.2196/jmir.9366 | J Med Internet Res 2018;20(11):e270. |
| 14 | 15 | verified | https://developers.naver.com/docs/serviceapi/datalab/search/search.md fetched 2026-12-27 (HTTP 200) | Age codes 1–11 (3 = 19–24, 4 = 25–29, 5 = 30–34, … 11 = 60+) and `ratio` defined as relative to the largest value = 100 in the result. The "no other platform" claim remains flagged. |
| 15 | 16 | **replaced** | https://www.asiae.co.kr/en/article/2026010410205601139 fetched 2026-12-27 | See Replacements. |
| 16 | 17 | verified | PMID 39311496; doi:10.2196/52977 | JMIR Form Res 2024;8:e52977; authors Baek K, Jeong J, Kim HW, Shin DH, Kim J, Lee GH, Cho JW. The bibliography note from October is removed because the entry now matches. |
| 17 | 18 | verified | PMID 17938396; doi:10.7326/0003-4819-147-8-200710160-00010 | Ann Intern Med 2007;147(8):573-577. |
| 18 | 19 | verified (identity only) | Statistics Korea release "장래인구추계: 2020~2070년", 2021-12-09, https://mods.go.kr/board.es?mid=a10301020600&bid=207&act=view&list_no=415453 | The release page gives 15.7% (2020) and 46.4% (2070) for age 65+. The manuscript's 13.2% (2016) and 21.2% (2025) were **not** found there. Flag retained in the text and the bibliography. |
| 19 | 20 | **replaced** | PMID 41346928; PMCID PMC12674162; doi:10.1097/GOX.0000000000007335 | See Replacements. |
| — | 21 | **removed** | PubMed search for Dayan + Humphrey and for an Aesthet Surg J 2023 radiofrequency overview returned no such article | See Removed. |
| 20 | 22 | verified | PMID 33937497; doi:10.1016/j.ijwd.2021.01.012 | Int J Womens Dermatol 2021;7(2):213-216. |
| 21 | 23 | verified | PMID 32766923; doi:10.1007/s00266-020-01903-y | Aesthetic Plast Surg 2020;44(4):1378-1380. This is the October substitution for an invalid 2022 "Aesthet Surg J" entry. Identity matches; the citing sentence was narrowed (see Claims changed). |
| — | 24 | **removed** | NIA post "2024년 인터넷이용실태조사 최종보고서", 2025-03-31, https://www.nia.or.kr/site/nia_kor/ex/bbs/View.do?bcIdx=27869&cbIdx=99870&parentSeq=27869 | The report is real. See Removed. |
| — | 25 | **removed** | Not retrievable | See Removed. |
| 22 | 26 | **replaced** | https://www.ddaily.co.kr/page/view/2024091909340549146 fetched 2026-12-27 | See Replacements. |
| 23 | 27 | verified | PMID 30500150; publisher page https://jddonline.com/articles/using-google-to-trend-patient-interest-in-botulinum-toxin-and-hyaluronic-acid-fillers-S1545961618P1245X | J Drugs Dermatol 2018;17(11):1245-1246. The publisher text reports Spearman 0.959 (same year) for botulinum toxin. PubMed lists the authors without middle initials. |
| 24 | 28 | verified | PMID 25337815; doi:10.1371/journal.pone.0109583 | PLoS One 2014;9(10):e109583. Citing sentence corrected to the abstract's wording. |

## Replacements

### Old 2 → new 2

- Old: Kim HJ, Park JH. Non-surgical facial rejuvenation in Korea: current trends and devices. *Arch Aesthetic Plast Surg*. 2023;29(1):1-8. (No such article; those pages hold an unrelated paper.)
- New: Oh S, Kim YH, Kim BR, et al. Real-world clinical practice on skin rejuvenation among Korean board-certified dermatologists: survey-based results. *Ann Dermatol*. 2025;37(3):123-130. doi:10.5021/ad.24.167.
- Supports: among 13 experienced Korean board-certified dermatologists surveyed, HIFU and RF were the most employed energy-based devices for skin rejuvenation (abstract).
- Does not support: device brand names, "domestically developed" origin, "widespread adoption", or market size. Those words were deleted. InMode is not a Korean-developed device, so the old wording was also factually wrong.

### Old 5 → new 4

- Old: Keaney T. Emerging trends in nonsurgical aesthetics: the rise of prejuvenation. *J Drugs Dermatol*. 2018;17(9):980-986. (No such article.)
- New: Haykal D, Nahai F, Cartier H. Prejuvenation: the global new anti-aging trend. *Aesthet Surg J Open Forum*. 2023;5:ojad061. doi:10.1093/asjof/ojad061.
- Supports: a letter (full text read in PMC) describing prejuvenation as preventive treatment sought by Generation Z, driven by social media. It is opinion, not measured uptake.

### Old 6 → new 5

- Old: Gupta V, Kede MPV, Fabi SG. Global prejuvenation: a narrative review of the current landscape. *Dermatol Surg*. 2023;49(Suppl 2):S44-S50. (No such article.)
- New: Rothchild E, Jung G, Wang F, Ricci JA. Prejuvenation: what social media tells us about the rising trend. *Aesthet Surg J*. 2024;44(4):436-443. doi:10.1093/asj/sjad347.
- Supports: the abstract calls prejuvenation "a practice gaining enormous popularity among younger adults"; the study itself analyzes TikTok content, not patient numbers.

### Old 11 → new 9

- Old: Kang GW, Son H, Butterworth M. Google trends analysis of dermal filler: a 5-year study. *J Cosmet Dermatol*. 2022;21(12):6867-6873. (No such article.)
- New: Tijerina JD, Morrison SD, Nolan IT, Parham MJ, Nazerali R. Predicting public interest in nonsurgical cosmetic procedures using Google Trends. *Aesthet Surg J*. 2020;40(11):1253-1262. doi:10.1093/asj/sjz264.
- Supports: Google Trends search volume for Botox injections and soft tissue fillers (among six non-surgical categories), 2004–2019 (abstract).

### Old 12 → new 10

- Old: Ramanadham SR, Mapula S, Costa CR, et al. Using big data (Google Trends) to assess public interest in cosmetic surgery procedures. *Aesthet Surg J*. 2020;40(4):NP165-NP170. (No such article.)
- New: Tijerina JD, Morrison SD, Nolan IT, Vail DG, Nazerali R, Lee GK. Google Trends as a tool for evaluating public interest in facial cosmetic procedures. *Aesthet Surg J*. 2019;39(8):908-918. doi:10.1093/asj/sjy267.
- Supports: Google Trends data for blepharoplasty and ten other facial cosmetic procedures, 2004–2017 (abstract).

### Old 16 → new 15

- Old: StatCounter. Search engine market share Republic of Korea. Accessed January 2026. https://gs.statcounter.com/search-engine-market-share/all/south-korea
- Why replaced: the source is real but contradicts the sentence it was cited for. The StatCounter monthly series for the Republic of Korea, downloaded 2026-12-27, gives Naver 38.2%–51.6% in 2025 (mean of the 12 months about 45.6%), 36.4% in November 2026, and below Google in most months of 2016–2024. It does not show 63%.
- New: Noh K. Naver achieves 63% search market share, dominates as top search engine over Google. *The Asia Business Daily*. 2026 Jan 4. https://www.asiae.co.kr/en/article/2026010410205601139
- Supports: "Naver's average domestic search market share in 2025 was 62.86%" (2024: 58.14%; Google 2025: 29.55%), attributed to the market research firm InternetTrend.
- Caveat: this is news coverage. InternetTrend's own dashboard was not fetched. The two measurement services disagree widely; a note in the Introduction asks the owner to decide whether to disclose that.

### Old 20 → new 19

- Old: Ko HJ, Kim TG, Kim MK. Thread lifting: a minimally invasive surgical technique. *J Cosmet Dermatol*. 2022;21(10):4426-4433. (No such article.)
- New: Tamura T, Okumura K, Funakoshi Y, Teranishi H. Multicenter review of more than 110,000 facial thread lifting cases from a cosmetic surgery group. *Plast Reconstr Surg Glob Open*. 2025;13(12):e7335. doi:10.1097/GOX.0000000000007335.
- Supports: across more than 100 clinics of one Japanese group, 2020–2024, thread-lifting volume and median patient age both increased, "with procedural patterns shifting toward an older demographic" (abstract).
- Does not support: any statement about Korea, social media promotion, or early adoption by young consumers. Those words were deleted.

### Old 26 → new 22

- Old: WiseApp. App usage time ranking by age group in South Korea. WiseApp Insight Report; August 2024. (Original report not retrievable.)
- New: Wang J. YouTube was the app Koreans used longest in August; heaviest use among those in their 20s [Korean]. *Digital Daily*. 2024 Sep 19. https://www.ddaily.co.kr/page/view/2024091909340549146 (Korean headline: "8월 한국인이 가장 오래 사용한 앱은 유튜브…20대 가장 오래 사용". The English title in the bibliography is a translation.)
- Supports: WiseApp·Retail·Goods data for August 2024, total app usage time, Android and iOS. Naver ranked 7th under 20, 5th in the 20s, 4th in the 30s, and 3rd in the 40s, 50s and 60+. The Google app appears in no age group's top 10.
- Caveat: secondary coverage, read through a fetch tool's summary of the page. The rankings agree with what the October audit read independently in a Hankyung article on the same data. The WiseApp page itself (`wiseapp.co.kr/insight/detail/609`) returned no content.

## Removed

| Old # | Entry | Why | What happened to the sentence |
|---|---|---|---|
| 4 | American Society for Dermatologic Surgery. ASDS Consumer Survey on Cosmetic Dermatologic Procedures. ASDS; 2024. | No 2024 edition could be retrieved, and a consumer survey would not support "practitioners and industry observers have proposed competing narratives". | Citation dropped. The sentence stays as a topic sentence; the two narratives are cited in the sentences that follow. |
| 21 | Dayan SH, Humphrey S, Jones DH, et al. Overview of the aesthetic use of radiofrequency devices. *Aesthet Surg J*. 2023;43(Suppl 2):S1-S10. | No such article in PubMed. The nearest real paper (Delgado AR, Chapas A. *J Cosmet Dermatol*. 2022;21 Suppl 1:S1-S10, PMID 36459080) is a technical overview and says nothing about InMode's marketing or age reach. | Citation dropped; "broad-spectrum marketing" deleted; the remainder is marked as untestable speculation. |
| 24 | National Information Society Agency. 2024 Internet Usage Survey: final report [Korean]. 2025 Mar 31. | The report exists, but its contents were not read, and nothing retrieved shows that it documents age-specific migration from Naver to other platforms. | Citation dropped with old 25; sentence softened (see below). The owner can restore this entry with a table and page reference if the report does contain the data. |
| 25 | Wiseapp. Search engine app usage statistics by age group in South Korea. Wiseapp Report; 2024. | Not retrievable under this or any similar title. | Citation dropped; sentence softened. |

## Claims changed

1. **Introduction, paragraph 1 (Korean devices).** Was: South Korea "has been at the forefront of this expansion, with multiple domestically developed devices (Shurink, InMode, Oligio) achieving widespread adoption alongside international brands (Ultherapy, Thermage)". Now: "South Korea is a major market for aesthetic procedures; in a survey of Korean board-certified dermatologists, HIFU and RF were the most commonly employed energy-based devices for skin rejuvenation [2]." "Major market" is still not supported by a citation.
2. **Introduction, paragraph 2 (competing narratives).** Citation [4] removed; wording unchanged.
3. **Introduction, paragraph 2 (prejuvenation).** "younger consumers in their late 20s and 30s are increasingly entering the market" → "younger adults are increasingly seeking preventive aesthetic treatments". The sources speak of Generation Z and "younger adults", not of the late 20s and 30s.
4. **Introduction, paragraph 3 (Google Trends examples).** Was: "botulinum toxin [10], dermal fillers [11], blepharoplasty [12], and other procedures [13]". Now: "botulinum toxin and soft tissue fillers [9], blepharoplasty and other facial cosmetic procedures [10], and celebrity-related and seasonal interest in fillers and rhinoplasty [11]; related Google search analytics have characterized patient questions about other procedures, such as total joint arthroplasty [12]."
5. **Introduction, paragraph 4 (market share).** "approximately 63% market share as of 2025" → "approximately 63% average search market share in 2025, as measured by InternetTrend". The number is unchanged; its source changed.
6. **Discussion, thread lifting.** Was: "consistent with its early positioning as a trend-driven, social media–promoted procedure among younger consumers that subsequently diffused to the traditional demographic [20]". Now: a separate sentence reporting that the median age of thread-lifting patients in a Japanese clinic group rose between 2020 and 2024 [19]. The social-media / early-positioning claim is deleted; no source was found for it.
7. **Discussion, InMode.** "InMode's recent market entry and broad-spectrum marketing may have simultaneously reached all age groups [21]" → "InMode's more recent market entry may have reached all age groups simultaneously, a possibility that these data cannot test."
8. **Discussion, "Zoom face".** "which may have disproportionately motivated older adults to seek lifting procedures [22,23]" → the phenomenon is described as reported by dermatologists [20] and accompanied by renewed search interest in facial plastic surgery [21], "although neither source indicates whether older adults were disproportionately affected."
9. **Discussion, platform migration.** "During 2018 to 2025, younger Korean internet users increasingly migrated … [24,25]" → "During the study period, younger Korean internet users may have shifted … to a greater extent than older users." (no citation). The app-ranking sentence now gives the August 2024 ranks as reported (5th in the 20s, 4th in the 30s, 3rd from the 40s up) [22]; the claim that Google is in the top 5 for young users is deleted because the data contradict it. The paragraph still names platform migration as the most important alternative explanation, and the attrition sensitivity analysis is untouched.
10. **Discussion, limitations (search–procedure correlation).** "[10,27]" → "[23]" (Motosko only; Ward does not report this correlation). The Nuti sentence now reads "among Google Trends surveillance studies that used correlation, 80% reported correlation statistics of 0.70 or higher [24]", which is what the abstract says.
11. **Discussion, limitations (Naver and clinics).** "Naver search behavior directly feeds the clinic-patient acquisition pathway in Korea [16]" → "Naver is the most widely used search engine in Korea [15]". No source supports the acquisition-pathway claim.

`[REF?]` notes that described a reference-identity problem now resolved were deleted or shortened. Notes on other matters were left as they were.

## Not resolved

- **Reference 18 (Statistics Korea).** The 13.2% (2016) and 21.2% (2025) shares of the population aged 65+ are not on the cited release page. They may come from a different series (for example resident-registration statistics). The sentence and its flag are unchanged.
- **Reference 1 (ISAPS).** The per-capita ranking of South Korea (13.5 per 1,000) and the "women aged 45 years and older represent the core clinical demographic" statement were not re-checked; the October audit found neither in the report. Flags unchanged.
- **Reference 3 (Fabi).** Still cited for "traditionally sought by patients aged 45 years and older"; the study does not show that. Flag unchanged. No replacement was sought in this pass.
- **Reference 15 (market share).** News coverage of InternetTrend, not InternetTrend itself. StatCounter disagrees substantially (see above). Calling Naver "the dominant search engine" depends on which measure is used.
- **Reference 22 (app rankings).** Secondary coverage; the WiseApp original was not retrievable.
- **Platform migration.** No retrievable source quantifies age-specific migration away from Naver over 2018–2025. An Opensurvey report ("AI 검색 트렌드 리포트 2026 상반기", published 2026-01-26) may hold age-specific main-search-service shares, but the age breakdown was not on the pages fetched, so it was not cited.
- **Alternative for reference 21.** Thawanyarat K, et al. The Zoom effect: a Google Trends analysis. *Aesthet Surg J*. 2022;42(1):NP76-NP82 (PMID 34581762) is probably the paper the original invalid "Dhanda 2022 ASJ" entry was conflated with, and it addresses video conferencing directly. It was verified but not inserted, because the October substitution (Dhanda 2020) is a real paper and was left in place.
- `CLAUDE.md` "Status" still describes the October flag state and reference numbers; it was not edited.

## Build

`make manuscript` was run after the edits and exited 0 ("build/draft.md rebuilt"). None of the removed or replaced entries remain in `build/draft.md`. In-text citations run 1–24 in order of first citation. `build/` was not edited by hand. `make verify` and `make analyze` were not run.
