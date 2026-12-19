# 魔女こいにっき • Three orders

**Full spoilers.** Open MajoKoi-Atlas.html in a browser. It works offline without installing anything. The dropdown selects one legal schedule in the model. The first view combines the prologue, the main reading, and the conditional title interlude across menu returns. The replay view begins with the April map and presumes that the recall prompts have been unlocked.

The most revealing comparison is the first window. Search **4092** in Parallel passages, then select **Dragon** under Knowledge. In Chronology compare events 41 and 53. They are separate meetings. Each meeting has two accounts.

## 1 · What the program presents

Physical byte order is not the order of calls. A scene can be interrupted by another function, and an early return can bypass a large section of the file. The index uses one-based array positions in script.json. The first object is #1. The code locations are zero-based byte offsets in SCRIPT.SRC.

| Stage | Reconstructed behavior | Script evidence |
|---|---|---|
| Entry | A nonzero result from the title routine branches to the prologue. The prologue calls 20 marked functions, writes flags and returns to the title loop. | 0x3624–0x3654, 0x3A80–0x3B80 |
| April frame | A_1 through A_8 call their A_99 exchanges before their daily selection. A_9_01 precedes the ninth. | 0x368C–0x3908 |
| Map | The menu argument goes from 0 to 8. The label routine maps those values to April 13–21. | 0x2E64–0x30BC, 0x40F0–0x4334 |
| April 13, 15, 17, 19 | K = J_8, L = J_12, S = J_3, F = T_13. S requires R and F requires H. Cleared books drop out. | 0x3B8C–0x3ED8 |
| April 14, 16, 18 | R = PRO2_1, H = T_4, M = J_5. Each clears its own flag. | 0x3EDC–0x40EC |
| April 20 and 21 | P = PRO2_2, then D = J_6. The calls are fixed even though a selection interface is invoked. | 0x4294–0x431C |
| Cinderella | After each even date a separate T_1 installment calls scenes 01–06, 07–12, 13–19, or 20–30. There are title or submenu boundaries. | 0x3708, 0x379C, 0x3820, 0x38DC and 0x4338–0x4548 |
| Convergence | The normal sequence is A_9_02, J_2_01 and ED_1_01. ED_1 calls the first unnamed epilogue after #39510, then returns for #39511–39515. | 0x3918–0x3928, 0x473100, 0x48F9C4 |
| Title condition | ED_1 sets slot 242 to 1. The title routine checks a nonzero slot then compares a timer-like result with 60000. It can set bit 2. The main loop tests that bit to enter ED_2. ED_2 sets bit 2 of slot 250 and clears slot 242. The unit and exact live menu behavior are unverified. | 0x3930–0x3A30, 0x5A7DC–0x5A86C, 0x3654–0x3684 |
| Last reading | With the slot 250 gate enabled, selecting 思い出す sets one bit of slot 241, calls one ED_3 fragment and compares the new value to 15. Completion leads to ED_4, which calls X2. | data/recall.csv, 0x3A38, 0x4843A0, 0x48F9D4 |

**Counting assumptions.** The model starts a fresh map with local slots 500–506 clear. It follows one of the offered options, sets the corresponding flag, continues each day, and excludes skips, gallery replay, quitting, arbitrary saves and engine anomalies. The four slots K,L,S,F and three slots R,H,M give 144 unrestricted interleavings. Exactly 28 respect both prerequisites. They are diary schedules, not 28 endings. The menu algorithm assumes G and L style indirect operands refer to two indexed stores. They are descriptive names used for analysis.

**Local choices.** Two loops visit the available items and clear them. The reference traces expand the bodies in file order and list the option records once. They do not reproduce repeated menu redraws. Menu 1 returns to 0x105F2C after each of #5873–5893, #5894–5916, #5917–5959 and #5960–5987. Menu 3 returns to 0x174B74 after #10745–10750, #10751–10759 and #10760–10766. The local fork in T_1_27 chooses #21336–21352 or #21353–21384. It rejoins at 0x28E908. J_12_07 runs between #27732 and #27733 at 0x33D1FC. ED_1 and ED_4 use the local labels X1 and X2 for unmarked epilogue functions. These details explain why a step number differs from an individual line or a click.

### The order of the four memories

| Scene containing the option | Option ID | Fragment | Bit | Story position |
|---|---:|---|---:|---|
| PRO2_1_15 | 9471 | ED_3_02 | 2 | The bargain in the old kingdom |
| A_7_01 | 14048 | ED_3_04 | 8 | After the king reaches the first ending |
| J_6_01 | 34029 | ED_3_03 | 4 | The queen resists a shared ending with Nanno |
| J_6_13 | 37172 | ED_3_01 | 1 | A prior promise of permanence |

A full replay from zero accumulates **2 → 10 → 14 → 15**. The first three choices leave the mask incomplete. The fourth can divert the trace before J_6_14. The proposed story order of the hidden material is 01 → 02 → 03 → 04. The earlier position of the wish than the bargain is an interpretation. The presentation order 02 → 04 → 03 → 01 follows the dispatch model.

A starting mask of 13 lets the first handler complete it. Masks 5, 1 and 0, with all choices checked, instead complete at the second, third and fourth handlers. Those are hypothetical starting states. The A_7 branch jumps directly to 0x3A38 via the test at 0x3838. The other three use the inferred nonlocal transfer 0x90017 with label 265 resolving to 0x3A38, at 0x46D0, 0x4B38 and 0x4BF8. Neither save persistence nor every possible initial mask has been demonstrated in the running engine.

## 2 · When the depicted events belong

The chronological graph contains 64 event groups and 70 precedence links. A topological listing is one way to read it. Consecutive numbers alone impose no ordering. Links connect the central events of cards. A recap, embedded tale or projected future inside a cited range can belong elsewhere. In particular, the link between the church strand and the trio refers to the gathering, not to every moment of the church coda.

1. The royal relationship, exile and desert crisis provide the background to the diary. The king’s wish for a continuing tale and the queen’s request to become the reader offer different accounts of its origin.
2. The earlier 歌音 record concerns the founding of the school. Its modern discovery by Takumi and カノン is a later event. The two forest beginnings are related motifs.
3. The four Cinderella readings reconstruct young 南乃ありす. The marriage and unequal aging appear much later in ED_1. The school routine of the opening is reframed by the retrospective at #38999–39091.
4. A restart leads to the forest awakening. The earlier spring ends with the tower confrontation and the cost of sustaining 零. #14975–14978 and #34254–34264 support a gap of approximately one year. The side stories lack a reliable single calendar relative to each other.
5. The return with 崑崙 converges on the opening. The ward meeting is later. A_9_02 says that the text Nanno now reads was newly written. The meeting in J_2 belongs before the reading that reveals it.
6. The first ending, the abandoned or empty stage, and the later reading of the queen’s role form distinct layers. A fictional event can be recalled after its consequences have already been shown.

The graph refrains from forcing an exact year, a complete chronology for alternate diaries, or a definitive explanation of the ward tableau. At #39406–39409 Nanno herself hesitates over what came first. #39878–39884 states a plan, and #40055–40060 later attributes agency. Neither passage supplies a full causal mechanism.

## 3 · When participants can know something

The 118 entries record selected changes in access, testimony, belief, recognition and loss. They are keyed to source spans and proposed event IDs. Rows in the viewer follow the selected presentation. A flashback can therefore show an earlier state of knowledge later. The player can see a confession without Nanno being present. The role “Player” marks evidence on screen, never a guarantee that a real reader noticed it.

- **The two windows.** #4092–4107 repeats at #37428–37443 under Takumi’s framing. The hospital exchange #14927–14931 repeats at #29022–29026. #29021 explicitly separates the speaker from the dragon image Nanno perceives. #39288–39290 is her direct question and his confirmation.
- **Failure to remember versus recovered memory.** #14934–14936 reveals that Nanno recognizes her age. #14990–14992 explicitly denies full recovery. The statement of recovery appears at #38813–38818. Treat these as different propositions.
- **A name rewritten.** #27151–27158 and #27452 onward give the nickname. #39676–39684 provides 周防有朱. The explanation at #39700–39705 remains a hypothesis at that point. #39847–39855 later gives the queen’s request. #40097–40109 keeps the disagreement about agency visible.
- **Two kinds of forgetting.** The queen asks the king to forget her at #39820. Much later in story time, #39878–39884 proposes mutual forgetting between the king and Nanno. A single unqualified “Alice forgotten” flag would lose this distinction.
- **No automatic identity joins.** 南乃ありす, アリス and 周防有朱 share a reading. #39953–39979 and #40100–40104 oppose treating them as a single interchangeable agent. Likewise do not merge the remembered friends with the two present students identified at #39327–39342.

## Reproduction and file guide

The CSV files use UTF-8 with a BOM. All IDs refer to the original JSON, including repeated messages. No IDs were shifted. data/supplement.json retains five additional display calls from the earlier audit, including one unmatched 崑崙 line after #35568. Its exact visibility is unconfirmed. It has no JSON ID.

- data/scenes.csv covers 181 named markers and X1/X2. Two markers have no exported messages. Focus is an editorial guide, not a claim of one fixed narrator.
- data/records.csv indexes all 40,203 entries by source location. First and replay steps use KRLHSMFPD and the first local fork. The alternate column uses the second fork. Min/max cover the 28 first-pass patterns with the first fork. Blank values mean omitted or unannotated. The last two columns mark evidence ranges, not an interpretation of every sentence.
- data/first_trace.csv and data/reread_trace.csv give 182 and 162 spans respectively. The first includes the conditional title interlude. The second presumes unlocked prompts, a zero memory mask and four recall choices.
- data/schedules.csv, menu_states.csv, options.csv, dates.csv, recall.csv, recall_states.csv and replay_paths.csv document the model, menu addresses and hypothetical state transitions.
- data/chronology.csv and dependencies.csv contain the proposed partial order. data/knowledge.csv contains the disclosure ledger. IDs with leading zeros are labels.
- data/echoes.csv lists 89 cross-family matches of at least three exact consecutive messages and 25 combined characters, ignoring speaker names. Common trigrams occurring more than ten times are excluded. The list is heuristic and a match need not be the same incident.
- data/check.json includes the four source hashes, totals and two unresolved transfers through variables. No live engine validation was performed.

Run from this folder with Python 3.10+ and Lean 4.19.0. No external Python packages or mathlib are needed.

```powershell
python verify.py "C:\path\to\majokoi.zip"
lean -DwarningAsError=true Orders.lean
lean -DwarningAsError=true Recall.lean
```

The ZIP argument is optional. With it, the Python verifier checks the supplied bytes, every message, marker references, echoes, date dispatch and recall evidence. Orders.lean checks the schedule enumeration, prerequisites, memory order, 17 anchor positions per reference pattern, and forward edges on the proposed chronology. Recall.lean proves the four-bit invariant for arbitrary finite histories from zero. Raw-code interpretation, external trace generation, plot interpretations and the truth of testimony remain outside Lean. The checks do not establish the entire novel’s logical consistency.

The Softpal operand conventions follow the [VNTranslationTools source](https://github.com/arcusmaximus/VNTranslationTools/tree/main/VNTextPatch.Shared/Scripts/Softpal). The scene, passage and event evidence comes from the supplied majokoi.zip.
