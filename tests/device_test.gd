extends Node
## Prueba: en modo "auto" los controles táctiles solo aparecen en PC tras tocar con el dedo.
## Uso:  godot --path . -- --test=device   → resultado en .godot/test_shots/device.txt

func _ready() -> void:
	Game.touch_mode = "auto"
	Game.touch_seen = false
	var lines := []
	lines.append("inicio (PC): %s  esperado false" % Game.touch_active())
	var fake := InputEventScreenTouch.new()  # toque simulado desde el ratón
	fake.device = InputEvent.DEVICE_ID_EMULATION
	fake.pressed = true
	Game._track_input_device(fake)
	lines.append("clic de ratón emulado: %s  esperado false" % Game.touch_active())
	var real := InputEventScreenTouch.new()
	real.device = 0
	real.pressed = true
	Game._track_input_device(real)
	lines.append("toque real: %s  esperado true" % Game.touch_active())
	var key := InputEventKey.new()
	key.device = 0
	key.pressed = true
	Game._track_input_device(key)
	lines.append("tecla: %s  esperado false" % Game.touch_active())
	var ok: bool = lines[0].begins_with("inicio (PC): false") and "emulado: false" in lines[1] and "real: true" in lines[2] and "tecla: false" in lines[3]
	lines.append("RESULT: " + ("PASS" if ok else "FAIL"))
	var f := FileAccess.open("res://.godot/test_shots/device.txt", FileAccess.WRITE)
	f.store_string("\n".join(lines))
	f.close()
	get_tree().quit()
