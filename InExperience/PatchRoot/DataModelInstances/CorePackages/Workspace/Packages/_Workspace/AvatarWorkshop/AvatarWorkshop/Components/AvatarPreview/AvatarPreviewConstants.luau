return {
	FieldOfViewDeg = 50,
	PanZoom = {
		zoom = { minScale = 0.4, maxScale = 1.25 },
		pan = { maxOffsetScale = 0.3 }
	},
	ClusterCompositionTimeoutSeconds = game:DefineFastInt("AvatarWorkshopClusterCompositionTimeoutSeconds", 3)
}