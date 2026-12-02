extends Node
## Capturas para la página de itch.io (no es parte del juego).
## Uso:  godot --path . --resolution 1280x720 -- --test=itch
## Guarda PNG en .godot/test_shots/itch/. No escribe partidas ni manda datos.

const SHOTS := "res://.godot/test_shots/itch"


func _ready() -> void:
	Game.touch_mode = "off"
	Game.slot = 99
	Game.settings_changed.emit()
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(SHOTS))
	get_tree().reload_current_scene()  # el menú se arma con el modo de controles de PC
	await _wait(70)
	await _shot("01_menu")
	# Bosque: vista inicial y acertijo
	Game.level_index = 0
	get_tree().change_scene_to_file("res://scenes/level.tscn")
	await _wait(120)
	var lvl := get_tree().current_scene
	await _shot("02_bosque")
	lvl._start_dialogue(lvl.animals[0])
	await _wait(10)
	lvl.dialogue._show_riddle("")
	await _wait(10)
	await _shot("03_acertijo")
	# Tienda al completar zona
	lvl.dialogue.visible = false
	Game.money = 420
	lvl._show_shop()
	await _wait(10)
	await _shot("04_zona_completada")
	# Otros biomas
	for idx in [3, 6, 7]:
		Game.level_index = idx
		get_tree().change_scene_to_file("res://scenes/level.tscn")
		await _wait(120)
		await _shot("05_bioma_%d" % idx)
	# Final
	lvl = get_tree().current_scene
	Game.total_collected = 1373
	Game.money = 980
	lvl.player.locked = true
	lvl.panel.show_panel("¡Recorrido completado!",
		"Recaudaste en total $%d.\nDinero en mano: $%d.\n\nGracias por jugar el prototipo." % [Game.total_collected, Game.money],
		[{"text": "Volver al menú", "cb": func(): pass}])
	await _wait(10)
	await _shot("06_final")
	print("ITCH SHOTS DONE")
	get_tree().quit()


func _wait(n: int) -> void:
	for i in n:
		await get_tree().process_frame


func _shot(name: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(SHOTS + "/%s.png" % name)
