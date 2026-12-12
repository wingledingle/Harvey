extends SceneTree
## Style showcase video:
## godot --path . --rendering-driver opengl3 --write-movie out.avi --fixed-fps 30 --script res://tools/style_reel.gd

const STEPS := [
	# [caption, style, action, arg, seconds, framing]
	["Soft (current)", "soft", "emote", "wave", 3.5, "full"],
	["Cel shading", "cel", "emote", "wave", 3.5, "full"],
	["Pixel art", "pixel", "emote", "wave", 3.5, "full"],
	["Hybrid: soft + cel + pixel", "hybrid", "emote", "wave", 3.5, "full"],
	["Soft - talking", "soft", "talk", "", 3.0, "portrait"],
	["Cel - talking", "cel", "talk", "", 3.0, "portrait"],
	["Pixel - talking", "pixel", "talk", "", 3.0, "portrait"],
	["Hybrid - talking", "hybrid", "talk", "", 3.0, "portrait"],
	["Cel - celebrate", "cel", "emote", "celebrate", 2.6, "full"],
	["Pixel - celebrate", "pixel", "emote", "celebrate", 2.6, "full"],
	["Hybrid - celebrate", "hybrid", "emote", "celebrate", 2.6, "full"],
]

var caption: Label


func _initialize() -> void:
	var demo: Node3D = (load("res://demo/demo.tscn") as PackedScene).instantiate()
	root.add_child(demo)
	_run.call_deferred(demo)


func _run(demo) -> void:
	for c in demo.get_children():
		if c is CanvasLayer:
			c.visible = false
	var layer := CanvasLayer.new()
	layer.layer = 5
	root.add_child(layer)
	caption = Label.new()
	caption.add_theme_font_size_override("font_size", 40)
	caption.add_theme_color_override("font_color", Color(0.22, 0.17, 0.32))
	caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caption.set_anchors_preset(Control.PRESET_TOP_WIDE)
	caption.position.y = 40
	layer.add_child(caption)
	var av: HarveyAvatar = demo.avatar
	await create_timer(0.5).timeout
	for s in STEPS:
		caption.text = s[0]
		av.set_style(s[1])
		demo._framing = s[5]
		demo._apply_framing()
		av.stop_speaking()
		match s[2]:
			"emote": av.play_emote(s[3])
			"talk": av.speak_text("Hi! I'm Harvey. Which look do you like best?", s[4])
		await create_timer(s[4]).timeout
		av.set_state("idle")
	quit()
