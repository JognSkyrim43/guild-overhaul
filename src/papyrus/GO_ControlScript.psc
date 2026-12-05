Scriptname GO_ControlScript extends Quest
{Stage commands for OStim VN stories (README.md, "Contract"). GO_Control has "Allow repeated stages", so the same
 stage runs again each time a story sets it (onEnd.quests). Each fragment only queues the command on GO_Helper, which
 runs it once the player is out of OStim. Arguments come from the GO_Arg* globals (onEnd.globals sets them first).}

GO_HelperScript Property Helper Auto

Function Run(int cmd)
	if Helper
		Helper.QueueCommand(cmd)
	else
		Debug.Trace("[GO_Control] no helper: command " + cmd + " lost")
	endif
EndFunction

; stage 100: pay GO_ArgGold
Function Fragment_100()
	Run(100)
EndFunction

; stage 110: item GO_Items[GO_ArgIndex]
Function Fragment_110()
	Run(110)
EndFunction

; stage 120: grade exam GO_ArgSchool / GO_ArgGrade
Function Fragment_120()
	Run(120)
EndFunction

; stage 130: reward GO_ArgSchool / GO_ArgGrade
Function Fragment_130()
	Run(130)
EndFunction

; stage 140: specialization GO_ArgSchool
Function Fragment_140()
	Run(140)
EndFunction

; stage 200: kill (hook)
Function Fragment_200()
	Run(200)
EndFunction

; stage 210: witness (hook)
Function Fragment_210()
	Run(210)
EndFunction

; stage 300: move GO_Refs[GO_ArgIndex] to GO_Markers[GO_ArgMarker]
Function Fragment_300()
	Run(300)
EndFunction

; stage 310: enable + move
Function Fragment_310()
	Run(310)
EndFunction

; stage 320: disable
Function Fragment_320()
	Run(320)
EndFunction

; stage 330: summon GO_SummonBases[GO_ArgIndex]
Function Fragment_330()
	Run(330)
EndFunction

; stage 340: dismiss the summon
Function Fragment_340()
	Run(340)
EndFunction

; stage 350: invisibility on (flags osvg.arg.actor / alpha / fx)
Function Fragment_350()
	Run(350)
EndFunction

; stage 360: invisibility off
Function Fragment_360()
	Run(360)
EndFunction

; stage 400: random 1..GO_RandMax into GO_Rand
Function Fragment_400()
	Run(400)
EndFunction

; stage 500: school gift GO_ArgSchool
Function Fragment_500()
	Run(500)
EndFunction

; stage 510: perk point
Function Fragment_510()
	Run(510)
EndFunction

; stage 600: queue mail GO_ArgIndex in GO_ArgDays
Function Fragment_600()
	Run(600)
EndFunction

; stage 610: cancel mail GO_ArgIndex
Function Fragment_610()
	Run(610)
EndFunction

; stage 900: report
Function Fragment_900()
	Run(900)
EndFunction
