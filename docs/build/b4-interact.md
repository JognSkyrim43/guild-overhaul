# B4 — Conjuration activation

The playtest confirms that the spawned female Dremora shows **Talk** and that her story can start with an explicit console target. The cause of the missing **Face** prompt remains unconfirmed. The exported perk matches the known-good Activate fixture, and the two summon-related perks require engine-commanded actors. [Playtest evidence](playtest-1.md#5-conjuration-partial)

## Record evidence

- `OSVGuildCollege.esp|000842` (`FE485842` in the playtest profile) has six `Activate / Add Activate Choice` entries. Each uses priority 0, two condition tabs, target tab 1, and `Run Immediately + Replace Default`. The first checks quest running, `GetIsID GuildOverhaul.esp|00082A`, alive and out of combat, MF pairing, stage 10, and gate `OSVGuildCollege.esp|000845`. The playtest verified perk ownership, the base, the stage and the gate. It did not record individual runtime results for the remaining conditions.
- `OSVEx_DogPetting.esp|000802`, the working hand-built **Pet** fixture, uses the same Activate function, priority, tab, run-on layout and flags. Its actor gate checks dog races. The enabled `OSVEx_Meeko.esp` uses lesser powers. The playtest log confirms that the DLL granted **Pet** and **Pet a dog**.
- `talkToSummons.esp|000800` and `Dremora Lines Expansion.esp|000879` both have priority 0 and both require `IsCommandedActor == 1` on target tab 1. The Dremora entry also requires `DremoraRace`. Simply Order Summons' `summonTeammateSpell` checks the same command state and its script checks for the player as the commanding actor. The Guild Overhaul helper uses `PlaceAtMe` with the base directly. It calls `IgnoreFriendlyHits`, `StopCombat` and `EvaluatePackage` on the resulting reference. The helper does not establish a commanding actor. The two perks' record conditions therefore give no evidence of a conflict for this spawn. Runtime `IsCommandedActor` would resolve that question.
- Better Third Person Selection is enabled in third person. Its widget reads the native rollover text, and its activation hook forwards the activation button to Skyrim. A first-person comparison can distinguish a third-person display issue from a failing activation in both views. [BTPS widget source](https://gitlab.com/Shrimperator/skyrim-mod-betterthirdpersonselection/-/blob/main/src/UI/SelectionWidget.cpp#L383) · [BTPS activation hook](https://gitlab.com/Shrimperator/skyrim-mod-betterthirdpersonselection/-/blob/main/src/RevE/Hooks.cpp#L163)

## Pack workaround

In a copy of `guild-college/quests.json`, change the six `conjuration` starts from **Interact** to **Cast a spell**. Replace each `interact` key with `spell` and give the powers distinct labels, since all six are granted while the quest is running. Keep `npc`, `when`, `stories`, `onEnd`, `fids` and the plugin name.

| Start | `spell` |
| --- | --- |
| `term-she` | Face the Dremora (Her, Terms) |
| `term-he` | Face the Dremora (Him, Terms) |
| `noterm-she` | Face the Dremora (Her, No Terms) |
| `noterm-he` | Face the Dremora (Him, No Terms) |
| `overtime-she` | Dismiss the Dremora (Her) |
| `overtime-he` | Dismiss the Dremora (Him) |

Re-export the ESP and pack together. After the contract, select the matching power under **Magic → Powers**, aim at the Dremora, and use the Power key. Update the stage 10/20 objectives and the contract text to name the powers. The effect still checks its target, stage, flags and pairing before starting a story. No helper change is required. A test export of the actual pack preserved all six spell, effect and gate IDs, produced six lesser powers with the original target conditions, and passed plugin lint. The public quest tests passed 241 checks. The converted pack was not installed or tested in Skyrim.

For acceptance, replay from before the contract. Check both summon bases, with and without signed terms, and the stage-20 dismissal. A cast on the wrong NPC or at the wrong stage should leave the quest unchanged. The matching cast should start its original story and apply its original end effects on completion.

## Isolate the original prompt in a disposable game session

1. At stage 10 with the correct gate, select the *spawned reference* in the console. Check `GetIsID FE48482A`, `GetIsSex female`, `GetDead`, `IsInCombat`, `IsCommandedActor`, and `GetQuestRunning FE485840`. The expected values for the first four checks and quest running are `1, 1, 0, 0, 1` respectively. Expect `IsCommandedActor` to return 0 for the helper's spawn. Refocus the same actor in first person and compare both the label and what pressing Activate does.
2. If `IsCommandedActor` returns 1, check `player.hasperk FE093800` and `player.hasperk FE2AB879`. Test with each present perk removed separately, then both if necessary. Use a disposable session and reload the starting save between trials. If one removal restores **Face**, an optional compatibility patch can add `GetIsID GuildOverhaul.esp|00082A == 0` and `GetIsID GuildOverhaul.esp|00082B == 0` as AND conditions on that perk's target tab. This keeps the other perk working on normal summons.

The `FE` form IDs here are specific to the playtest load order. The preceding plugin-local IDs are stable.
