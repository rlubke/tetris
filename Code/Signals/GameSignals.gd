extends Node


signal set_preview(nodes: Array[Tetrominos.Block], source_id: int, atlas_coords: Vector2i)

# UI related signal handlers
signal lines_update(delta: int)
signal score_update(delta: int)
signal level_update(delta: int)
