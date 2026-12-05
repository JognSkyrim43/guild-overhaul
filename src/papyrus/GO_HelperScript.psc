Scriptname GO_HelperScript extends Quest
{Guild Overhaul helper (the design docs call it OSVG_Helper). One quest, GO_Helper, start game enabled.
 OStim VN stories can't call Papyrus, so they reach this script three ways (README.md, "Contract"):
   1. a quest start's onEnd.quests sets a stage on GO_Control: its fragment queues a command here;
   2. flags osvg.do / osvg.do2 / osvg.do3 (+ osvg.arg.*) set by a story's sets: run when the story ends;
   3. beat ids: race* / vow* / window* start the climax race tracking, fx_* plays a harmless effect.
 Commands that touch the world wait until the player is out of OStim.}

; ---------------------------------------------------------------------------------------------------------------------
; Properties (bound in GuildOverhaul.esp)
; ---------------------------------------------------------------------------------------------------------------------
Actor Property PlayerRef Auto
MiscObject Property Gold001 Auto

; College: best grade per school (0 fail, 1 pass, 2 excellent), credits, counters
GlobalVariable Property GO_ColGradeDestruction Auto
GlobalVariable Property GO_ColGradeRestoration Auto
GlobalVariable Property GO_ColGradeConjuration Auto
GlobalVariable Property GO_ColGradeAlteration Auto
GlobalVariable Property GO_ColGradeIllusion Auto
GlobalVariable Property GO_ColGradeEnchanting Auto
GlobalVariable Property GO_ColCredits Auto          ; sum of grades (x2 in the specialization)
GlobalVariable Property GO_ColExamNights Auto       ; graded exams so far
GlobalVariable Property GO_ColRep Auto              ; College reputation (fail -1, pass +1, excellent +2)
GlobalVariable Property GO_ColSpecialization Auto   ; 0 none, 1..6 school (see SchoolName)
GlobalVariable Property GO_ColEyeHeat Auto          ; Resonance Thesis: heat of the Eye (stories change it)
GlobalVariable Property GO_ColResonance Auto        ; Resonance Thesis: charge (stories change it)

; climax race
GlobalVariable Property GO_RaceResult Auto          ; 0 none, 1 fail, 2 pass, 3 excellent (last race)
GlobalVariable Property GO_RaceHow Auto             ; 1 player came first, 2 partner came, 3 timeout, 4 left the beat
GlobalVariable Property GO_RacePeak Auto            ; partner's highest excitement in the last race
GlobalVariable Property GO_RacePlayerPeak Auto      ; player's highest excitement in the last race
GlobalVariable Property GO_RaceSeconds Auto         ; timeout of a race beat (0 = none)
GlobalVariable Property GO_RaceMult Auto            ; excitement multiplier for both during a race (1.0 = untouched)
GlobalVariable Property GO_RaceEdge Auto            ; player's peak at or above this makes a pass "excellent"
GlobalVariable Property GO_RaceForceOnTimeout Auto  ; 1: on timeout the partner climaxes (race: pass, window: late)

; command arguments (onEnd.globals sets them before the stage)
GlobalVariable Property GO_ArgGold Auto
GlobalVariable Property GO_ArgSchool Auto           ; 1..6
GlobalVariable Property GO_ArgGrade Auto            ; 1 fail, 2 pass, 3 excellent, 0 = unset
GlobalVariable Property GO_ArgIndex Auto            ; 1-based index into a list (items, refs, summons) or a mail id
GlobalVariable Property GO_ArgMarker Auto           ; 1-based index into GO_Markers; 0 = at the player
GlobalVariable Property GO_ArgDays Auto             ; mail delay in game days
GlobalVariable Property GO_Rand Auto                ; stage 400 result
GlobalVariable Property GO_RandMax Auto             ; stage 400 range (1..max), default 2

; settings
GlobalVariable Property GO_Difficulty Auto          ; 1..3, stories pick versions by it
GlobalVariable Property GO_AutoReward Auto          ; 1: a graded exam pays XP and gold by itself
GlobalVariable Property GO_XpPass Auto
GlobalVariable Property GO_XpExcellent Auto
GlobalVariable Property GO_GoldPass Auto
GlobalVariable Property GO_GoldExcellent Auto
GlobalVariable Property GO_MailPending Auto         ; delayed consequences waiting
GlobalVariable Property GO_Debug Auto               ; 1: notifications for every step

; school gifts (stage 500, and the second "excellent" in a school); Enchanting gives a perk point
Spell Property GiftDestruction Auto
Spell Property GiftRestoration Auto
Spell Property GiftConjuration Auto
Spell Property GiftAlteration Auto
Spell Property GiftIllusion Auto

; lists the commands index into (1-based); filled as quests need them
FormList Property GO_Items Auto        ; stage 110: letters, notes, evidence
FormList Property GO_Refs Auto         ; stages 300-320: placed references (teachers, Arniel, a summoned spot)
FormList Property GO_Markers Auto      ; stages 300-330: where to put them
FormList Property GO_SummonBases Auto  ; stage 330: actor bases to place (non-hostile dremora, atronach)

; ---------------------------------------------------------------------------------------------------------------------
; State
; ---------------------------------------------------------------------------------------------------------------------
Actor Property LastPartner Auto Hidden   ; the player's partner in the last OStim VN beat
Actor Property LastSummon Auto Hidden    ; what stage 330 placed

; The story owns beat effects. Legacy stage 350 still works before an OStim thread.
string effectStory = ""
int effectEpoch
Weather ownedWeather
string weatherExpectedStory = ""
float weatherExpires
ImageSpaceModifier[] storyVisuals
Actor[] bodyActors
string[] bodyOriginals
string Property BodyFullPreset = "3BA DQW hourglass" Auto
string Property BodySoftPreset = "OWBody - Natural" Auto
bool examsMigrated
int collegeSummonIndex
Cell collegeSummonCell
bool summonDismissBusy
bool collegeAtronachUsed
float collegeAtronachExpires
float resonanceExpires

Actor[] invisActors       ; actors made invisible by stage 350 (restored on 360, a scene's end, a load)
int invisCount = 0
Actor middenGuest
ObjectReference middenReturnAnchor
float middenStarts
float middenEnds
bool middenReturnRequested
Actor drevisDouble
float doubleExpires
float doubleJoinDeadline
bool doubleUsed
Form aelaHuntLight        ; previously equipped torch, also used by saves from the old stow path
ObjectReference aelaHuntLightHold
bool aelaHuntLightBusy
bool aelaHuntRestorePending
bool aelaCaughtStarted

bool raceOn = false
bool raceTimed = false
int raceMode = 0          ; 1 race (partner must come first), 2 vow (player must not come), 3 window (partner must come in it)
string raceStory = ""
Actor racePartner = None
int raceSchool = 0
int playerClimax0 = 0
int partnerClimax0 = 0
float raceStart = 0.0
float raceSecs = 0.0
float playerMult0 = 1.0
float partnerMult0 = 1.0
bool multSet = false
int raceResult = 0
float graceUntil = 0.0

int examSchool = 0        ; resolved race waiting for the story's end
int examResult = 0
int endingExamSchool
int endingExamResult
int endingRaceResult
string resolvedRaceStory = ""
int resolvedRaceResult

int[] cmdQueue
float[] cmdArgs
int[] cmdOptions
string[] cmdBookingStories
int[] cmdBookingJournals
int cmdCount = 0
bool mailboxPending = false
float mailboxReadyAt
bool draining = false      ; owns the swapped command queue until all its commands finish
bool updateBusy
bool doubleStartBusy

Actor[] bookGuests
ObjectReference[] bookReturn
int bookCount = 0
int bookMarker = 0
float bookStarts
float bookEnds
bool bookClosing
string bookStory = ""
string bookExpectedStory = ""
int bookWindow
int bookJournal
bool bookLoadCheck
float bookGuardNext
float bookIdleDeadline
bool middenLoadCheck
float middenGuardNext
bool middenGuardPassed

bool dawnReady
bool dawnBusy
bool dawnInWinterhold
int lastDawn

int[] mailIds
float[] mailDue
int mailCount = 0

int Property CMD_PAY = 100 AutoReadOnly
int Property CMD_ITEM = 110 AutoReadOnly
int Property CMD_GRADE = 120 AutoReadOnly
int Property CMD_REWARD = 130 AutoReadOnly
int Property CMD_SPECIALIZE = 140 AutoReadOnly
int Property CMD_KILL = 200 AutoReadOnly
int Property CMD_WITNESS = 210 AutoReadOnly
int Property CMD_MOVE = 300 AutoReadOnly
int Property CMD_ENABLE = 310 AutoReadOnly
int Property CMD_DISABLE = 320 AutoReadOnly
int Property CMD_SUMMON = 330 AutoReadOnly
int Property CMD_DISMISS = 340 AutoReadOnly
int Property CMD_INVIS_ON = 350 AutoReadOnly
int Property CMD_INVIS_OFF = 360 AutoReadOnly
int Property CMD_RANDOM = 400 AutoReadOnly
int Property CMD_GIFT = 500 AutoReadOnly
int Property CMD_PERK = 510 AutoReadOnly
int Property CMD_STORM_MARK = 520 AutoReadOnly
int Property CMD_INCORRIGIBLE = 530 AutoReadOnly
int Property CMD_CONTRACT_SUMMON = 540 AutoReadOnly
int Property CMD_RESONANCE = 550 AutoReadOnly
int Property CMD_MAIL = 600 AutoReadOnly
int Property CMD_UNMAIL = 610 AutoReadOnly
int Property CMD_WEATHER = 700 AutoReadOnly
int Property CMD_REPORT = 900 AutoReadOnly

; ---------------------------------------------------------------------------------------------------------------------
; GO_Helper is Run Once so Skyrim initializes it once. The player alias refreshes registrations on load.
; ---------------------------------------------------------------------------------------------------------------------
Event OnInit()
	cmdQueue = new int[16]
	mailIds = new int[32]
	mailDue = new float[32]
	Register()
	RefreshBodyPlayer()
	Log("helper started")
EndEvent

Function OnGameLoad()
	if !cmdQueue
		cmdQueue = new int[16]
	endif
	if !mailIds
		mailIds = new int[32]
		mailDue = new float[32]
	endif
	Register()
	if drevisDouble && !doubleUsed && doubleJoinDeadline > 0.0
		doubleJoinDeadline = Utility.GetCurrentRealTime() + 60.0 ; the real-time clock can restart on load
	endif
	effectEpoch += 1
	DiscardWeatherMailbox()
	RestoreStoryEffects()
	ClearBeatArguments()
	RefreshBodyPlayer()
	RefreshCollegeSummonFlag()
	UpdateCollegeSummon()
	UpdateResonance()
	if aelaHuntLightHold || aelaHuntLight || aelaHuntLightBusy
		RestoreAelaHuntLight(ListAt(GO_Refs, 1) as Actor)
	endif
	CatchUpExams()
	RepublishExamTotals()
	mailboxReadyAt = 0.0
	if bookCount > 0
		bookLoadCheck = true
		bookGuardNext = 0.0
		OStimVN.SetFlag("osvg.at." + bookMarker, 0)
	endif
	if middenGuest
		middenLoadCheck = true
		middenGuardNext = 0.0
		OStimVN.SetFlag("osvg.at.3", 0)
		GlobalVariable gate = Game.GetFormFromFile(0x833, "GuildOverhaul.esp") as GlobalVariable
		if gate
			gate.SetValue(0)
		endif
	endif
	bool watchingCreek = UpdateCreekGate()
	if raceOn || cmdCount > 0 || mailboxPending || watchingCreek || middenGuest || drevisDouble || bookCount > 0 || collegeSummonIndex > 0 || resonanceExpires > 0.0
		RegisterForSingleUpdate(1.0)
	endif
EndFunction

Function Register()
	RegisterForModEvent("OSV_Beat", "OnOSVBeat")
	RegisterForModEvent("OSV_Choice", "OnOSVChoice")
	RegisterForModEvent("OSV_Back", "OnOSVBack")
	RegisterForModEvent("OSV_ScriptEnd", "OnOSVScriptEnd")
	RegisterForModEvent("ostim_actor_orgasm", "OnOStimOrgasm")
	RegisterForModEvent("ostim_thread_start", "OnOStimThreadStart")
	RegisterForModEvent("ostim_thread_end", "OnOStimThreadEnd")
	RegisterForSleep()
	ScheduleDawn()
EndFunction

; ---------------------------------------------------------------------------------------------------------------------
; OStim VN events
; ---------------------------------------------------------------------------------------------------------------------
Event OnOSVBeat(string eventName, string scriptBeat, float numArg, Form sender)
	string story = BeforeColon(scriptBeat)
	string beat = AfterColon(scriptBeat)
	if IsCaughtStory(story)
		Actor aela = ListAt(GO_Refs, 1) as Actor
		if aela && OActor.IsInOStim(aela) && OActor.GetThreadID(aela) == OActor.GetThreadID(PlayerRef)
			aelaCaughtStarted = true
			StowAelaHuntLight(aela)
			RegisterForSingleUpdate(1.0)
		endif
	endif
	ClaimBooking(story)
	if invisCount > 0 && effectStory == "" && OStimVN.GetPlayingScript() == story
		effectStory = story
	endif
	if ownedWeather && weatherExpires > 0.0 && StoryMatches(story, weatherExpectedStory)
		weatherExpires = 0.0
	endif
	RememberPartner()
	int mode = ModeOf(beat)
	if raceOn
		if mode == raceMode && story == raceStory && raceResult == 0
			return   ; race1 -> race2: the same race goes on
		endif
		LeaveRaceBeat(mode > 0)
	endif
	if mode > 0
		BeginRace(story, beat, mode)   ; a new round (Colette's vow1, vow2, vow3: the exam keeps the worst round)
	elseif StringUtil.Find(beat, "fx_") == 0
		PlayFx(story, beat)
	endif
EndEvent

Event OnOSVChoice(string eventName, string scriptBeatChoice, float idx, Form sender)
	; nothing yet: choices change flags (sets), which the helper reads when the story ends
EndEvent

Event OnOSVBack(string eventName, string scriptBeat, float numArg, Form sender)
	; Back after a resolved race keeps the result (no rewinding a failed exam); Back while racing stops the timer
	if raceOn && raceResult == 0
		raceTimed = false
	endif
EndEvent

Event OnOSVScriptEnd(string eventName, string scriptId, float finished, Form sender)
	if effectStory == scriptId
		RestoreBeatEffects()
	endif
	if weatherExpectedStory != "" && StoryMatches(scriptId, weatherExpectedStory)
		RestoreWeather()
	endif
	if finished >= 1.0 && StringUtil.Find(scriptId, "osvg-") == 0 && OStimVN.GetFlag("osvg.col.reward.resonance") == 1
		ActivateResonance()
	endif
	if IsCaughtStory(scriptId) && (aelaHuntLightHold || aelaHuntLight || aelaCaughtStarted)
		aelaCaughtStarted = true   ; release the hold once Aela is out of OStim, even on a canceled start
		RegisterForSingleUpdate(1.0)
	endif
	if bookStory != "" && bookStory == scriptId
		CloseBooking()
	endif
	if middenGuest && StoryMatches(scriptId, "osvg-col-f-jzargo") && finished >= 0.0
		middenReturnRequested = true
		RegisterForSingleUpdate(1.0)
	endif
	if raceOn
		CheckCounts()
		if raceResult == 0 && raceMode != 1
			if raceMode == 2
				Resolve(true, 4)    ; a vow held to the end
			else
				Resolve(false, 4)   ; a window that never closed: late
			endif
		endif
		EndRace()
	endif
	; Quest-start onEnd.flags are applied by the DLL just after it sends this event.
	; Read on the next update, even if OStim is still winding down.
	if mailboxPending
		CaptureEndingCommands()
	endif
	if resolvedRaceStory == scriptId && finished >= 0.0
		endingExamSchool = examSchool
		endingExamResult = examResult
		endingRaceResult = resolvedRaceResult
	endif
	if finished >= 1.0
		mailboxReadyAt = Utility.GetCurrentRealTime() + 0.5
		mailboxPending = true
		RegisterForSingleUpdate(0.5)
	else
		DiscardWeatherMailbox()
		ClearBeatArguments()
		CaptureEndingCommands(false)
	endif
	resolvedRaceStory = ""
	resolvedRaceResult = 0
	examSchool = 0
	examResult = 0
	raceResult = 0
EndEvent

; ---------------------------------------------------------------------------------------------------------------------
; OStim NG events
; ---------------------------------------------------------------------------------------------------------------------
Event OnOStimOrgasm(string eventName, string sceneId, float threadId, Form sender)
	if !raceOn || raceResult != 0
		return
	endif
	Actor who = sender as Actor
	if who == PlayerRef
		OnClimaxOf(true)
	elseif who == racePartner
		OnClimaxOf(false)
	endif
EndEvent

Event OnOStimThreadStart(string eventName, string args, float threadId, Form sender)
	Actor doubleRef = drevisDouble
	if doubleRef && OActor.GetThreadID(doubleRef) == (threadId as int) && doubleRef == drevisDouble
		doubleUsed = true
	endif
	Actor atronach = LastSummon
	if collegeSummonIndex == 4 && atronach && OActor.GetThreadID(atronach) == (threadId as int) && atronach == LastSummon
		collegeAtronachUsed = true
	endif
EndEvent

Event OnOStimThreadEnd(string eventName, string json, float threadId, Form sender)
	if !OActor.IsInOStim(PlayerRef)
		if effectStory == ""
			RestoreAllInvisible()
		elseif OStimVN.GetPlayingScript() == ""
			RestoreBeatEffects()
		endif
	endif
	if raceOn && !OActor.IsInOStim(PlayerRef)
		CheckCounts()
		EndRace()
	endif
	if cmdCount > 0 || mailboxPending || bookCount > 0 || collegeSummonIndex > 0 || ownedWeather || effectStory != ""
		RegisterForSingleUpdate(1.0)
	endif
EndEvent

; ---------------------------------------------------------------------------------------------------------------------
; The climax race. Modes by the beat id's start: "race" (partner must come before the player), "vow" (the player must
; not come while the beat lasts), "window" (the partner must come while it lasts). race1, race2... continue one race.
; The school is in the beat id ("race_destruction") or in the flag osvg.exam.school (1..6).
; ---------------------------------------------------------------------------------------------------------------------
Function BeginRace(string story, string beat, int mode)
	if !OActor.IsInOStim(PlayerRef)
		return
	endif
	racePartner = LastPartner
	if !racePartner
		Log("race: no partner in the scene")
		return
	endif
	raceOn = true
	raceMode = mode
	raceStory = story
	raceResult = 0
	raceSchool = SchoolOfText(beat)
	if raceSchool == 0
		raceSchool = OStimVN.GetFlag("osvg.exam.school")
	endif
	playerClimax0 = OActor.GetTimesClimaxed(PlayerRef)
	partnerClimax0 = OActor.GetTimesClimaxed(racePartner)
	GO_RacePeak.SetValue(OActor.GetExcitement(racePartner))
	GO_RacePlayerPeak.SetValue(OActor.GetExcitement(PlayerRef))
	GO_RaceResult.SetValue(0)
	GO_RaceHow.SetValue(0)
	OStimVN.SetFlag("osvg.race.result", 0)
	raceSecs = GO_RaceSeconds.GetValue()
	int secsFlag = OStimVN.GetFlag("osvg.race.seconds")
	if secsFlag > 0
		raceSecs = secsFlag as float
	endif
	raceTimed = raceSecs > 0.0
	raceStart = Utility.GetCurrentRealTime()
	float mult = GO_RaceMult.GetValue()
	int multFlag = OStimVN.GetFlag("osvg.race.mult")   ; percent
	if multFlag > 0
		mult = (multFlag as float) / 100.0
	endif
	if mult > 0.0 && (mult < 0.99 || mult > 1.01)
		playerMult0 = OActor.GetExcitementMultiplier(PlayerRef)
		partnerMult0 = OActor.GetExcitementMultiplier(racePartner)
		OActor.SetExcitementMultiplier(PlayerRef, mult)
		OActor.SetExcitementMultiplier(racePartner, mult)
		multSet = true
	endif
	Log("race " + mode + " starts (" + story + ":" + beat + ", school " + raceSchool + ")")
	RegisterForSingleUpdate(0.5)
EndFunction

; the story moved to a beat of another kind (startingAnother: straight into a new race beat)
Function LeaveRaceBeat(bool startingAnother)
	raceTimed = false
	if raceResult == 0 && startingAnother
		CheckCounts()
		if raceResult == 0 && raceMode == 2
			Resolve(true, 4)
		elseif raceResult == 0 && raceMode == 3
			Resolve(false, 4)
		endif
	endif
	if raceResult != 0 || startingAnother
		EndRace()
		return
	endif
	if raceMode == 1
		return   ; a race stays open until someone comes or the story ends (the next beat may say climax "now")
	endif
	; vow / window: the climax that moved the story may not have arrived yet; decide in a moment by OStim's counts
	graceUntil = Utility.GetCurrentRealTime() + 1.5
	RegisterForSingleUpdate(0.5)
EndFunction

Function OnClimaxOf(bool isPlayer)
	if raceResult != 0
		return
	endif
	if isPlayer
		if raceMode == 1 || raceMode == 2 || raceMode == 3
			Resolve(false, 1)
		endif
	elseif raceMode == 1 || raceMode == 3
		Resolve(true, 2)
	endif
EndFunction

; OStim's climax counts, for climaxes whose event came late or not at all
Function CheckCounts()
	if !raceOn || raceResult != 0 || !racePartner
		return
	endif
	bool pCame = OActor.GetTimesClimaxed(PlayerRef) > playerClimax0
	bool aCame = OActor.GetTimesClimaxed(racePartner) > partnerClimax0
	if pCame
		OnClimaxOf(true)
	elseif aCame
		OnClimaxOf(false)
	endif
EndFunction

Function SamplePeaks()
	if !racePartner
		return
	endif
	float a = OActor.GetExcitement(racePartner)
	float p = OActor.GetExcitement(PlayerRef)
	if a > GO_RacePeak.GetValue()
		GO_RacePeak.SetValue(a)
	endif
	if p > GO_RacePlayerPeak.GetValue()
		GO_RacePlayerPeak.SetValue(p)
	endif
EndFunction

Function Resolve(bool passed, int how)
	SamplePeaks()
	int r = 1
	if passed
		r = 2
		if GO_RacePlayerPeak.GetValue() >= GO_RaceEdge.GetValue()
			r = 3
		endif
	endif
	resolvedRaceStory = raceStory
	resolvedRaceResult = r
	raceResult = r
	GO_RaceResult.SetValue(r)
	GO_RaceHow.SetValue(how)
	OStimVN.SetFlag("osvg.race.result", r)
	OStimVN.SetFlag("osvg.race.how", how)
	OStimVN.SetFlag("osvg.race.peak", GO_RacePeak.GetValue() as int)
	OStimVN.SetFlag("osvg.race.mypeak", GO_RacePlayerPeak.GetValue() as int)
	int hold = OStimVN.GetFlag("osvg.me.hold")
	if passed && hold < 10
		OStimVN.SetFlag("osvg.me.hold", hold + 1)
	elseif !passed && hold > -10
		OStimVN.SetFlag("osvg.me.hold", hold - 1)
	endif
	if raceSchool > 0
		examSchool = raceSchool
		if examResult == 0 || r < examResult
			examResult = r   ; several rounds in one story: the worst counts
		endif
	endif
	int handle = ModEvent.Create("GO_RaceResult")
	if handle
		ModEvent.PushString(handle, SchoolName(raceSchool))
		ModEvent.PushFloat(handle, r as float)
		ModEvent.Send(handle)
	endif
	Log("race result " + r + " (how " + how + ")")
	if how == 3 && GO_RaceForceOnTimeout.GetValue() >= 1.0 && racePartner && (raceMode == 1 || raceMode == 3)
		OActor.Climax(racePartner, true)   ; the story's onClimax takes its branch ("late" in a window)
	endif
EndFunction

Function EndRace()
	if multSet
		if racePartner
			OActor.SetExcitementMultiplier(racePartner, partnerMult0)
		endif
		OActor.SetExcitementMultiplier(PlayerRef, playerMult0)
		multSet = false
	endif
	raceOn = false
	raceTimed = false
	raceMode = 0
	graceUntil = 0.0
EndFunction

Event OnUpdate()
	if updateBusy || draining || doubleStartBusy
		RegisterForSingleUpdate(0.5)
		return
	endif
	updateBusy = true
	bool again = false
	if raceOn
		float now = Utility.GetCurrentRealTime()
		if raceResult == 0
			SamplePeaks()
			CheckCounts()
		endif
		if raceResult == 0 && raceTimed && now - raceStart >= raceSecs
			raceTimed = false
			if raceMode == 2
				Resolve(true, 3)    ; held through the vow
			elseif raceMode == 1
				Resolve(true, 3)    ; outlasted the partner
			else
				Resolve(false, 3)   ; the window closed: late
			endif
		endif
		if raceResult == 0 && graceUntil > 0.0 && now >= graceUntil
			graceUntil = 0.0
			if raceMode == 2
				Resolve(true, 4)
			elseif raceMode == 3
				Resolve(false, 4)
			endif
		endif
		if !OActor.IsInOStim(PlayerRef) || (raceResult != 0 && graceUntil == 0.0)
			EndRace()   ; out of the scene, or decided: stop watching (the exam waits for the story's end)
		else
			again = true
		endif
	endif
	if mailboxPending && Utility.GetCurrentRealTime() >= mailboxReadyAt
		CaptureEndingCommands()
	endif
	if cmdCount > 0
		if OActor.IsInOStim(PlayerRef)
			again = true
		else
			DrainCommands()
		endif
	endif
	if UpdateCreekGate()
		again = true
	endif
	if middenGuest
		UpdateMiddenVisit()
	endif
	if bookCount > 0
		UpdateBooking()
	endif
	if drevisDouble
		if OActor.IsInOStim(drevisDouble)
			doubleUsed = true
		else
			bool expired = Utility.GetCurrentGameTime() >= doubleExpires
			if doubleJoinDeadline > 0.0
				expired = Utility.GetCurrentRealTime() >= doubleJoinDeadline
			endif
			if doubleUsed || expired
				DismissSummon()
			endif
		endif
	endif
	UpdateCollegeSummon()
	string activeStory = OStimVN.GetPlayingScript()
	if effectStory != "" && effectStory != activeStory
		RestoreBeatEffects()
	endif
	if ownedWeather
		if weatherExpires > 0.0 && Utility.GetCurrentGameTime() >= weatherExpires
			RestoreWeather()
		elseif weatherExpires == 0.0 && !StoryMatches(activeStory, weatherExpectedStory) && !OActor.IsInOStim(PlayerRef)
			RestoreWeather()
		endif
	endif
	UpdateResonance()
	updateBusy = false
	if again || cmdCount > 0 || mailboxPending
		RegisterForSingleUpdate(0.5)
	elseif middenGuest || drevisDouble || bookCount > 0 || collegeSummonIndex > 0 || ownedWeather || effectStory != ""
		RegisterForSingleUpdate(2.0)
	elseif resonanceExpires > 0.0
		RegisterForSingleUpdate(15.0)
	endif
EndEvent

; ---------------------------------------------------------------------------------------------------------------------
; Exams (College)
; ---------------------------------------------------------------------------------------------------------------------
; result: 1 fail, 2 pass, 3 excellent.
Function CommitExam(int school, int result)
	if school < 1 || school > 6 || result < 1 || result > 3
		return
	endif
	int g = result - 1   ; 0 fail, 1 pass, 2 excellent
	string n = SchoolKey(school)   ; flags use the lower case name (osvg.col.grade.destruction)
	GlobalVariable best = GradeGlobal(school)
	if best && g > best.GetValue()
		best.SetValue(g)
	endif
	int credit = g
	if GO_ColSpecialization.GetValue() as int == school
		credit = g * 2
	endif
	GO_ColCredits.Mod(credit)
	GO_ColExamNights.Mod(1)
	if g == 0
		GO_ColRep.Mod(-1)
	else
		GO_ColRep.Mod(g)
	endif
	OStimVN.SetFlag("osvg.col.grade." + n, g)
	if best
		OStimVN.SetFlag("osvg.col.best." + n, best.GetValue() as int)
	endif
	OStimVN.SetFlag("osvg.col.credits", GO_ColCredits.GetValue() as int)
	int ticket = OStimVN.GetFlag("osvg.col.ticket." + n)
	if g == 0
		OStimVN.SetFlag("osvg.col.fails", OStimVN.GetFlag("osvg.col.fails") + 1)
		OStimVN.SetFlag("osvg.col.debt." + n, 1)
		OStimVN.SetFlag("osvg.col.ticket." + n, 1)                       ; a fail costs progress: back to ticket 1
		OStimVN.SetFlag("osvg.col.retake." + n, OStimVN.GetFlag("osvg.col.retake." + n) + 1)
		Perk incorrigible = CollegeReward(3) as Perk
		if incorrigible && PlayerRef.HasPerk(incorrigible)
			Game.AdvanceSkill(SchoolName(school), GO_XpPass.GetValue() * 0.1)
		endif
	else
		if ticket < 1
			ticket = 1
		endif
		if ticket < 3
			ticket += 1
		endif
		OStimVN.SetFlag("osvg.col.ticket." + n, ticket)
		OStimVN.SetFlag("osvg.col.retake." + n, 0)
		OStimVN.SetFlag("osvg.col.debt." + n, 0)
	endif
	if g == 2
		int exc = OStimVN.GetFlag("osvg.col.excellent." + n) + 1
		OStimVN.SetFlag("osvg.col.excellent." + n, exc)
		int gap = OStimVN.GetFlag("osvg.col.gap")
		if gap > 0
			OStimVN.SetFlag("osvg.col.gap", gap - 1)                     ; J'zargo falls behind
		endif
		if exc == 2
			QueueExamCommand(CMD_GIFT, school, result)                          ; the school's final gift
		endif
	endif
	RepublishExamTotals()
	string word = "failed"
	if g == 1
		word = "passed"
	elseif g == 2
		word = "passed with distinction"
	endif
	Debug.Notification("Practical exam in " + SchoolName(school) + ": " + word + ".")
	if GO_AutoReward.GetValue() >= 1.0 && g > 0
		QueueExamCommand(CMD_REWARD, school, result)
	endif
	int handle = ModEvent.Create("GO_ExamGraded")
	if handle
		ModEvent.PushString(handle, SchoolName(school))
		ModEvent.PushFloat(handle, g as float)
		ModEvent.Send(handle)
	endif
EndFunction

; A missing grade and a failure both read as zero. A positive retake count
; distinguishes old failures; the global still counts attempts with no school evidence.
Function CatchUpExams()
	if examsMigrated
		return
	endif
	examsMigrated = true
	int reported = OStimVN.GetFlag("osvg.col.exams")
	if reported > 0
		if reported > GO_ColExamNights.GetValueInt()
			GO_ColExamNights.SetValue(reported)
		endif
		return
	endif
	int attempts = 0
	int failures = 0
	int school = 1
	while school <= 3
		string schoolKey = SchoolKey(school)
		int grade = OStimVN.GetFlag("osvg.col.grade." + schoolKey)
		int retakes = OStimVN.GetFlag("osvg.col.retake." + schoolKey)
		if grade == 0 && retakes == 0 && OStimVN.GetFlag("osvg.col.retake.pending") == 1
			int colette = OStimVN.GetFlag("osvg.col.retake.colette")
			if (school == 1 && colette == 0) || (school == 2 && colette == 1)
				retakes = 1
			endif
		endif
		if grade > 0 || GradeGlobal(school).GetValueInt() > 0
			attempts += 1
		endif
		if grade == 0 && retakes > 0
			attempts += retakes
			failures += retakes
			OStimVN.SetFlag("osvg.col.debt." + schoolKey, 1)
		endif
		school += 1
	endwhile
	if attempts > GO_ColExamNights.GetValueInt()
		GO_ColExamNights.SetValue(attempts)
	endif
	if failures > OStimVN.GetFlag("osvg.col.fails")
		OStimVN.SetFlag("osvg.col.fails", failures)
	endif
EndFunction

Function RepublishExamTotals()
	int debts = 0
	int firstDebt = 0
	int school = 1
	while school <= 6
		if OStimVN.GetFlag("osvg.col.debt." + SchoolKey(school)) == 1
			debts += 1
			if firstDebt == 0
				firstDebt = school
			endif
		endif
		school += 1
	endwhile
	OStimVN.SetFlag("osvg.col.exams", GO_ColExamNights.GetValue() as int)
	OStimVN.SetFlag("osvg.col.debts", debts)
	OStimVN.SetFlag("osvg.col.debt.first", firstDebt)
EndFunction

; Saved values from before command arguments were captured at enqueue time.
int pendingRewardSchool = 0
int pendingRewardGrade = -1
int pendingGiftSchool = 0

Function Reward(int school, int g)
	if school < 1 || school > 6 || g < 1
		return
	endif
	float xp = GO_XpPass.GetValue()
	int gold = GO_GoldPass.GetValue() as int
	if g >= 2
		xp = GO_XpExcellent.GetValue()
		gold = GO_GoldExcellent.GetValue() as int
	endif
	if xp > 0.0
		Game.AdvanceSkill(SchoolName(school), xp)
	endif
	if gold > 0
		PlayerRef.AddItem(Gold001, gold)
	endif
EndFunction

Function Gift(int school)
	Spell s = GiftOf(school)
	if s
		if !PlayerRef.HasSpell(s)
			PlayerRef.AddSpell(s)
			return
		endif
	endif
	Game.AddPerkPoints(1)   ; Enchanting, or the spell is known already
	Debug.Notification("You gained a perk point.")
EndFunction

; ---------------------------------------------------------------------------------------------------------------------
; Commands
; ---------------------------------------------------------------------------------------------------------------------
Function QueueCommand(int cmd)
	float[] args = CommandGlobals()
	int[] options = new int[4]
	string story = ""
	int journal = 0
	; Quest stages snapshot their own arguments. The ending mailbox only takes flags for its own commands.
	ReadInvisibilityArgs(cmd, args, options)
	if cmd == CMD_MOVE
		if args[4] < 1 || args[4] > 2
			ReadBookingOptions(options)
			if options[3] > 0 || (args[4] >= 4 && args[4] <= 12)
				story = TakeBookingStory()
				journal = TakeFlag("osvg.arg.journal")
			endif
		endif
	elseif cmd == CMD_GRADE
		; The legacy stage entry point takes explicit one-shot globals.
		GO_ArgSchool.SetValue(0)
		GO_ArgGrade.SetValue(0)
	endif
	Enqueue(cmd, args, options, story, journal)
EndFunction

Function ReadBookingOptions(int[] options)
	options[1] = TakeFlag("osvg.arg.index2")
	options[2] = TakeFlag("osvg.arg.index3")
	options[3] = TakeFlag("osvg.arg.window")
EndFunction

string Function TakeBookingStory()
	return TakePackedString("osvg.arg.story.")
EndFunction

string Function TakePackedString(string prefix)
	; OStim VN flags are integers. Use three ASCII bytes per numbered flag, low byte first.
	string story = ""
	int i = 0
	while i < 32
		int chunk = TakeFlag(prefix + i)
		if chunk <= 0
			return story
		endif
		while chunk > 0
			story += StringUtil.AsChar(chunk % 256)
			chunk /= 256
		endwhile
		i += 1
	endwhile
	return story
EndFunction

Function QueueExamCommand(int cmd, int school, int result)
	float[] args = new float[8]
	int[] options = new int[4]
	args[1] = school
	args[2] = result
	Enqueue(cmd, args, options)
EndFunction

float[] Function CommandGlobals()
	float[] args = new float[8]
	args[0] = GO_ArgGold.GetValue()
	args[1] = GO_ArgSchool.GetValue()
	args[2] = GO_ArgGrade.GetValue()
	args[3] = GO_ArgIndex.GetValue()
	args[4] = GO_ArgMarker.GetValue()
	args[5] = GO_ArgDays.GetValue()
	return args
EndFunction

Function Enqueue(int cmd, float[] args, int[] options, string story = "", int journal = 0)
	if !cmdQueue
		cmdQueue = new int[16]
	endif
	if !cmdArgs
		; Convert any still-queued stage commands from an older save.
		cmdArgs = new float[128]
		cmdOptions = new int[64]
		float[] oldArgs = CommandGlobals()
		int j = 0
		while j < cmdCount
			SaveCommandArgs(j, oldArgs, options)
			j += 1
		endwhile
	endif
	if cmdCount >= cmdQueue.Length
		Log("command queue full: " + cmd + " dropped")
		return
	endif
	if cmd == CMD_GRADE && (args[1] < 1 || args[1] > 6 || args[2] < 1 || args[2] > 3)
		Log("grade skipped: missing or invalid school or this ending's result")
		return
	endif
	if story != "" || journal != 0
		if !cmdBookingStories
			cmdBookingStories = new string[16]
			cmdBookingJournals = new int[16]
		endif
		cmdBookingStories[cmdCount] = story
		cmdBookingJournals[cmdCount] = journal
	endif
	cmdQueue[cmdCount] = cmd
	SaveCommandArgs(cmdCount, args, options)
	cmdCount += 1
	RegisterForSingleUpdate(1.0)
EndFunction

Function SaveCommandArgs(int slot, float[] args, int[] options)
	int i = 0
	while i < args.Length
		cmdArgs[slot * 8 + i] = args[i]
		i += 1
	endwhile
	i = 0
	while i < options.Length
		cmdOptions[slot * 4 + i] = options[i]
		i += 1
	endwhile
EndFunction

Function DrainCommands()
	if draining
		return
	endif
	draining = true
	; Swap the whole queue before the first latent command. New commands get their own buffer.
	int n = cmdCount
	int[] commands = cmdQueue
	float[] args = cmdArgs
	int[] options = cmdOptions
	string[] stories = cmdBookingStories
	int[] journals = cmdBookingJournals
	cmdBookingStories = None
	cmdBookingJournals = None
	cmdQueue = None
	cmdArgs = None
	cmdOptions = None
	cmdCount = 0
	int i = 0
	while i < n
		if args
			string story = ""
			int journal = 0
			if stories
				story = stories[i]
				journal = journals[i]
			endif
			RunCommand(commands[i], args, i * 8, options, i * 4, story, journal)
		else
			float[] oldArgs = CommandGlobals()
			int[] oldOptions = new int[4]
			ReadInvisibilityArgs(commands[i], oldArgs, oldOptions)
			RunCommand(commands[i], oldArgs, 0, oldOptions, 0)
		endif
		i += 1
	endwhile
	draining = false
	if cmdCount > 0
		RegisterForSingleUpdate(1.0)
	endif
EndFunction

Function CaptureEndingCommands(bool completed = true)
	mailboxPending = false
	int school = endingExamSchool
	int result = endingExamResult
	int sameStoryRace = endingRaceResult
	endingExamSchool = 0
	endingExamResult = 0
	endingRaceResult = 0
	; Completed endings reach here on the update after the DLL has applied onEnd.flags.
	int forced = TakeFlag("osvg.exam.grade")
	int cap = TakeFlag("osvg.exam.cap")
	int gradeSchool = TakeFlag("osvg.arg.school")
	int explicitGrade = TakeFlag("osvg.arg.grade")
	if result == 0
		result = sameStoryRace
	endif
	if result > 0
		if forced >= 1 && forced <= 3
			result = forced
		endif
		if cap >= 1 && result > cap
			result = cap
		endif
	endif
	bool handledGrade = false
	if completed
		handledGrade = ReadMailbox(school, result, gradeSchool, explicitGrade)
	endif
	if !handledGrade && school > 0
		QueueExamCommand(CMD_GRADE, school, result)
	endif
EndFunction

Function DiscardWeatherMailbox()
	if OStimVN.GetFlag("osvg.do") == CMD_WEATHER
		OStimVN.SetFlag("osvg.do", 0)
	endif
	if OStimVN.GetFlag("osvg.do2") == CMD_WEATHER
		OStimVN.SetFlag("osvg.do2", 0)
	endif
	if OStimVN.GetFlag("osvg.do3") == CMD_WEATHER
		OStimVN.SetFlag("osvg.do3", 0)
	endif
	TakeFlag("osvg.arg.weather")
	TakePackedString("osvg.arg.weather.story.")
EndFunction

bool Function ReadMailbox(int raceSchoolAtEnd, int result, int gradeSchool, int explicitGrade)
	int first = TakeFlag("osvg.do")
	int second = TakeFlag("osvg.do2")
	int third = TakeFlag("osvg.do3")
	if first <= 0 && second <= 0 && third <= 0
		return false
	endif
	float[] args = CommandGlobals()
	int[] options = new int[4]
	string story = ""
	int journal = 0
	bool hasGrade = first == CMD_GRADE || second == CMD_GRADE || third == CMD_GRADE
	if hasGrade
		args[1] = gradeSchool
		if gradeSchool == 0
			args[1] = raceSchoolAtEnd
		endif
		args[2] = explicitGrade
		if explicitGrade == 0
			args[2] = result
		endif
	else
		args[1] = SaveMailArg(gradeSchool, GO_ArgSchool)
		args[2] = SaveMailArg(explicitGrade, GO_ArgGrade)
	endif
	if first == CMD_PAY || second == CMD_PAY || third == CMD_PAY
		args[0] = SaveMailArg(TakeFlag("osvg.arg.gold"), GO_ArgGold)
	endif
	int index = TakeFlag("osvg.arg.index")
	int marker = TakeFlag("osvg.arg.marker")
	if first == CMD_MOVE || second == CMD_MOVE || third == CMD_MOVE
		if marker == 0
			marker = args[4] as int
		endif
		if marker < 1 || marker > 2
			ReadBookingOptions(options)
			if options[3] > 0 || (marker >= 4 && marker <= 12)
				story = TakeBookingStory()
				journal = TakeFlag("osvg.arg.journal")
			endif
		endif
	endif
	if options[3] != 0
		args[3] = index
		args[4] = marker
	else
		args[3] = SaveMailArg(index, GO_ArgIndex)
		args[4] = SaveMailArg(marker, GO_ArgMarker)
	endif
	args[5] = SaveMailArg(TakeFlag("osvg.arg.days"), GO_ArgDays)
	if first == CMD_INVIS_ON || first == CMD_INVIS_OFF || second == CMD_INVIS_ON || second == CMD_INVIS_OFF || third == CMD_INVIS_ON || third == CMD_INVIS_OFF
		ReadInvisibilityArgs(CMD_INVIS_ON, args, options)
	endif
	int weatherIndex = 0
	string weatherStory = ""
	if first == CMD_WEATHER || second == CMD_WEATHER || third == CMD_WEATHER
		weatherIndex = TakeFlag("osvg.arg.weather")
		weatherStory = TakePackedString("osvg.arg.weather.story.")
	endif
	EnqueueEndingCommand(first, args, options, story, journal, weatherIndex, weatherStory)
	EnqueueEndingCommand(second, args, options, story, journal, weatherIndex, weatherStory)
	EnqueueEndingCommand(third, args, options, story, journal, weatherIndex, weatherStory)
	return hasGrade
EndFunction

Function EnqueueEndingCommand(int cmd, float[] args, int[] options, string story, int journal, int weatherIndex, string weatherStory)
	if cmd == CMD_WEATHER
		float[] weatherArgs = new float[8]
		weatherArgs[0] = weatherIndex
		weatherArgs[1] = effectEpoch
		Enqueue(cmd, weatherArgs, options, weatherStory)
	elseif cmd > 0
		Enqueue(cmd, args, options, story, journal)
	endif
EndFunction

float Function SaveMailArg(int v, GlobalVariable g)
	if v != 0
		g.SetValue(v)
		return v
	endif
	return g.GetValue()
EndFunction

int Function TakeFlag(string flagName)
	int value = OStimVN.GetFlag(flagName)
	if value != 0
		OStimVN.SetFlag(flagName, 0)
	endif
	return value
EndFunction

Function ReadInvisibilityArgs(int cmd, float[] args, int[] options)
	if cmd == CMD_INVIS_ON || cmd == CMD_INVIS_OFF
		args[6] = TakeFlag("osvg.arg.actor")
		args[7] = TakeFlag("osvg.arg.alpha")
		options[0] = TakeFlag("osvg.arg.fx")
	endif
EndFunction

Function RunCommand(int cmd, float[] args, int at, int[] options, int opt, string story = "", int journal = 0)
	Log("command " + cmd)
	int school = args[at + 1] as int
	int idx = args[at + 3] as int
	int marker = args[at + 4] as int
	if cmd == CMD_PAY
		int gold = args[at] as int
		if gold <= 0
			gold = 100
		endif
		PlayerRef.AddItem(Gold001, gold)
	elseif cmd == CMD_ITEM
		Form item = ListAt(GO_Items, idx)
		Spell mark = item as Spell
		if mark
			PlayerRef.AddSpell(mark, false)
		elseif item
			PlayerRef.AddItem(item, 1)
		endif
	elseif cmd == CMD_GRADE
		CommitExam(school, args[at + 2] as int)
	elseif cmd == CMD_REWARD
		if pendingRewardSchool > 0
			Reward(pendingRewardSchool, pendingRewardGrade)
			pendingRewardSchool = 0
			pendingRewardGrade = -1
		else
			int r2 = args[at + 2] as int
			if r2 < 1 || r2 > 3
				r2 = OStimVN.GetFlag("osvg.col.grade." + SchoolKey(school)) + 1
			endif
			Reward(school, r2 - 1)
		endif
	elseif cmd == CMD_SPECIALIZE
		if school >= 1 && school <= 6
			GO_ColSpecialization.SetValue(school)
			OStimVN.SetFlag("osvg.col.spec", school)
		endif
	elseif cmd == CMD_KILL || cmd == CMD_WITNESS
		Log("command " + cmd + " is a hook for the Dark Brotherhood quests: not built yet")
	elseif cmd == CMD_MOVE && (options[opt + 3] != 0 || (marker >= 4 && marker <= 12))
		ScheduleBooking(marker, options[opt + 3], idx, options[opt + 1], options[opt + 2], story, journal)
	elseif cmd == CMD_MOVE || cmd == CMD_ENABLE
		ObjectReference r3 = ListAt(GO_Refs, idx) as ObjectReference
		if r3
			if cmd == CMD_ENABLE
				r3.Enable()
			endif
			if cmd == CMD_MOVE && marker == 3
				ScheduleMiddenVisit(r3 as Actor)
			elseif cmd == CMD_MOVE && marker == -1
				if bookCount > 0 && bookGuests.Find(r3 as Actor) >= 0
					CloseBooking()
				endif
				if r3 == middenGuest
					middenReturnRequested = true
				endif
			elseif cmd == CMD_MOVE && idx == 1 && (marker == 1 || marker == 2)
				MoveAelaForHunt(r3 as Actor, marker)
			else
				MoveNearTarget(r3, marker)
			endif
		endif
	elseif cmd == CMD_DISABLE
		ObjectReference r4 = ListAt(GO_Refs, idx) as ObjectReference
		if r4
			r4.Disable()
		endif
	elseif cmd == CMD_SUMMON
		int summonMarker = marker
		if idx == 3 && summonMarker == -1
			BeginDrevisDoubleStory("osvg-col-f-drevis-double")
		else
			SummonActor(idx, summonMarker)
		endif
	elseif cmd == CMD_DISMISS
		DismissSummon()
	elseif cmd == CMD_INVIS_ON || cmd == CMD_INVIS_OFF
		RunInvisibility(cmd == CMD_INVIS_ON, args[at + 6] as int, args[at + 7] as int, options[opt])
	elseif cmd == CMD_RANDOM
		int top = GO_RandMax.GetValue() as int
		if top < 2
			top = 2
		endif
		int v = Utility.RandomInt(1, top)
		GO_Rand.SetValue(v)
		OStimVN.SetFlag("osvg.rand", v)
	elseif cmd == CMD_GIFT
		if pendingGiftSchool > 0
			Gift(pendingGiftSchool)
			pendingGiftSchool = 0
		else
			Gift(school)
		endif
	elseif cmd == CMD_PERK
		Game.AddPerkPoints(1)
		Debug.Notification("You gained a perk point.")
	elseif cmd == CMD_STORM_MARK
		PlayerRef.AddSpell(CollegeReward(1) as Spell)
	elseif cmd == CMD_INCORRIGIBLE
		PlayerRef.AddPerk(CollegeReward(3) as Perk)
	elseif cmd == CMD_CONTRACT_SUMMON
		PlayerRef.AddSpell(CollegeReward(4) as Spell)
	elseif cmd == CMD_RESONANCE
		PlayerRef.AddPerk(CollegeReward(5) as Perk)
		OStimVN.SetFlag("osvg.col.reward.resonance", 1)
		ActivateResonance()
	elseif cmd == CMD_MAIL
		PushMail(idx, args[at + 5])
	elseif cmd == CMD_UNMAIL
		DropMail(idx)
	elseif cmd == CMD_WEATHER
		if args[at + 1] as int == effectEpoch
			if story == "" || OStimVN.GetScriptStory(story) == ""
				OStimVN.SetFlag("osvg.weather.fail", 1)
			else
				ForceStoryWeather(args[at] as int, story, true)
			endif
		endif
	elseif cmd == CMD_REPORT
		Debug.Notification("College: credits " + GO_ColCredits.GetValue() as int + ", exams " + GO_ColExamNights.GetValue() as int + ", reputation " + GO_ColRep.GetValue() as int + ", last race " + GO_RaceResult.GetValue() as int)
	else
		Log("unknown command " + cmd)
	endif
EndFunction

;
; Invisibility (stages 350 on / 360 off, osvg.do 350 / 360). Arguments are flags, read and cleared here:
;   osvg.arg.actor  0 or absent = the player, -1 = the last partner, -2 = the last summon, N = GO_Refs[N] (an Actor)
;   osvg.arg.alpha  percent of visibility while invisible, 1..100 (absent = 15)
;   osvg.arg.fx     1 = also add the real effect (GO_InvisSpell, an Invisibility ability: NPCs stop detecting the
;                   actor; an ability is not dispelled by activating, casting or a scene). 0/absent = alpha only
; A separate actor flag because GO_ArgIndex keeps its last value between commands.
Function RunInvisibility(bool on, int who, int pct, int fx)
	Actor a = PlayerRef
	if who == -1
		a = LastPartner
	elseif who == -2
		a = LastSummon
	elseif who > 0
		a = ListAt(GO_Refs, who) as Actor
	endif
	if !a
		Log("invisibility: no actor for osvg.arg.actor " + who)
		return
	endif
	float alpha = 0.15
	if pct >= 1 && pct <= 100
		alpha = pct / 100.0
	endif
	SetInvisible(a, on, alpha, fx > 0)
EndFunction

Function SetInvisible(Actor a, bool on, float alpha, bool withEffect)
	if !a
		return
	endif
	if !invisActors
		invisActors = new Actor[8]
	endif
	int slot = invisActors.Find(a)
	if on && slot < 0
		if invisCount >= invisActors.Length
			return
		endif
		invisActors[invisCount] = a
		invisCount += 1
	elseif !on
		if slot < 0
			return
		endif
		; Consume ownership before touching the actor, so later end/load callbacks do not repeat it.
		invisCount -= 1
		invisActors[slot] = invisActors[invisCount]
		invisActors[invisCount] = None
	endif
	Spell sp = Game.GetFormFromFile(0x82D, "GuildOverhaul.esp") as Spell
	if on
		if withEffect && sp
			a.AddSpell(sp, false)
		endif
		a.SetAlpha(alpha, true)
	else
		if sp
			a.RemoveSpell(sp)
		endif
		a.SetAlpha(1.0, true)
		a.QueueNiNodeUpdate()
	endif
EndFunction

Function RestoreAllInvisible()
	while invisCount > 0
		Actor a = invisActors[invisCount - 1]
		if a
			SetInvisible(a, false, 1.0, false)
		else
			invisCount -= 1
		endif
	endwhile
EndFunction

Function MoveNearTarget(ObjectReference r, int marker)
	ObjectReference at = ListAt(GO_Markers, marker) as ObjectReference
	if at
		r.MoveTo(at)
	else
		r.MoveTo(PlayerRef, 120.0, 0.0, 0.0)
	endif
	Actor a = r as Actor
	if a
		a.EvaluatePackage()
	endif
EndFunction

; The wait quest owns only Aela's temporary package. Its alias fills each time the hunt starts.
Function MoveAelaForHunt(Actor aela, int marker)
	Quest waitQuest = Game.GetFormFromFile(0x830, "GuildOverhaul.esp") as Quest
	ObjectReference target = ListAt(GO_Markers, marker) as ObjectReference
	if !aela || !waitQuest || !target
		Log("Aela hunt move skipped: missing actor, marker, or wait quest")
		return
	endif
	if waitQuest.IsRunning()
		waitQuest.Stop()
	endif
	if marker == 1
		aelaCaughtStarted = false
		StowAelaHuntLight(aela)
	endif
	aela.MoveTo(target)
	if marker == 1
		if !waitQuest.Start()
			RestoreAelaHuntLight(aela)
			Log("Aela hunt: wait quest failed to start")
		endif
	else
		RestoreAelaHuntLight(aela)
	endif
	aela.EvaluatePackage()
	Log("Aela hunt: moved to marker " + marker)
EndFunction

Function StowAelaHuntLight(Actor aela)
	if aelaHuntLightBusy || aelaHuntRestorePending
		return
	endif
	aelaHuntLightBusy = true
	Form equipped = aela.GetEquippedObject(0) ; SKSE: 0 is the left hand
	int index = aela.GetNumItems()
	; Walk backwards because removing a stack changes the inventory indices.
	while index > 0 && !aelaHuntRestorePending
		index -= 1
		Form item = aela.GetNthForm(index)
		if item && item.GetType() == 31 ; LIGH: portable lights in an actor inventory are torches
			if !aelaHuntLightHold
				Form chestBase = Game.GetFormFromFile(0xF8478, "Skyrim.esm") ; TreasChestSmallEMPTYNoRespawn
				if chestBase
					aelaHuntLightHold = aela.PlaceAtMe(chestBase, 1, true, true)
				endif
				if !aelaHuntLightHold
					Log("Aela hunt: could not create torch holding chest")
					aelaHuntLightBusy = false
					return
				endif
			endif
			int count = aela.GetItemCount(item)
			if count > 0
				if item == equipped
					aelaHuntLight = item
					aela.UnequipItem(item, false, true)
				endif
				aela.RemoveItem(item, count, true, aelaHuntLightHold)
				Log("Aela hunt: moved " + count + " of " + item + " to the holding chest")
			endif
		endif
	endwhile
	aelaHuntLightBusy = false
EndFunction

Function RestoreAelaHuntLight(Actor aela)
	aelaHuntRestorePending = true
	if !aela || aelaHuntLightBusy
		return
	endif
	aelaHuntLightBusy = true
	ObjectReference hold = aelaHuntLightHold
	if hold
		hold.RemoveAllItems(aela, true, true)
		if hold.GetNumItems() > 0
			aelaHuntLightBusy = false ; leave the chest available for the next update to retry
			return
		endif
		aelaHuntLightHold = None
		hold.Delete()
		Log("Aela hunt: returned held torches")
	endif
	Form lightItem = aelaHuntLight
	aelaHuntLight = None
	aelaCaughtStarted = false
	if lightItem && !aela.IsDead() && !aela.IsDisabled() && !aela.GetEquippedObject(0) && aela.GetItemCount(lightItem) > 0
		aela.EquipItem(lightItem, false, true)
		Log("Aela hunt: restored light " + lightItem)
	endif
	aelaHuntRestorePending = false
	aelaHuntLightBusy = false
EndFunction

bool Function IsCaughtStory(string story)
	return story == "osvg-cmp-caught" || StringUtil.Find(story, "osvg-cmp-caught-") == 0
EndFunction

; One timed Midden visit at a time. Hold the actor with the same package Aela's wait quest uses.
Function ScheduleMiddenVisit(Actor guest)
	if middenGuest && middenGuest == guest
		return
	endif
	if middenGuest || bookCount > 0 || !CollegeGuestAvailable(guest, 3)
		ReportMiddenFailure(guest)
		return
	endif
	float now = Utility.GetCurrentGameTime()
	float day = Math.Floor(now)
	if now >= day + 22.0 / 24.0
		day += 1.0
	endif
	middenStarts = day + 20.0 / 24.0
	middenEnds = day + 22.0 / 24.0
	middenReturnRequested = false
	middenGuest = guest
	middenGuardNext = 0.0
	OStimVN.SetFlag("osvg.book.fail", 0)
	Log("Midden visit booked for " + guest)
EndFunction

Function UpdateMiddenVisit()
	Actor guest = middenGuest
	float now = Utility.GetCurrentGameTime()
	Quest waitQuest = Game.GetFormFromFile(0x832, "GuildOverhaul.esp") as Quest
	ObjectReference midden = ListAt(GO_Markers, 3) as ObjectReference
	GlobalVariable gate = Game.GetFormFromFile(0x833, "GuildOverhaul.esp") as GlobalVariable
	float realNow = Utility.GetCurrentRealTime()
	if realNow >= middenGuardNext
		middenGuardNext = realNow + 30.0
		middenGuardPassed = CollegeQuestAllowsGuest(guest, 3)
	endif
	bool available = GuestCanTravel(guest) && middenGuardPassed
	bool returning = middenReturnRequested || now >= middenEnds || !waitQuest || !midden || !available
	if !middenReturnRequested && (!available || !waitQuest || !midden || (middenLoadCheck && now >= middenEnds))
		middenReturnRequested = true
		ReportMiddenFailure(guest)
	endif
	middenLoadCheck = false
	int open = 0
	if returning
		if !OActor.IsInOStim(guest)
			if middenReturnAnchor
				if waitQuest
					waitQuest.Stop()
				endif
				if !guest.IsDead() && !guest.IsDisabled()
					if CollegeQuestAllowsGuest(guest, 3)
						guest.MoveTo(middenReturnAnchor)
					endif
					guest.EvaluatePackage()
				endif
				middenReturnAnchor.Disable()
				middenReturnAnchor.Delete()
				middenReturnAnchor = None
			endif
			middenGuest = None
			Log("Midden visit ended for " + guest)
		endif
	elseif now >= middenStarts && !middenReturnAnchor && !guest.IsInCombat() && !OActor.IsInOStim(guest)
		if !CollegeQuestAllowsGuest(guest, 3)
			middenReturnRequested = true
			ReportMiddenFailure(guest)
		elseif waitQuest.Start()
			ReferenceAlias hold = waitQuest.GetAlias(0) as ReferenceAlias
			if hold
				hold.ForceRefTo(guest)
				if hold.GetReference() == guest && CollegeQuestAllowsGuest(guest, 3)
					middenReturnAnchor = guest.PlaceAtMe(Game.GetForm(0x34), 1, true)
				endif
			endif
			if middenReturnAnchor
				guest.MoveTo(midden)
				guest.EvaluatePackage()
				Log("Midden visit started for " + guest)
			else
				waitQuest.Stop()
				middenReturnRequested = true
				ReportMiddenFailure(guest)
				Log("Midden visit skipped: could not bind guest and save their position")
			endif
		else
			middenReturnRequested = true
			ReportMiddenFailure(guest)
			Log("Midden visit skipped: wait quest could not start")
		endif
	endif
	if !returning && middenReturnAnchor && PlayerRef.GetParentCell() == midden.GetParentCell() && guest.GetParentCell() == midden.GetParentCell()
		if PlayerRef.GetDistance(midden) < 500.0 && guest.GetDistance(midden) < 500.0
			open = 1
		endif
	endif
	if gate && gate.GetValue() != open
		gate.SetValue(open)
	endif
	OStimVN.SetFlag("osvg.at.3", open)
EndFunction

bool Function GuestCanTravel(Actor guest)
	return guest && !guest.IsDead() && !guest.IsDisabled()
EndFunction

bool Function CollegeGuestAvailable(Actor guest, int marker)
	return GuestCanTravel(guest) && CollegeQuestAllowsGuest(guest, marker)
EndFunction

bool Function DuringQuest(string questId, int first, int after)
	Quest q = Quest.GetQuest(questId)
	if !q || !q.IsRunning() || q.IsCompleted()
		return false
	endif
	int stage = q.GetStage()
	return stage >= first && stage < after
EndFunction

bool Function CollegeQuestAllowsGuest(Actor guest, int marker)
	if !guest
		return false
	endif
	int refId = guest.GetFormID()
	bool faralda = refId == 0x01C1A5
	bool colette = refId == 0x01C1A8
	bool mirabelle = refId == 0x01C1B9
	bool nirya = refId == 0x01C1A9
	bool sergius = refId == 0x01C23F
	bool arniel = refId == 0x01C1AB
	bool apprentice = refId == 0x01C1A3 || refId == 0x01C1A4 || refId == 0x01C1A2
	if !(faralda || colette || mirabelle || nirya || sergius || arniel || apprentice)
		return false
	endif
	Quest mg05 = Game.GetFormFromFile(0x01F255, "Skyrim.esm") as Quest
	Quest mg08 = Game.GetFormFromFile(0x01F258, "Skyrim.esm") as Quest
	if mirabelle && mg08.GetStage() >= 10 ; Mirabelle is no longer available after Containment.
		return false
	endif
	if marker != 3 && marker != 6 && mg05.GetStage() >= 20 && mg08.GetStage() < 200
		return false
	endif

	; Quest, inclusive first stage, exclusive end, guest. Grounded in Skyrim.esm and the installed CoW expansion.
	; MG01 bridge test and Magelight escort packages are on Faralda's alias (some records are named Nirya).
	if faralda && DuringQuest("MG01", 10, 40)
		return false
	endif
	; MG01NiryaBridgeWarningScene is an admission-test scene.
	if nirya && DuringQuest("MG01", 20, 30)
		return false
	endif
	; Mirabelle waits from stage 30, then leads MG01TourScene.
	if mirabelle && DuringQuest("MG01", 30, 50)
		return false
	endif
	; MG01 classroom hold packages are eligible earlier, but the ward lesson needs the students at stage 50.
	if apprentice && DuringQuest("MG01", 50, 200)
		return false
	endif
	; MG02 students travel to Saarthal, enter with Tolfdir and participate in MG02TolfdirInstructionScene.
	if apprentice && DuringQuest("MG02", 10, 40)
		return false
	endif
	; Arniel's Saarthal package puts him at the excavation for the enchanted-items objective and amulet handoff.
	if arniel && DuringQuest("MG02", 20, 50)
		return false
	endif
	; MG03FaraldaForcegreetPlayer handles the early College warning before the Fellglow leg.
	if faralda && DuringQuest("MG03", 10, 30)
		return false
	endif
	; MG03EndScene uses Mirabelle and Nirya's stage-60 Hall packages.
	if (mirabelle || nirya) && DuringQuest("MG03", 60, 200)
		return false
	endif
	; MG04UragMirabelleScene and the Augur handoff require Mirabelle during the investigation.
	if mirabelle && DuringQuest("MG04", 30, 50)
		return false
	endif
	; MG05MirabelleDefendPackage begins after the explosion and runs through Containment.
	if mirabelle && DuringQuest("MG05", 20, 200)
		return false
	endif
	; Faralda and Arniel travel to the bridge, then the town, in the MG05 anomaly response.
	if (faralda || arniel) && DuringQuest("MG05", 30, 200)
		return false
	endif
	; MG05TolfdirCourtyardScene has hold packages for Sergius and Nirya before the explosion.
	if (sergius || nirya) && DuringQuest("MG05", 10, 20)
		return false
	endif
	; MG06 places Mirabelle at the barrier from stage 60, then forcegreets at stage 99.
	if mirabelle && DuringQuest("mg06", 60, 200)
		return false
	endif
	; MG07FaraldaGuardBridge / MG07ArnielGuardBridge lead into the two MG07 ending scenes.
	if (faralda || arniel) && DuringQuest("MG07", 20, 200)
		return false
	endif
	; MG08 uses these emergency refs around the bridge response. Its exact script moves are conservatively
	; bounded by the active emergency (10 through 49). Sergius's bridge package ends at 40.
	if (faralda || arniel) && DuringQuest("MG08", 10, 50)
		return false
	endif
	if sergius && DuringQuest("MG08", 10, 40)
		return false
	endif

	; CoW Firebolt instruction and the handoff after the Ice Wraith. Stage 10 is the player's solo test.
	if faralda && (DuringQuest("Cow_Destruction", 5, 10) || DuringQuest("Cow_Destruction", 15, 20))
		return false
	endif
	; CoW spell instruction and the report after the Midden draugr. Stages 10-19 involve Tolfdir and the player.
	if colette && (DuringQuest("Cow_restoration", 5, 10) || DuringQuest("Cow_restoration", 20, 25))
		return false
	endif
	; CoW enchanting handoffs require Sergius before and after the Adara delivery.
	if sergius && (DuringQuest("Cow_enchantment", 30, 32) || DuringQuest("Cow_enchantment", 60, 70))
		return false
	endif
	; Cow_FaraldaBridge / Cow_FollowToMirabelle run through Adara's admission.
	if faralda && DuringQuest("Cow_enchantment", 50, 60)
		return false
	endif
	; Central stage 20 sends the player to Arniel. Later stages only tally teachers' own lessons.
	if arniel && DuringQuest("COW_CentralQuest", 20, 21)
		Quest breathing = Quest.GetQuest("Cow_Breathing")
		if breathing && breathing.GetStage() < 40
			return false
		endif
	endif
	; Cow_Breathing gives Arniel the wait, escort and forcegreet packages through the crystal handoff.
	if arniel && DuringQuest("Cow_Breathing", 1, 40)
		return false
	endif
	; Brelyna's practice has spell-casting scenes and follow-up forcegreets.
	if refId == 0x01C1A4 && DuringQuest("MGRAppBrelyna01", 10, 200)
		return false
	endif
	; MGRArniel04WaitinHallofCountenance and the Keening experiment lock Arniel to the final setup.
	if arniel && DuringQuest("MGRArniel04", 30, 200)
		return false
	endif
	return true
EndFunction

Function ReportBookingFailure(Actor guest = None, int journal = 0)
	OStimVN.SetFlag("osvg.book.fail", 1)
	if guest
		Debug.Notification(guest.GetDisplayName() + " is unavailable for the College meeting.")
	endif
	SetBookingObjective(journal, false)
	Log("College booking refused or dropped for " + guest)
EndFunction

Function SetBookingObjective(int journal, bool displayed)
	if journal > 0
		Quest invite = Game.GetFormFromFile(journal / 65536, "OSVGuildCollege.esp") as Quest
		if invite
			invite.SetObjectiveDisplayed(journal % 65536, displayed)
		endif
	endif
EndFunction

Function ReportMiddenFailure(Actor guest)
	ReportBookingFailure(guest)
	; The legacy dare is tracked with these flags and GO_CollegeAtMidden, with no journal objective.
	if guest && guest.GetFormID() == 0x01C1A3 && (!middenGuest || middenGuest == guest)
		OStimVN.SetFlag("osvg.col.f.jz.dare", 0)
		OStimVN.SetFlag("osvg.col.f.jz.midden", 0)
	endif
EndFunction

Function ScheduleBooking(int marker, int window, int first, int second, int third, string story, int journal)
	if window == -1
		CloseBooking()
		return
	endif
	Actor[] guests = new Actor[3]
	guests[0] = ListAt(GO_Refs, first) as Actor
	int count = 1
	if second != 0
		guests[count] = ListAt(GO_Refs, second) as Actor
		count += 1
	endif
	if third != 0
		guests[count] = ListAt(GO_Refs, third) as Actor
		count += 1
	endif
	if !bookClosing && bookCount == count && bookMarker == marker && bookWindow == window
		int match = 0
		while match < count && bookGuests.Find(guests[match]) >= 0 && guests.Find(guests[match]) == match
			match += 1
		endwhile
		if match == count
			; A save from the first B2 build can learn the expected story on a repeated invite.
			if bookExpectedStory == "" && StringUtil.Find(story, "osvg-col-") == 0
				bookExpectedStory = story
				bookJournal = journal
			endif
			return
		endif
	endif
	if bookCount > 0 || middenGuest || marker < 3 || marker > 12 || window < 1 || window > 2 || StringUtil.Find(story, "osvg-col-") != 0
		if bookCount > 0 && journal == bookJournal
			journal = 0 ; a conflicting invite cannot hide the live booking's objective
		endif
		ReportBookingFailure(guests[0], journal)
		return
	endif
	if !ListAt(GO_Markers, marker) || !Quest.GetQuest("GO_CollegeBookingWait")
		ReportBookingFailure(guests[0], journal)
		return
	endif
	int i = 0
	while i < count
		if !CollegeGuestAvailable(guests[i], marker) || guests.Find(guests[i]) != i
			ReportBookingFailure(guests[i], journal)
			return
		endif
		i += 1
	endwhile

	float now = Utility.GetCurrentGameTime()
	float day = Math.Floor(now)
	float start = day + 6.0 / 24.0
	float finish = day + 20.0 / 24.0
	if window == 2
		start = day + 20.0 / 24.0
		finish = day + 30.0 / 24.0
		if now < day + 6.0 / 24.0
			start -= 1.0
			finish -= 1.0
		endif
	endif
	if now + 1.0 / 24.0 >= finish
		start += 1.0
		finish += 1.0
	endif
	if start < now
		start = now
	endif
	bookStarts = start
	bookEnds = finish
	bookMarker = marker
	bookClosing = false
	bookStory = ""
	bookExpectedStory = story
	bookWindow = window
	bookJournal = journal
	bookIdleDeadline = 0.0
	bookGuardNext = 0.0
	bookGuests = guests
	bookReturn = new ObjectReference[3]
	bookCount = count
	OStimVN.SetFlag("osvg.book.fail", 0)
	OStimVN.SetFlag("osvg.at." + marker, 0)
	SetBookingObjective(journal, true)
	RegisterForSingleUpdate(0.5)
EndFunction

Function CloseBooking()
	if bookCount > 0
		bookClosing = true
		OStimVN.SetFlag("osvg.at." + bookMarker, 0)
		RegisterForSingleUpdate(0.5)
	endif
EndFunction

bool Function StoryMatches(string version, string expected)
	return expected != "" && (version == expected || OStimVN.GetScriptStory(version) == expected)
EndFunction

Function ClaimBooking(string story)
	if bookCount == 0 || bookClosing || !StoryMatches(story, bookExpectedStory)
		return
	endif
	if bookStory != ""
		if bookStory == story
			bookIdleDeadline = 0.0
		endif
		return
	endif
	ObjectReference marker = ListAt(GO_Markers, bookMarker) as ObjectReference
	if !AtBookingMarker(PlayerRef, marker)
		return
	endif
	if OStimVN.GetFlag("osvg.at." + bookMarker) == 1
		bookStory = story ; also covers a spectator or dialogue-only opening
	else
		int thread = OActor.GetThreadID(PlayerRef)
		int i = 0
		while i < bookCount && bookStory == ""
			if bookReturn[i] && thread >= 0 && OActor.GetThreadID(bookGuests[i]) == thread
				bookStory = story
			endif
			i += 1
		endwhile
	endif
	if bookStory != ""
		OStimVN.SetFlag("osvg.at." + bookMarker, 0)
	endif
EndFunction

bool Function AtBookingMarker(ObjectReference who, ObjectReference marker)
	if !who || !marker
		return false
	endif
	; Adjacent exterior cells can share a rendezvous radius; interiors need the same cell.
	if marker.GetWorldSpace()
		return who.GetWorldSpace() == marker.GetWorldSpace() && who.GetDistance(marker) < 500.0
	endif
	return who.GetParentCell() == marker.GetParentCell() && who.GetDistance(marker) < 500.0
EndFunction

Function UpdateBooking()
	float now = Utility.GetCurrentGameTime()
	float realNow = Utility.GetCurrentRealTime()
	Quest holdQuest = Quest.GetQuest("GO_CollegeBookingWait")
	ObjectReference marker = ListAt(GO_Markers, bookMarker) as ObjectReference
	if bookLoadCheck
		bookLoadCheck = false
		bookIdleDeadline = 0.0
		if bookWindow == 0
			bookWindow = 1
			if bookEnds - Math.Floor(bookEnds) < 0.5
				bookWindow = 2
			endif
		endif
		if bookStory != "" && (!StoryMatches(bookStory, bookExpectedStory) || OStimVN.GetPlayingScript() != bookStory)
			bookStory = ""
		endif
	endif

	if !bookClosing && (!holdQuest || !marker || (bookStory == "" && now >= bookEnds))
		ReportBookingFailure(bookGuests[0], bookJournal)
		CloseBooking()
	endif
	bool checkQuests = realNow >= bookGuardNext
	if checkQuests
		bookGuardNext = realNow + 30.0
	endif
	int i = 0
	bool inThread = false
	bool ready = !bookClosing && bookStory == "" && now >= bookStarts
	while i < bookCount && !bookClosing
		Actor guest = bookGuests[i]
		bool guestInThread = OActor.IsInOStim(guest)
		inThread = inThread || guestInThread
		if !GuestCanTravel(guest) || (checkQuests && !CollegeQuestAllowsGuest(guest, bookMarker))
			ReportBookingFailure(guest, bookJournal)
			CloseBooking()
		elseif guestInThread
			ready = false
		elseif bookStory == "" && now >= bookStarts
			bool nearby = AtBookingMarker(guest, marker)
			if !bookReturn[i] && !guest.IsInCombat() && (nearby || now >= bookStarts + 1.0 / 24.0)
				HoldBookedGuest(holdQuest, guest, marker, i, nearby)
			endif
			if !bookReturn[i] || !AtBookingMarker(guest, marker)
				ready = false
			endif
		endif
		i += 1
	endwhile
	if bookStory != "" && !bookClosing
		; End events are authoritative. Recover a missing event only after five minutes with no story or thread.
		if inThread || OActor.IsInOStim(PlayerRef) || OStimVN.GetPlayingScript() == bookStory
			bookIdleDeadline = 0.0
		elseif bookIdleDeadline == 0.0
			bookIdleDeadline = realNow + 300.0
		elseif realNow >= bookIdleDeadline
			ReportBookingFailure(bookGuests[0], bookJournal)
			CloseBooking()
		endif
	endif
	if bookClosing
		RestoreBookedGuests(holdQuest)
	elseif ready && AtBookingMarker(PlayerRef, marker)
		OStimVN.SetFlag("osvg.at." + bookMarker, 1)
	else
		OStimVN.SetFlag("osvg.at." + bookMarker, 0)
	endif
EndFunction

Function HoldBookedGuest(Quest holdQuest, Actor guest, ObjectReference marker, int i, bool nearby)
	ObjectReference anchor = guest.PlaceAtMe(Game.GetForm(0x34), 1, true)
	if anchor
		bookReturn[i] = anchor
		if !holdQuest.IsRunning()
			holdQuest.Start()
		endif
		if holdQuest.IsRunning() && !bookClosing
			ReferenceAlias slot = holdQuest.GetAlias(i) as ReferenceAlias
			if slot && CollegeGuestAvailable(guest, bookMarker)
				slot.ForceRefTo(guest)
				if slot.GetReference() == guest
					if !nearby
						guest.MoveTo(marker, 90.0 * i - 45.0 * (bookCount - 1))
					endif
					guest.EvaluatePackage()
					return
				endif
			endif
		endif
	endif
	ReportBookingFailure(guest, bookJournal)
	CloseBooking()
EndFunction

Function RestoreBookedGuests(Quest holdQuest)
	if holdQuest && holdQuest.IsRunning()
		holdQuest.Stop()
	endif
	int i = 0
	bool occupied = false
	while i < bookCount
		ObjectReference anchor = bookReturn[i]
		Actor guest = bookGuests[i]
		if anchor && OActor.IsInOStim(guest)
			occupied = true
		elseif anchor
			if !guest.IsDead() && !guest.IsDisabled()
				if CollegeGuestAvailable(guest, bookMarker)
					guest.MoveTo(anchor)
				endif
				guest.EvaluatePackage()
			endif
			anchor.Disable()
			anchor.Delete()
			bookReturn[i] = None
		endif
		i += 1
	endwhile
	if occupied
		return
	endif
	bookCount = 0
	bookMarker = 0
	bookStory = ""
	bookExpectedStory = ""
	bookWindow = 0
	bookJournal = 0
	bookGuests = None
	bookReturn = None
EndFunction

; Talk conditions can see globals. Check both actors against the same outdoor anchor.
bool Function UpdateCreekGate()
	Actor aela = ListAt(GO_Refs, 1) as Actor
	if aelaHuntRestorePending
		RestoreAelaHuntLight(aela)
	endif
	Quest waitQuest = Game.GetFormFromFile(0x830, "GuildOverhaul.esp") as Quest
	GlobalVariable gate = Game.GetFormFromFile(0x82F, "GuildOverhaul.esp") as GlobalVariable
	if !waitQuest || !gate
		return aelaHuntRestorePending
	endif
	bool watching = waitQuest.IsRunning()
	if !aelaHuntRestorePending && aela && (aelaHuntLightHold || aelaHuntLight || aelaCaughtStarted) && (!watching || aelaCaughtStarted) && !OActor.IsInOStim(aela)
		RestoreAelaHuntLight(aela)
	endif
	int open = 0
	if watching
		ObjectReference creek = ListAt(GO_Markers, 1) as ObjectReference
		WorldSpace world = PlayerRef.GetWorldSpace()
		if creek && aela && world && creek.GetWorldSpace() == world && aela.GetWorldSpace() == world
			; OStim centers a furniture-free player thread on the player's starting position.
			if PlayerRef.GetDistance(creek) < 150.0 && aela.GetDistance(creek) < 500.0
				open = 1
			endif
		endif
	endif
	if gate.GetValue() != open
		gate.SetValue(open)
	endif
	return watching || aelaHuntLightHold != None || aelaHuntLight != None || aelaCaughtStarted || aelaHuntRestorePending
EndFunction

; ---------------------------------------------------------------------------------------------------------------------
; Morning mail: delayed consequences. Stage 600 queues mail id N for in D days; the first sleep after that releases
; one (the earliest) by setting flag osvg.mail.N to 1. A "wake" start's stories check requires.flags osvg.mail.N and
; clear it with sets. Ids: 1-19 College, 20-39 Companions, 40-59 Thieves, 60-79 Brotherhood, 80-99 shared.
; ---------------------------------------------------------------------------------------------------------------------
Function PushMail(int id, float days)
	if id <= 0
		return
	endif
	if !mailIds
		mailIds = new int[32]
		mailDue = new float[32]
	endif
	DropMail(id)
	if mailCount >= 32
		Log("mail queue full: " + id + " dropped")
		return
	endif
	mailIds[mailCount] = id
	mailDue[mailCount] = Utility.GetCurrentGameTime() + days
	mailCount += 1
	GO_MailPending.SetValue(mailCount)
EndFunction

Function DropMail(int id)
	int i = 0
	while i < mailCount
		if mailIds[i] == id
			RemoveMailAt(i)
		else
			i += 1
		endif
	endwhile
	GO_MailPending.SetValue(mailCount)
EndFunction

Function RemoveMailAt(int i)
	while i < mailCount - 1
		mailIds[i] = mailIds[i + 1]
		mailDue[i] = mailDue[i + 1]
		i += 1
	endwhile
	mailCount -= 1
EndFunction

; Non-College mail retains the legacy one-per-sleep release. College publishes due letters at actual wake.
Event OnSleepStart(float afSleepStartTime, float afDesiredSleepEndTime)
	; Preserve the existing non-College mail dispatch. College uses actual wake time.
	ReleaseMail(afDesiredSleepEndTime, false)
EndEvent

Event OnSleepStop(bool interrupted)
	CollegeDawn()
	ScheduleDawn()
	float now = Utility.GetCurrentGameTime()
	while ReleaseMail(now, true)
		; The ordered wake start chooses the first eligible College story by mail id.
	endwhile
EndEvent

Event OnUpdateGameTime()
	CollegeDawn()
	ScheduleDawn()
EndEvent

float Function DawnClock()
	; GameDaysPassed is the game calendar day. Shift the boundary to 06:00.
	GlobalVariable days = Game.GetForm(0x39) as GlobalVariable
	if days
		return days.GetValue() - 0.25
	endif
	return Utility.GetCurrentGameTime() - 0.25
EndFunction

Function ScheduleDawn()
	float now = DawnClock()
	if !dawnReady
		lastDawn = Math.Floor(now)
		dawnInWinterhold = InWinterhold(PlayerRef.GetCurrentLocation())
		dawnReady = true
	endif
	UnregisterForUpdateGameTime()
	RegisterForSingleUpdateGameTime((Math.Floor(now) + 1.0 - now) * 24.0)
EndFunction

Function CollegeDawn()
	if dawnBusy || !dawnReady
		return
	endif
	dawnBusy = true
	int today = Math.Floor(DawnClock())
	int elapsed = today - lastDawn
	lastDawn = today
	bool here = InWinterhold(PlayerRef.GetCurrentLocation())
	if elapsed > 0 && here && dawnInWinterhold
		UpdateCollegeDays(elapsed)
	endif
	dawnInWinterhold = here
	dawnBusy = false
EndFunction

bool Function InWinterhold(Location here)
	Location winterhold = Game.GetFormFromFile(0x018A51, "Skyrim.esm") as Location
	return here && winterhold && (here == winterhold || winterhold.IsChild(here))
EndFunction

Function CollegeLocationChanged(Location oldPlace, Location newPlace)
	bool wasHere = InWinterhold(oldPlace)
	bool nowHere = InWinterhold(newPlace)
	if wasHere != nowHere
		; Crossing the boundary starts a new interval; travel time belongs to neither visit.
		lastDawn = Math.Floor(DawnClock())
		dawnInWinterhold = nowHere
	endif
EndFunction

Function UpdateCollegeDays(int elapsed)
	if OStimVN.GetFlag("osvg.col.retake.pending") == 1
		int retakeDawns = OStimVN.GetFlag("osvg.col.retake.dawns") + elapsed
		if retakeDawns > 4
			retakeDawns = 4
		endif
		OStimVN.SetFlag("osvg.col.retake.dawns", retakeDawns)
	endif
	if OStimVN.GetFlag("osvg.col.colette.visited") == 1
		OStimVN.SetFlag("osvg.col.colette.visited", 2)
	endif
	if OStimVN.GetFlag("osvg.col.alt.n") == 2 && OStimVN.GetFlag("osvg.col.alt.skipped") == 0
		int waitDays = OStimVN.GetFlag("osvg.col.alt.wait") + elapsed
		OStimVN.SetFlag("osvg.col.alt.wait", waitDays)
		if waitDays >= 3
			OStimVN.SetFlag("osvg.col.alt.skipped", 1)
		endif
	endif
	if OStimVN.GetFlag("osvg.col.exams") >= 2 && OStimVN.GetFlag("osvg.col.alt.colstay") == 0 && OStimVN.GetFlag("osvg.col.alt.colgone") == 0
		int coldays = OStimVN.GetFlag("osvg.col.alt.coldays") + elapsed
		OStimVN.SetFlag("osvg.col.alt.coldays", coldays)
		if coldays >= 5 && OStimVN.GetFlag("osvg.col.alt.letter") == 0
			OStimVN.SetFlag("osvg.col.alt.letter", 1)
			OStimVN.SetFlag("osvg.mail.8", 1)
		endif
		if coldays >= 8
			OStimVN.SetFlag("osvg.col.alt.colgone", 1)
		endif
	endif
	int cooldown = OStimVN.GetFlag("osvg.col.led.cooldown") - elapsed
	if cooldown < 0
		cooldown = 0
	endif
	OStimVN.SetFlag("osvg.col.led.cooldown", cooldown)
EndFunction

bool Function ReleaseMail(float upTo, bool college)
	int best = -1
	int i = 0
	while i < mailCount
		bool collegeId = mailIds[i] >= 1 && mailIds[i] <= 19
		if collegeId == college && mailDue[i] <= upTo && OStimVN.GetFlag("osvg.mail." + mailIds[i]) == 0
			if best < 0 || mailDue[i] < mailDue[best]
				best = i
			endif
		endif
		i += 1
	endwhile
	if best < 0
		return false
	endif
	int id = mailIds[best]
	RemoveMailAt(best)
	GO_MailPending.SetValue(mailCount)
	OStimVN.SetFlag("osvg.mail." + id, 1)
	Log("mail " + id + " released")
	return true
EndFunction

; ---------------------------------------------------------------------------------------------------------------------
; Harmless in-scene effects on fx_* beats (no hostile spells: combat ends OStim). More kinds: hooks via GO_Fx.
; ---------------------------------------------------------------------------------------------------------------------
Function PlayFx(string story, string beat)
	if OStimVN.GetPlayingScript() != story
		return
	endif
	if effectStory != story
		if effectStory != ""
			RestoreBeatEffects()
		endif
		effectStory = story
	endif
	RegisterForSingleUpdate(2.0)
	if StringUtil.Find(beat, "fx_shake") == 0
		Game.ShakeCamera(None, 0.35, 1.0)
	elseif beat == "fx_strike"
		Sound thunder = Game.GetFormFromFile(0xE7522, "Skyrim.esm") as Sound
		if thunder
			thunder.Play(PlayerRef)
		endif
		ApplyStoryVisual(0, 0x10FBE7, 0.35)
		Game.ShakeCamera(None, 0.55, 0.75)
	elseif beat == "fx_eye"
		ApplyStoryVisual(1, 0x1018F7, 0.3)
		Game.ShakeCamera(None, 0.25, 1.25)
	elseif beat == "fx_heat"
		ApplyStoryVisual(2, 0x10FBEB, 0.25)
		Game.ShakeCamera(None, 0.15, 0.35)
	elseif beat == "fx_invis_on" || beat == "fx_invis_off"
		int target = TakeFlag("osvg.fx.invis.actor")
		if target == 0
			target = -2
		endif
		Actor partner = StoryActor(target)
		if partner
			SetInvisible(partner, beat == "fx_invis_on", 0.0, true)
		endif
	elseif StringUtil.Find(beat, "fx_weather_") == 0
		ForceStoryWeather(StringUtil.Substring(beat, 11) as int, story)
	elseif beat == "fx_body_check"
		RefreshBodyPlayer(TakeFlag("osvg.fx.body.preset"))
	elseif beat == "fx_body_player"
		int preset = TakeFlag("osvg.fx.body.preset")
		ApplyStoryBody(PlayerRef, preset)
	elseif StringUtil.Find(beat, "fx_body_") == 0
		int bodyTarget = TakeFlag("osvg.fx.body.actor")
		if bodyTarget == 0
			bodyTarget = -2
		endif
		ApplyStoryBody(StoryActor(bodyTarget), StringUtil.Substring(beat, 8) as int)
	endif
	int handle = ModEvent.Create("GO_Fx")
	if handle
		ModEvent.PushString(handle, beat)
		ModEvent.Send(handle)
	endif
EndFunction

; Beat targets: -2 = first NPC in this thread, -3 = second, etc.
; With a GO_Refs index the named actor must also be in the current thread.
Actor Function StoryActor(int target)
	if !OActor.IsInOStim(PlayerRef)
		return None
	endif
	int threadId = OActor.GetThreadID(PlayerRef)
	if target > 0
		Actor indexed = ListAt(GO_Refs, target) as Actor
		if indexed && OActor.IsInOStim(indexed) && OActor.GetThreadID(indexed) == threadId
			return indexed
		endif
		return None
	endif
	Actor[] actors = OThread.GetActors(threadId)
	int i = 0
	int slot = -2
	while i < actors.Length
		Actor candidate = actors[i]
		if candidate && candidate != PlayerRef
			if slot == target
				return candidate
			endif
			slot -= 1
		endif
		i += 1
	endwhile
	return None
EndFunction

Function ApplyStoryVisual(int slot, int id, float intensity)
	if !storyVisuals
		storyVisuals = new ImageSpaceModifier[3]
	endif
	ImageSpaceModifier visual = Game.GetFormFromFile(id, "Skyrim.esm") as ImageSpaceModifier
	if visual
		storyVisuals[slot] = visual
		visual.Apply(intensity)
	endif
EndFunction

Function RestoreBeatEffects()
	effectStory = ""
	int i = 0
	while i < storyVisuals.Length
		ImageSpaceModifier visual = storyVisuals[i]
		if visual
			storyVisuals[i] = None
			visual.Remove()
		endif
		i += 1
	endwhile
	RestoreAllInvisible()
	RestoreBodies()
EndFunction

Function ClearBeatArguments()
	TakeFlag("osvg.fx.invis.actor")
	TakeFlag("osvg.fx.body.actor")
	TakeFlag("osvg.fx.body.preset")
EndFunction

Function RestoreStoryEffects()
	RestoreBeatEffects()
	RestoreWeather()
EndFunction

Function ForceStoryWeather(int index, string story, bool pending = false)
	FormList weathers = Game.GetFormFromFile(0x851, "GuildOverhaul.esp") as FormList
	Weather requested = ListAt(weathers, index) as Weather
	; Base Papyrus exposes no getter for the engine's override slot. Honor
	; weather owners that publish this cooperative lock before forcing weather.
	if !requested || OStimVN.GetFlag("osvg.weather.external") != 0
		OStimVN.SetFlag("osvg.weather.fail", 1)
		return
	endif
	if ownedWeather
		if ownedWeather == requested && StoryMatches(story, weatherExpectedStory)
			OStimVN.SetFlag("osvg.weather.fail", 0)
			return
		endif
		OStimVN.SetFlag("osvg.weather.fail", 1)
		return
	endif
	ownedWeather = requested
	weatherExpectedStory = story
	if pending
		weatherExpires = Utility.GetCurrentGameTime() + 1.0
		RegisterForSingleUpdate(2.0)
	endif
	OStimVN.SetFlag("osvg.weather.fail", 0)
	requested.ForceActive(true)
EndFunction

Function RestoreWeather()
	if !ownedWeather
		return
	endif
	ownedWeather = None
	weatherExpectedStory = ""
	weatherExpires = 0.0
	if OStimVN.GetFlag("osvg.weather.external") == 0
		Weather.ReleaseOverride()
	endif
EndFunction

Function RefreshBodyPlayer(int shape = 1)
	int ready = 0
	if shape == 0
		shape = 1
	endif
	if (shape == 1 || shape == 2) && SKSE.GetPluginVersion("OBody") > 0
		string[] presets = OBodyNative.GetAllPossiblePresets(PlayerRef)
		string original = OBodyNative.GetPresetAssignedToActor(PlayerRef)
		if original != "" && presets.Find(original) >= 0 && FindBodyPreset(presets, shape, original) != ""
			ready = 1
		endif
	endif
	OStimVN.SetFlag("osvg.body.player.ok", ready)
EndFunction

string Function FindBodyPreset(string[] presets, int shape, string original)
	string preferred = BodyFullPreset
	string fallback = "hourglass"
	string second = "full"
	if shape == 2
		preferred = BodySoftPreset
		fallback = "natural"
		second = "soft"
	endif
	if preferred != "" && preferred != original && presets.Find(preferred) >= 0
		return preferred
	endif
	int i = 0
	while i < presets.Length
		string candidate = presets[i]
		if candidate != original && (StringUtil.Find(candidate, fallback) >= 0 || StringUtil.Find(candidate, second) >= 0)
			return candidate
		endif
		i += 1
	endwhile
	return ""
EndFunction

Function ApplyStoryBody(Actor target, int shape)
	if !target || SKSE.GetPluginVersion("OBody") <= 0
		OStimVN.SetFlag("osvg.body.fail", 1)
		return
	endif
	if shape == 0
		shape = 1
	endif
	if shape != 1 && shape != 2
		OStimVN.SetFlag("osvg.body.fail", 1)
		return
	endif
	string[] presets = OBodyNative.GetAllPossiblePresets(target)
	string original = OBodyNative.GetPresetAssignedToActor(target)
	if !bodyActors
		bodyActors = new Actor[8]
		bodyOriginals = new string[8]
	endif
	int slot = bodyActors.Find(target)
	if slot >= 0
		original = bodyOriginals[slot]
	endif
	if original == "" || presets.Find(original) < 0
		if target == PlayerRef
			OStimVN.SetFlag("osvg.body.player.ok", 0)
		endif
		OStimVN.SetFlag("osvg.body.fail", 1)
		return
	endif
	string desired = FindBodyPreset(presets, shape, original)
	if desired == ""
		OStimVN.SetFlag("osvg.body.fail", 1)
		return
	endif
	bool first = slot < 0
	if first
		slot = bodyActors.Find(None)
		if slot < 0
			OStimVN.SetFlag("osvg.body.fail", 1)
			return
		endif
		bodyOriginals[slot] = original
		bodyActors[slot] = target
	elseif OBodyNative.GetPresetAssignedToActor(target) == desired
		OStimVN.SetFlag("osvg.body.fail", 0)
		return
	endif
	if OBodyNative.AssignPresetToActor(target, desired, true)
		OStimVN.SetFlag("osvg.body.fail", 0)
	else
		if first
			bodyActors[slot] = None
			bodyOriginals[slot] = ""
		endif
		OStimVN.SetFlag("osvg.body.fail", 1)
	endif
EndFunction

Function RestoreBodies()
	int i = 0
	while i < bodyActors.Length
		Actor target = bodyActors[i]
		if target
			string original = bodyOriginals[i]
			bodyActors[i] = None
			bodyOriginals[i] = ""
			if !OBodyNative.AssignPresetToActor(target, original, true)
				Log("body: could not restore " + original + " on " + target)
			endif
		endif
		i += 1
	endwhile
EndFunction

; ---------------------------------------------------------------------------------------------------------------------
; Helpers
; ---------------------------------------------------------------------------------------------------------------------
Function RememberPartner()
	if !OActor.IsInOStim(PlayerRef)
		return
	endif
	Actor[] actors = OThread.GetActors(OActor.GetThreadID(PlayerRef))
	int i = 0
	while i < actors.Length
		if actors[i] && actors[i] != PlayerRef
			LastPartner = actors[i]
			return
		endif
		i += 1
	endwhile
EndFunction

int Function ModeOf(string beat)
	if StringUtil.Find(beat, "race") == 0
		return 1
	elseif StringUtil.Find(beat, "vow") == 0
		return 2
	elseif StringUtil.Find(beat, "window") == 0
		return 3
	endif
	return 0
EndFunction

string Function SchoolName(int school)
	if school == 1
		return "Destruction"
	elseif school == 2
		return "Restoration"
	elseif school == 3
		return "Conjuration"
	elseif school == 4
		return "Alteration"
	elseif school == 5
		return "Illusion"
	elseif school == 6
		return "Enchanting"
	endif
	return ""
EndFunction

string Function SchoolKey(int school)
	if school == 1
		return "destruction"
	elseif school == 2
		return "restoration"
	elseif school == 3
		return "conjuration"
	elseif school == 4
		return "alteration"
	elseif school == 5
		return "illusion"
	elseif school == 6
		return "enchanting"
	endif
	return ""
EndFunction

int Function SchoolOfText(string s)
	int i = 1
	while i <= 6
		if StringUtil.Find(s, SchoolName(i)) >= 0 || StringUtil.Find(s, SchoolKey(i)) >= 0   ; beat ids are lower case
			return i
		endif
		i += 1
	endwhile
	return 0
EndFunction

GlobalVariable Function GradeGlobal(int school)
	if school == 1
		return GO_ColGradeDestruction
	elseif school == 2
		return GO_ColGradeRestoration
	elseif school == 3
		return GO_ColGradeConjuration
	elseif school == 4
		return GO_ColGradeAlteration
	elseif school == 5
		return GO_ColGradeIllusion
	elseif school == 6
		return GO_ColGradeEnchanting
	endif
	return None
EndFunction

Spell Function GiftOf(int school)
	if school == 1
		return GiftDestruction
	elseif school == 2
		return GiftRestoration
	elseif school == 3
		return GiftConjuration
	elseif school == 4
		return GiftAlteration
	elseif school == 5
		return GiftIllusion
	endif
	return None
EndFunction

Form Function ListAt(FormList list, int oneBased)
	if !list || oneBased < 1 || oneBased > list.GetSize()
		return None
	endif
	return list.GetAt(oneBased - 1)
EndFunction

string Function BeforeColon(string s)
	int i = StringUtil.Find(s, ":")
	if i < 0
		return s
	endif
	return StringUtil.Substring(s, 0, i)
EndFunction

string Function AfterColon(string s)
	int i = StringUtil.Find(s, ":")
	if i < 0
		return ""
	endif
	return StringUtil.Substring(s, i + 1)
EndFunction

Actor Function SummonActor(int index, int marker)
	if summonDismissBusy
		return None
	endif
	if (index == 1 || index == 2) && collegeSummonIndex == index && LastSummon && !LastSummon.IsDead() && !LastSummon.IsDisabled() && collegeSummonCell == PlayerRef.GetParentCell()
		return LastSummon
	endif
	Form base = ListAt(GO_SummonBases, index)
	if !base
		return None
	endif
	DismissSummon()
	if LastSummon
		return None ; the previous summon is in a scene or waiting to join
	endif
	ObjectReference at = ListAt(GO_Markers, marker) as ObjectReference
	if !at
		at = PlayerRef
	endif
	Actor summoned = at.PlaceAtMe(base, 1, false, false) as Actor
	if !summoned
		return None
	endif
	LastSummon = summoned
	if index == 1 || index == 2 || index == 4
		collegeSummonIndex = index
		collegeSummonCell = PlayerRef.GetParentCell()
		if index == 4
			collegeAtronachExpires = Utility.GetCurrentGameTime() + 1.0 / 24.0
		else
			OStimVN.SetFlag("osvg.col.conj.index", index)
			OStimVN.SetFlag("osvg.col.conj.summoned", 1)
		endif
		RegisterForSingleUpdate(2.0)
	endif
	if index == 3
		summoned.SetDisplayName("Drevis (double)", true)
	endif
	summoned.IgnoreFriendlyHits(true)
	summoned.StopCombat()
	summoned.EvaluatePackage()
	int tries = 0
	while !summoned.Is3DLoaded() && tries < 20
		Utility.Wait(0.1)
		tries += 1
	endwhile
	if index == 3
		summoned.SetAlpha(0.15, true)
		drevisDouble = summoned
		doubleExpires = Utility.GetCurrentGameTime() + 1.0 / 24.0
		doubleJoinDeadline = 0.0
		doubleUsed = false
		RegisterForSingleUpdate(0.5)
		Log("summoned " + summoned.GetDisplayName() + " " + summoned)
	else
		EffectShader fx = Game.GetFormFromFile(0x000CF79F, "Skyrim.esm") as EffectShader ; HowlSummonWolfFXS
		if !fx
			Debug.Trace("[GuildOverhaul] summon shader HowlSummonWolfFXS (Skyrim.esm 0xCF79F) not found")
		elseif summoned.Is3DLoaded()
			fx.Play(summoned, 2.0)
		else
			Debug.Trace("[GuildOverhaul] summon shader skipped: no 3D after 2 s for " + summoned)
		endif
		Log("summoned " + base)
	endif
	return summoned
EndFunction

; Call from Papyrus before a new three-actor thread. The original is the placed Drevis reference.
int Function StartDrevisDoubleStory(string storyId)
	if draining || updateBusy || doubleStartBusy
		return -1
	endif
	doubleStartBusy = true
	int threadId = BeginDrevisDoubleStory(storyId)
	doubleStartBusy = false
	return threadId
EndFunction

int Function BeginDrevisDoubleStory(string storyId)
	Actor drevis = Game.GetFormFromFile(0x1C1A6, "Skyrim.esm") as Actor
	if !drevis || OActor.IsInOStim(drevis) || OActor.IsInOStim(PlayerRef) || drevis.GetParentCell() != PlayerRef.GetParentCell() || drevis.GetDistance(PlayerRef) >= 500.0
		Log("Drevis double start skipped: Drevis must be nearby and both actors must be out of OStim")
		return -1
	endif
	Actor doubleRef = SummonActor(3, 0)
	int threadId = -1
	if doubleRef
		; A successful request can return before OStim registers the double in its thread.
		doubleJoinDeadline = Utility.GetCurrentRealTime() + 60.0
		threadId = OStimVN.StartScriptWith(storyId, drevis, doubleRef)
		if threadId < 0
			doubleJoinDeadline = 0.0
			DismissSummon()
		endif
	endif
	return threadId
EndFunction

; Stage 340 / before a new summon: disable and delete after the summon leaves OStim.
Function DismissSummon()
	Actor sm = LastSummon
	if !sm || summonDismissBusy
		return
	endif
	if OActor.IsInOStim(sm)
		return   ; never pull the partner out of a running scene (the stage is queued until the player is out anyway)
	endif
	bool isDouble = sm == drevisDouble
	if isDouble
		if !doubleUsed && doubleJoinDeadline > Utility.GetCurrentRealTime()
			return ; protect the pending handoff from a dismiss or replacement command
		endif
		drevisDouble = None
		doubleJoinDeadline = 0.0
		doubleUsed = false
	endif
	summonDismissBusy = true
	ClearCollegeSummon(sm)
	if !isDouble && !sm.IsDisabled() && !sm.IsDead() && sm.Is3DLoaded()
		EffectShader fx = Game.GetFormFromFile(0x000EA8FF, "Skyrim.esm") as EffectShader ; AtronachUnsummonDeathFXS
		if fx
			fx.Play(sm, 1.0)
			Utility.Wait(1.0)
		endif
	endif
	sm.Disable(true)
	sm.Delete()
	summonDismissBusy = false
	if isDouble
		Log("removed Drevis (double)")
	endif
EndFunction

Function ClearCollegeSummon(Actor target)
	if LastSummon != target
		return
	endif
	LastSummon = None
	if collegeSummonIndex == 1 || collegeSummonIndex == 2
		OStimVN.SetFlag("osvg.col.conj.summoned", 0)
	endif
	collegeSummonIndex = 0
	collegeSummonCell = None
	collegeAtronachUsed = false
	collegeAtronachExpires = 0.0
EndFunction

Function RefreshCollegeSummonFlag()
	Actor summoned = LastSummon
	if summoned && collegeSummonIndex == 0 && summoned != drevisDouble
		; Recover the identity of a live dremora from a pre-B2 save.
		Form base = summoned.GetActorBase()
		if base == ListAt(GO_SummonBases, 1)
			collegeSummonIndex = 1
		elseif base == ListAt(GO_SummonBases, 2)
			collegeSummonIndex = 2
		endif
		collegeSummonCell = summoned.GetParentCell()
	endif
	if summoned && !summoned.IsDead() && !summoned.IsDisabled() && (collegeSummonIndex == 1 || collegeSummonIndex == 2)
		OStimVN.SetFlag("osvg.col.conj.index", collegeSummonIndex)
		OStimVN.SetFlag("osvg.col.conj.summoned", 1)
	else
		OStimVN.SetFlag("osvg.col.conj.summoned", 0)
	endif
EndFunction

Function UpdateCollegeSummon()
	Actor summoned = LastSummon
	if !summoned
		ClearCollegeSummon(None)
		if OStimVN.GetFlag("osvg.col.conj.summoned") != 0
			OStimVN.SetFlag("osvg.col.conj.summoned", 0)
		endif
		return
	endif
	if collegeSummonIndex == 0
		return
	endif
	if OActor.IsInOStim(summoned)
		if collegeSummonIndex == 4
			collegeAtronachUsed = true
		endif
		return
	endif
	if summoned.IsDead() || summoned.IsDisabled() || collegeSummonCell != PlayerRef.GetParentCell()
		DismissSummon()
	elseif collegeSummonIndex == 4 && (collegeAtronachUsed || Utility.GetCurrentGameTime() >= collegeAtronachExpires)
		DismissSummon()
	endif
EndFunction

Form Function CollegeReward(int index)
	FormList rewards = Game.GetFormFromFile(0x850, "GuildOverhaul.esp") as FormList
	return ListAt(rewards, index)
EndFunction

Function CollegeSpellCast(Form castForm)
	Perk charge = CollegeReward(2) as Perk
	if !charge
		return
	endif
	if castForm == CollegeReward(1)
		PlayerRef.AddPerk(charge)
	elseif PlayerRef.HasPerk(charge)
		Spell castSpell = castForm as Spell
		if !castSpell
			return
		endif
		Keyword shock = Game.GetFormFromFile(0x1CEAF, "Skyrim.esm") as Keyword
		int i = 0
		int count = castSpell.GetNumEffects()
		while i < count
			MagicEffect effect = castSpell.GetNthEffectMagicEffect(i)
			if effect && effect.HasKeyword(shock)
				PlayerRef.RemovePerk(charge)
				return
			endif
			i += 1
		endwhile
	endif
EndFunction

Function ActivateResonance()
	Spell resonance = CollegeReward(6) as Spell
	if resonance
		PlayerRef.AddSpell(resonance, false)
		resonanceExpires = Utility.GetCurrentGameTime() + 1.0
		RegisterForSingleUpdate(2.0)
	endif
EndFunction

Function UpdateResonance()
	if resonanceExpires > 0.0 && Utility.GetCurrentGameTime() >= resonanceExpires
		resonanceExpires = 0.0
		Spell resonance = CollegeReward(6) as Spell
		if resonance
			PlayerRef.RemoveSpell(resonance)
		endif
	endif
EndFunction

Function Log(string msg)
	Debug.Trace("[GO_Helper] " + msg)
	if GO_Debug && GO_Debug.GetValue() >= 1.0
		Debug.Notification("GO: " + msg)
	endif
EndFunction
