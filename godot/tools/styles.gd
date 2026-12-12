extends SceneTree
## Style comparison renders: godot --path . --rendering-driver opengl3 --script res://tools/styles.gd -- <out_dir>
## Writes <style>_<view>.png for every HarveyAvatar.STYLES entry.

const VIEWS := {
	"full": [Vector3(0, 0.72, 5.3), Vector3(0, 0.72, 0), 30.0],
	"face": [Vector3(0, 1.3, 3.0), Vector3(0, 1.3, 0), 30.0],
	"34": [Vector3(2.4, 1.2, 3.4), Vector3(0, 0.9, 0), 32.0],
}


func _initialize() -> void:
	var demo: Node3D = (load("res://demo/demo.tscn") as PackedScene).instantiate()
	root.add_child(demo)
	_run.call_deferred(demo)


func _run(demo) -> void:
	for c in demo.get_children():
		if c is CanvasLayer:
			c.visible = false
	var av: HarveyAvatar = demo.avatar
	av.auto_blink = false
	av.idle_look_around = false
	await create_timer(1.2).timeout
	var out: String = OS.get_cmdline_user_args()[0]
	for st in HarveyAvatar.STYLES:
		av.set_style(st)
		for k in VIEWS:
			demo.cam.position = VIEWS[k][0]
			demo.cam.look_at(VIEWS[k][1])
			demo.cam.fov = VIEWS[k][2]
			await create_timer(0.3).timeout
			await RenderingServer.frame_post_draw
			root.get_viewport().get_texture().get_image().save_png(out.path_join("%s_%s.png" % [st, k]))
	quit()
