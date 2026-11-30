extends SubViewportContainer
class_name Port

@onready
var layer: TileMapLayer = $Port/PreviewLayer

@onready
var cam: Camera2D = $Port/PreviewCamera

func _ready() -> void:
	layer.clear()
	GameSignals.set_preview.connect(show_piece)

func show_piece(blocks: Array[Tetrominos.Block], source_id: int, atlas_coords: Vector2i) -> void:
	layer.clear()
	
	for block in blocks:
		layer.set_cell(block.position, source_id, atlas_coords)
		

	var rect := layer.get_used_rect()
	var first := layer.map_to_local(rect.position)
	var last := layer.map_to_local(rect.end - Vector2i.ONE)
	cam.position = (first + last) / 2.0
