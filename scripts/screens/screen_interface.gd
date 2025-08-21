extends Node2D
class_name ScreenInterface

@export var screen_audio: String = "Main_Music"

@export var screens: Dictionary[StringName, String]

signal close_screen

func get_Audio() -> String:
	return "res://resources/audios/soundtrack/" + screen_audio + ".wav"

func get_NextScreen(inputRef: StringName) -> String:
	var screen_name:String = screens[inputRef]
	
	if !screen_name:
		return "null"
	
	return "res://scenes/screens/" + screen_name + ".tscn"

func set_NextScreen(inputName:StringName, next: String) -> void:
	screens[inputName] = next

func _input(event: InputEvent) -> void:
	if event is not InputEventKey or !event.is_pressed():
		return
	
	var input_match:StringName
	
	for i in screens.keys():
		if InputMap.action_has_event(i, event):
			input_match = screens[i]
			break
	
	emit_signal("close_screen", input_match)
	
