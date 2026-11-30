class_name CountdownLatch
extends RefCounted

signal opened

var remaining: int

func _init(count: int) -> void:
	remaining = maxi(count, 0)
	if remaining == 0:
		opened.emit()

func count_down(amount: int = 1) -> void:
	if remaining <= 0:
		return

	remaining = maxi(remaining - amount, 0)
	if remaining == 0:
		opened.emit()

func wait() -> void:
	if remaining > 0:
		await opened
