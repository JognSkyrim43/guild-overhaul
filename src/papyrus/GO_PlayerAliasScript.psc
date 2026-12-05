Scriptname GO_PlayerAliasScript extends ReferenceAlias
{GO_Helper's player alias: mod event registrations are lost when a game loads, so the helper registers again.}

Event OnPlayerLoadGame()
	GO_HelperScript h = GetOwningQuest() as GO_HelperScript
	if h
		h.OnGameLoad()
	endif
EndEvent

Event OnLocationChange(Location akOldLoc, Location akNewLoc)
	GO_HelperScript h = GetOwningQuest() as GO_HelperScript
	if h
		h.CollegeLocationChanged(akOldLoc, akNewLoc)
	endif
EndEvent

Event OnSpellCast(Form akSpell)
	GO_HelperScript h = GetOwningQuest() as GO_HelperScript
	if h
		h.CollegeSpellCast(akSpell)
	endif
EndEvent
