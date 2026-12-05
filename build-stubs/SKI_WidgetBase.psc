ScriptName SKI_WidgetBase extends Quest
bool Property Ready Auto
string Property HUD_MENU Auto
string Property WidgetRoot Auto
string Property HAnchor Auto
string Property VAnchor Auto
float Property X Auto
float Property Y Auto
float Property Alpha Auto
Event OnWidgetReset()
EndEvent
string Function GetWidgetSource()
	return ""
EndFunction
string Function GetWidgetType()
	return ""
EndFunction
bool Function IsExtending()
	return false
EndFunction
Function FadeTo(float a_alpha, float a_duration)
EndFunction
