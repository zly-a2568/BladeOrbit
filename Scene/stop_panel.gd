extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Volume/BackgroundVolume/HSlider.value=AudioServer.get_bus_volume_db(1)*10.0
	$Volume/SoundVolume/HSlider.value=AudioServer.get_bus_volume_db(2)*10.0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_panel():
	SoundManager.set_background_playing(false)
	show()

func hide_panel():
	SoundManager.set_background_playing(true)
	hide()

func _on_sound_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(2,value*0.1)
	pass # Replace with function body.


func _on_background_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(1,value*0.1)
	pass # Replace with function body.
