extends TileMapLayer

var shared_data: Dictionary = {}

# gets the used cells of the given TileMapLayer excluding those
# cells making up the border
func get_used_game_cells() -> Array[Vector2i]:
	var result := get_used_cells().filter(func(cell: Vector2i) -> bool:
		if cell.x == 0 || cell.x == Main.GRID_X_MAX || cell.y == Main.GRID_Y_MAX:
			return false
		return true
		)
	result.sort_custom(func(a: Vector2i, b: Vector2i) -> bool:
		return a.y > b.y
		)
		
	return result

func pop_tile(coords: Vector2i, latch: CountdownLatch) -> void:
	var source_id := get_cell_source_id(coords)
	if source_id == -1:
		return # no tile here

	var atlas_coords := get_cell_atlas_coords(coords)
	var source := tile_set.get_source(source_id) as TileSetAtlasSource
	var tile_data := get_cell_tile_data(coords)

	# Build a sprite that looks like the tile
	var sprite := Sprite2D.new()
	sprite.texture = source.texture
	sprite.region_enabled = true
	sprite.region_rect = source.get_tile_texture_region(atlas_coords)
	sprite.position = map_to_local(coords) - Vector2(tile_data.texture_origin)
	add_child(sprite)

	erase_cell(coords)

	# Grow slightly, then shrink to nothing
	print("Start Anim")
	var tween := create_tween()
	tween.tween_property(sprite, "scale", Vector2(1.2, 1.2), 0.1) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(sprite, "scale", Vector2.ZERO, 0.25) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	tween.finished.connect(func():
		print("Anim Done")
		latch.count_down()
		sprite.queue_free()
	)
