class_name HarveyPixelFilter
extends CanvasLayer
## Full-screen pixel-art filter: point-samples the rendered frame on a coarse grid, quantizes the
## colours (optionally with 4x4 ordered dithering). Sits below the UI (layer 0), so buttons/text stay sharp.

var _rect: ColorRect
var _mat: ShaderMaterial


func _init() -> void:
	layer = 0
	_rect = ColorRect.new()
	_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_mat = ShaderMaterial.new()
	_mat.shader = load("res://avatar/pixel_filter.gdshader")
	_rect.material = _mat
	add_child(_rect)


func configure(pixel_size: float, levels: float, dither: float) -> void:
	_mat.set_shader_parameter("pixel_size", pixel_size)
	_mat.set_shader_parameter("levels", levels)
	_mat.set_shader_parameter("dither", dither)
