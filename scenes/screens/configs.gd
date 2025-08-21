extends Node

func _volume_change(value:float, audio_bus:int) -> void:
	AudioServer.set_bus_volume_db(audio_bus, linear_to_db(value))
