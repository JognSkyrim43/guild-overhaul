# College of Winterhold: adult overhaul ideas (OStim VN)

High-level concepts only. Adult, 18+. Built for OStim VN features: affection, flags, versions per pairing, creatures, transforms, furniture, climax control, toys/strapon, expressions, quest starts.

---

## 1. Research notes

### Lore hooks worth using (vanilla, mostly underused)
- **The Great Collapse (4E 122)**: Winterhold fell into the sea; the town blames the College. Jarl Korir hates mages, Kraldar is sympathetic. A ready-made town vs. College tension that vanilla barely uses.
- **The Eye of Magnus**: found in Saarthal, studied by Tolfdir, taken by Ancano. In vanilla the **magical anomalies** roam the courtyard and town during the finale. Their source and what they *feel* like is never explored.
- **Psijic Order (Quaranir)**: stops time to show visions; claims the College is a nexus of magical consequences. One-off in vanilla.
- **Savos Aren**: hides his part in the failed **Labyrinthian expedition** (Hadring, Atmah, Elvali Veren, Girduin, Takes-in-Light). Their ghosts appear only during *The Staff of Magnus*.
- **Mirabelle Ervine**: Master Wizard, runs the practical side of the College, dies in the finale. A **vacant Master Wizard seat** follows, and vanilla never fills it. The "Arch-Mage has nothing to do" complaint is a known gap.
- **Ancano**: Thalmor adviser who watches everyone. A good source of spying and blackmail.
- **Faculty and their unused depth**:
  - Tolfdir is absent-minded and kind, and fixed on the Eye.
  - Faralda tests applicants at the bridge.
  - Colette Marence is bitter that nobody takes Restoration seriously, a vanilla running joke.
  - Phinis Gestor teaches Conjuration and the Atronach Forge.
  - Drevis Neloren teaches Illusion and has invisibility gags.
  - Sergius Turrianus is the enchanter.
  - Urag gro-Shub guards the Arcanaeum and his rare-book requests.
  - Enthir is a Bosmer fence and black-marketeer.
  - Arniel Gane is obsessed with the Dwemer and vanishes into another plane in *Arniel's Endeavor*.
- **Apprentices**:
  - J'zargo is a rival who tests risky scrolls.
  - Onmund is a Nord mage ashamed of being a mage among Nords, and has the amulet he gave to Enthir.
  - Brelyna Maryon is of House **Telvanni** and casts misfiring practice spells on the player.
  - Nirya is an Altmer gossip who looks down on the other apprentices.
- **Cut content**:
  - Nirya was meant to guard the entrance and give an entry test **you could fail** (UESP, unused First Lessons stages).
  - Some of her unused script still fires if you enter through the Midden.
  - The Cutting Room Floor restores a cut Mirabelle exchange.
- **The Midden**:
  - The **Atronach Forge** and its recipes.
  - **Velehk Sain**, a bound spectral pirate in the Midden Dark who bargains for release.
  - Frost trolls and the general "basement where the College hides things" feel.
- **Nelacar** at the Frozen Hearth: banished from the College after researching souls with Malyn Varen (*The Black Star*). A disgraced soul-scholar living next door.
- **Septimus Signus**: north of Winterhold, Hermaeus Mora's servant who trades in forbidden knowledge.
- **Books to mine**:
  - *Notes on Racial Phylogeny* explicitly discusses which races can interbreed.
  - *Feyfolken* is about an enchanted item that possesses its user.
  - *The Doors of Oblivion*, *Shalidor's Insights*, *Arcana Restored*.
  - Telvanni lore on **flesh-sculpting** (Morrowind wizards reshaping bodies).
- **Winterhold town**:
  - Birna's Oddments.
  - Ranmir, the drunk at the Frozen Hearth mourning his lost love.
  - Dagur and Haran, who run the inn.
  - The Jarl's longhouse.

### Market check (what already exists, so the ideas avoid it)
- **College of Winterhold Quest Expansion** (JaySerpa, voiced; Nexus id not verified) adds 7 SFW apprentice lessons, one per school. A separate lessons mod adds Faralda, Phinis, Tolfdir, Drevis and Colette lessons. Classes exist, but **none are erotic and none use grades or favour**.
- **Immersive College of Winterhold**, **At Your Own Pace**, **Interesting NPCs** and the various College overhauls (Nexus 20514, 65676, 11915, 4984, 36849) change architecture, student NPCs and pacing, not adult content.
- **Brelyna Maryon Dialogue Expansion** (154 lines) is SFW companion depth.
- **Amorous Adventures** (SexLab/OStim, has a "clean" version) uses the "talk, quest, sex" pattern across many vanilla NPCs. A Nexus quest guide lists a **Mirabelle** quest in it. So the plain "romance a College NPC" angle is **taken**.
- **LoversLab-style adult mods**, from general knowledge, not verified here:
  - Succubus mods (sex as an energy *drain*).
  - Body or hormone transform mods (passive, global).
  - Tentacle and parasite mods.
  - Slavery and debt frameworks (Sanguine's Debauchery style).
  - Devious Devices (restraints).
- **Odin / Apocalypse / Mysticism** are spell packs with no story.
- **Gap found**: no mod (that turned up) makes **sex itself a College discipline** with its own mechanics, politics and endgame. Magic-as-desire is the open lane. Avoid: drain-succubus, debt-slavery, plain romance quests.

Sources:
- [CoW Quest Expansion (likely page, unverified)](https://www.nexusmods.com/skyrimspecialedition/mods/18731)
- [UESP Nirya (unused test)](https://en.uesp.net/wiki/Skyrim:Nirya)
- [UESP First Lessons](https://en.uesp.net/wiki/Skyrim:First_Lessons)
- [College overhauls](https://www.nexusmods.com/skyrimspecialedition/mods/20514)
- [College overhauls](https://www.nexusmods.com/skyrimspecialedition/mods/11915)
- [Amorous Adventures (tvtropes)](https://tvtropes.org/pmwiki/pmwiki.php/Videogame/AmorousAdventures)
- [PC Gamer on the scene](https://www.pcgamer.com/uk/skyrim-sex-mods)

---

## 2. Concepts

Scale key: **[BIG]** questline · **[MED]** quest · **[SYS]** small, repeatable or systemic.

### 1. Practicals [SYS] (the spine's base layer)
**Hook:** Every school has a *practical exam*, and the College's practicals are not on the official syllabus.
- **Premise:** Each master runs a private "applied" class after hours. Passing earns credit toward that school's master ritual and a better standing with the teacher. Failing gets you remedial work, which is often the better outcome.
- **Mechanic:** a weekly lesson per school, with a grade flag (fail / pass / distinction) and teacher affection. The grade comes from player choices plus a skill check on that school. Each school has its own scene "language":
  - **Destruction, Faralda**: temperature and sensation play. Frost, flame and shock are a dial the player picks, and each picks a scene version.
  - **Illusion, Drevis**: Calm, Fury and Fear modulate the partner's mood (expressions). The invisibility lesson is exhibitionism in the Hall of the Elements while students walk past.
  - **Conjuration, Phinis**: bound weapons become **bound toys** (the strapon/toy feature, glowing spectral).
  - **Alteration, Tolfdir**: Paralysis and Transmute. Restraint scenes, then small body transforms.
  - **Restoration, Colette**: an endurance exam. Stamina wards and healing between rounds, and climax control sets the target ("hold three rounds").
  - **Enchanting, Sergius**: enchant a toy and test it.
- **Spicy angle:** teacher/student power dynamics, grading as foreplay, and remedial "detention" versions that are rougher than the pass version.
- **Who:** the six masters, with apprentices as classmates or demonstration partners.
- **Arc:**
  1. Enrol (Mirabelle's "supplementary syllabus").
  2. First lesson per school.
  3. Midterm (two teachers in one exam).
  4. Final (the master ritual unlocks).
- **Twist:** Colette's Restoration class, the joke of the faculty, turns out to be the hardest exam and the one the others secretly sit in on.
- **Originality:** the lesson structure echoes CoW Quest Expansion, but that mod is SFW, has no grades and no repeat play. This version uses school-specific mechanics.

### 2. The Midden Society [SYS]
**Hook:** The apprentices hold duels in the Midden after dark, and the loser submits.
- **Premise:** J'zargo, Onmund, Brelyna and Nirya run an illicit duelling club. Wagers are paid in bed: whoever wins the duel takes the lead in the scene.
- **Mechanic:** a short spell duel (ward vs. bolt timing, or "first to break the ward"). The result **picks the scene version** (player dom or player sub) and moves the club's standings. Rivalry flags carry over: beat J'zargo three times and he starts *wanting* to lose.
- **Spicy angle:** switch dynamics, rivals-to-lovers, bratty stakes. Nirya cheats with Illusion, so her loss scene is punishment-flavoured.
- **Who:** the four apprentices. Velehk Sain's ghost watches.
- **Arc:**
  1. Get invited, or crawl in through the Midden, which reuses Nirya's cut "gatekeeper" role: she tests you.
  2. Climb the ladder.
  3. A 2v2 night.
  4. Challenge the club's hidden champion.
- **Twist:** the club's patron is **Velehk Sain**. The duels' spent magicka feeds his binding, and the champion fight is to free or re-bind him. That choice can open a ghost-lover version.

### 3. The Resonance Thesis [BIG]
**Hook:** Tolfdir proves the Eye of Magnus answers to the rhythm of living bodies.
- **Premise:** The anomalies around the Eye spike when people nearby are aroused. Tolfdir, mortified but scientific, needs a "resonance pair" to channel the Eye's magicka without it tearing the College open.
- **Mechanic:** **climax control as a channeling minigame.** Holding off builds resonance and timing the release discharges it into a ward or ritual. Release too early and an anomaly spawns (combat). Hold too long and the Eye "takes" it, a transform or a stray effect. Different partners have different resonance profiles, set by flags and versions per pairing.
- **Spicy angle:**
  - edging and orgasm denial as the actual mechanic
  - scenes performed *for* the Eye, with observers taking notes
  - tantric, ritual exhibition
- **Who:** Tolfdir (sweetly awkward observer and later participant), Mirabelle, Ancano (who wants the data), Arniel.
- **Arc:**
  1. The anomaly incident.
  2. Tolfdir's hypothesis.
  3. Calibration sessions with several partners.
  4. Ancano steals the notes.
  5. A live ritual during the Eye crisis that replaces or extends vanilla *The Eye of Magnus*.
- **Twist:** Arniel Gane's "vanishing" was resonance too. He tried it alone and shunted himself out of phase. The final ritual can pull him back, mid-act.
- **Originality and lore:** this differs from succubus mods because nothing is drained. It is cooperative timing with a partner. Lore bend: the Eye responding to arousal is invented.

### 4. The Long Night [BIG] (finale candidate)
**Hook:** The College lives the same night over and over, and only you remember.
- **Premise:** Quaranir's time magic snaps the night before the Collapse anniversary into a loop. At dawn something breaks, and each loop resets everyone but you.
- **Mechanic:**
  - Loop-persistent **knowledge flags**: what you learned last loop unlocks dialogue now ("I know you've wanted Faralda since your first lesson").
  - Each loop you can spend the night with one person, and that choice reveals a piece of the mystery.
  - Versions per pairing carry the loop count ("third time tonight, though she doesn't know").
  - Affection resets but knowledge doesn't. This flips normal romance pacing.
- **Spicy angle:**
  - seducing someone with perfect knowledge of what they like
  - "you've done this before" confidence
  - near-endless variety, plus a final loop where everyone remembers
- **Who:** the whole faculty and apprentices, Quaranir, and the Psijic "observer" who is attracted to the anomaly that is you.
- **Arc:**
  1. Wake into the loop.
  2. Learn the rules.
  3. Map the night (who is where and why).
  4. Find the cause (Eye resonance, see #3).
  5. The final loop, where remembering is shared.
- **Twist:** the loop isn't a trap. Someone on the faculty made it to keep reliving one night with someone they lost. Candidates are Savos (the expedition) or Colette. The player chooses whether to let them keep it.
- **Lore bend:** Psijic time-stopping stretched into a time loop.

### 5. Petite Mort [MED + economy]
**Hook:** The shudder of a climax is a soul fragment small enough to trap.
- **Premise:** Enthir is selling "petty" soul gems that glow pink, filled with captured orgasms. Sergius discovers they enchant better than they should, with charm, warmth and stamina effects. The method traces back to Nelacar's banned research.
- **Mechanic:**
  - Hold a soul gem during a scene. The **partner's** climax fills it, and climax control sets the gem grade (denied longer, bigger gem).
  - Sell the gems to Enthir or enchant with them at Sergius's.
  - It is a repeatable loop with real value, and gem quality varies per partner (a flag ledger).
- **Spicy angle:**
  - "harvest" framing
  - edging partners for a grand soul
  - the gem as a toy that remembers its source (re-feel it during later scenes)
- **Who:** Enthir, Sergius, Nelacar, Birna (buys them cheap and wants a supplier).
- **Arc:**
  1. Enthir's odd gems.
  2. Sergius's test.
  3. Learn the trick from Nelacar.
  4. Build a supply.
  5. One gem holds something that talks.
- **Twist:** a black-market "grand" gem holds a fragment of **Malyn Varen**'s soul (*The Black Star*). It wants a body and offers to possess yours for a scene. That becomes a possession or bodyswap version.
- **Lore bend:** a "climax soul" is invented. Petty souls are canon.

### 6. Flesh-Sculpting [MED]
**Hook:** Brelyna is House Telvanni, and Telvanni don't practise on dummies.
- **Premise:** Brelyna's mother writes that she won't be taken seriously at home until she masters flesh-sculpting. Brelyna's misfiring practice spells now reshape bodies, and you volunteer.
- **Mechanic:**
  - **Transforms**: each session rolls an outcome (Telvanni-style horns, beast form, size changes, a sculpted strapon/futa effect, Khajiit or Argonian features).
  - The player can ask her to "keep" or undo each one.
  - Skill flags make her outcomes more accurate over time. Early sessions are chaotic, later ones are made to order.
- **Spicy angle:**
  - body-modification kink
  - the sculptor and the sculpted
  - Brelyna is shy and studious until she's working, then clinical and bossy
  - she sculpts herself to match your request
- **Who:** Brelyna, J'zargo (jealous and wants a session), Onmund, and Tolfdir as Alteration consultant.
- **Arc:**
  1. Mother's letter.
  2. First (failed) sculpt.
  3. Sourcing reagents (void salts, Midden fungi).
  4. A Telvanni envoy arrives.
  5. Her thesis demonstration.
- **Twist:** the envoy is there to collect **the experiment**, meaning you. Hand yourself over (a Telvanni tower epilogue) or Brelyna has to break with her house.
- **Originality:** vanilla *Brelyna's Practice* is a joke. Body-change mods exist, but they are passive and global. This is targeted, chosen and story-driven.

### 7. Notes on Racial Phylogeny, Second Edition [MED, collection]
**Hook:** Urag has commissioned a sequel to the College's most scandalous book, and the research is fieldwork.
- **Premise:** A visiting scholar wants first-hand notes on how every race "pairs". The player gathers the data across the College and town.
- **Mechanic:**
  - A **collection ledger**: one flag per race paired, with versions per pairing that show race-specific scene notes.
  - Partners by race:
    - Altmer: Faralda, Nirya.
    - Dunmer: Brelyna.
    - Khajiit: J'zargo.
    - Orc: Urag.
    - Breton: Colette.
    - Nord: Onmund, Birna.
    - Bosmer: Enthir.
    - Imperial: Sergius.
  - Fill a chapter, and Urag rewards you with rare books and spell tomes.
  - The scholar sometimes **observes and takes notes**.
- **Spicy angle:**
  - collect-them-all variety
  - voyeur scholar
  - comparing partners openly
  - "control group" threesomes
- **Who:** Urag, the scholar, and every race on offer.
- **Arc:**
  1. Urag's commission.
  2. First chapters.
  3. Scholar observation sessions.
  4. Missing races (go to town and beyond).
  5. Publication.
- **Twist:** the scholar is reporting to **Ancano**. The data feeds Thalmor purity research. Either burn the manuscript or publish it as a defiantly filthy pro-mixing edition.

### 8. The Vacant Chair [BIG, systemic politics]
**Hook:** Mirabelle is dead, the Arch-Mage is you, and every master wants her seat.
- **Premise:** After the main questline the Master Wizard post sits empty. Faculty court the new Arch-Mage for it, with seduction among their tactics, and sabotage each other.
- **Mechanic:**
  - A **favour economy**. Masters offer services (spells, gear, scenes); you grant favours (budget, rooms, students).
  - **Jealousy flags**: favouring one lowers others' affection unless handled.
  - A monthly faculty council turns those standings into outcomes.
  - Nirya runs a whisper network that sells you dirt on everyone.
- **Spicy angle:**
  - candidates pitching themselves in your quarters
  - rivals trying to outdo each other
  - a council-table scene
  - Faralda's cold ambition against Colette's desperate need to matter
- **Who:** Faralda, Colette, Phinis, Drevis, Sergius, Nirya, Tolfdir (who doesn't want it).
- **Arc:**
  1. Funeral and vacancy.
  2. The campaigns open.
  3. Scandal (Nirya leaks).
  4. A two-candidate showdown.
  5. Appointment, with the loser's reaction.
- **Twist:** Mirabelle left sealed notes on each candidate, and her own pick is **Nirya**, the gossip. Running the whisper network was the job.
- **Originality:** this fills the known post-Arch-Mage vacuum. No mod found does faculty politics.

### 9. The Expedition [MED]
**Hook:** Savos Aren's dead colleagues are still in Labyrinthian, still young, and lonely.
- **Premise:** Savos asks you to carry something to the expedition's ghosts: an apology he never gave. Each ghost wants one living night before they let go.
- **Mechanic:**
  - Ghost-lover scenes with a spectral effect and cold-touch expressions.
  - Each ghost has an **unfinished want** that the scene resolves (a flag).
  - Freeing all five changes Savos's dialogue, and he finally tells his part.
- **Spicy angle:**
  - ghosts
  - grief and release
  - Takes-in-Light (Argonian) and Atmah give creature-adjacent and race variety
  - a last scene with Savos himself, who was in love with one of them
- **Who:** Savos, Hadring, Atmah, Elvali Veren, Girduin, Takes-in-Light.
- **Arc:**
  1. Savos's confession.
  2. Into Labyrinthian.
  3. Five ghosts, five wants.
  4. Morokei interferes.
  5. Return to Savos.
- **Twist:** if done *after* *The Staff of Magnus*, Savos is a ghost too, and the last scene is with him.
- **Lore bend:** the ghosts' personalities are expanded and Savos's love interest is invented.

### 10. The Black Book of Sensation [MED]
**Hook:** Hermaeus Mora knows everything except how it *feels*.
- **Premise:** Septimus brokers a deal. Mora will teach forbidden spells in exchange for **sensations**, scenes that are recorded and bound into a Black Book.
- **Mechanic:**
  - Each "new" kind of scene is a page (a flag for a new act, partner type, furniture or creature).
  - Pages unlock perks or spells.
  - Repeats are worthless, so the book pushes the player toward variety and experimentation.
  - Seekers and Lurkers appear as creature options in Apocrypha.
- **Spicy angle:**
  - performing for a god
  - the voyeur-deity
  - a pressure to try new things
  - tentacles, framed as Mora's "attention"
- **Who:** Septimus, Mora, and Seekers in Apocrypha.
- **Arc:**
  1. Septimus's offer.
  2. First pages.
  3. Mora asks for something specific.
  4. A visit to Apocrypha.
  5. The book is full.
- **Twist:** Mora shows you a page from a scene you haven't had yet, with someone you haven't met. Fulfilling or defying it is the epilogue choice.
- **Originality:** tentacle/Apocrypha content exists in adult mods. Here the hook is the knowledge-for-experience **variety economy**, not the creatures.

### 11. Forge Contracts [SYS, small]
**Hook:** The Atronach Forge has recipes Phinis left out of the manual.
- **Premise:** New sigil recipes conjure bound partners: a Dremora "consort", flame, frost or storm atronachs, and spectral toys.
- **Mechanic:**
  - Recipe notes scattered in the Midden and Arcanaeum.
  - Each conjure is a **contract** with terms the player sets: duration, who leads.
  - Dremora contracts carry **climax-control clauses**. Break one and the Dremora claims a scene on *his* terms.
- **Spicy angle:**
  - demons who negotiate
  - power exchange written as a legal contract
  - elemental creatures (heat, cold, shock)
- **Who:** Phinis, a named Dremora consort, atronachs.
- **Arc:**
  1. Find a recipe.
  2. First conjure.
  3. The contract fine print.
  4. The Dremora refuses to unbind.
- **Twist:** the Dremora was conjured before, by Mirabelle.

### 12. Warm Hands [SYS, small, town]
**Hook:** Winterhold's freezing ruins secretly buy "warmth" from the College.
- **Premise:** Mages sell illicit warming charms, and company, to townsfolk who publicly hate them. The player brokers the trade.
- **Mechanic:**
  - Delivery and liaison runs between the College and town (Birna, Dagur, Haran, Ranmir, Kraldar, the Jarl's household).
  - A **suspicion** flag: get caught and the Jarl cracks down.
  - Brokered pairings between NPCs as watch or join scenes.
- **Spicy angle:**
  - forbidden cross-faction affairs
  - Ranmir's grief
  - the Jarl as a secret customer
- **Arc:**
  1. Birna's order.
  2. The trade grows.
  3. A guard catches you.
  4. The Jarl's summons.
- **Twist:** Jarl Korir is the biggest buyer, so a mage-hating Jarl becomes a hate-to-lust payoff.

---

## 3. Overhaul spine

- **Theme**: *"Magic is desire."* The Eye of Magnus didn't just bring power to the College. It woke up the link between magicka and the body, and the faculty have quietly known for years.
- **Progression**:
  1. **Practicals (#1)**: learn each school's "applied" side, as apprentice.
  2. **Midden Society (#2)**: rank among peers, discover Velehk Sain's feeding.
  3. **Resonance Thesis (#3)**: the theory behind it all, tied to the vanilla Eye arc.
  4. **The Vacant Chair (#8)**: as Arch-Mage, rule a faculty whose politics run on that knowledge.
  5. **The Long Night (#4)**: the finale. The resonance loops time, and every relationship from steps 1 to 4 pays off through knowledge flags.
- Side content that plugs in anywhere: #5 Petite Mort (economy), #6 Flesh-Sculpting, #7 Phylogeny, #11 Forge Contracts.

## 4. Build first

1. **Practicals (#1)**
   - It is the cheapest per hour of content: vanilla NPCs, existing cells, no new worldspace.
   - Each lesson is one OStim VN story with a grade flag and affection.
   - It exercises every feature (temperature/expression dials, toys, climax control, transforms) in small pieces, so it doubles as the toolkit test.
   - Every later idea reads its flags.
2. **Flesh-Sculpting (#6)**
   - One main NPC, one quest. It showcases **transforms**, the most distinctive OStim VN feature and the hardest for other mods to copy.
   - Brelyna already has vanilla "practice spells" to hang it on.
   - Strong payoff: visible, varied and replayable.
   - Runner-up: Petite Mort (#5). It needs gem scripting, but gives a repeatable economy.
