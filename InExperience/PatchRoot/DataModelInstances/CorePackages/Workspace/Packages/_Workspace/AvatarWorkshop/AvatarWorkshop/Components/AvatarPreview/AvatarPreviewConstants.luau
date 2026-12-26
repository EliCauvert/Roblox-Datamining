-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	FieldOfViewDeg = 50,
	PanZoom = {
		zoom = { minScale = 0.4, maxScale = 1.25 },
		pan = { maxOffsetScale = 0.3 }
	},
	ClusterCompositionTimeoutSeconds = game:DefineFastInt("AvatarWorkshopClusterCompositionTimeoutSeconds", 3)
}