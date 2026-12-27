local v1: number = if require(script:FindFirstAncestor("ProgressLoading").Parent.SharedFlags).FFlagIncreaseLoadingScreenOrder then 8 else 7

return {
	LOADING_SCREEN_FADE_OUT_SECONDS = 0.6,
	PROGRESS_BAR_MAX_WIDTH = game:DefineFastInt("ProgressLoadingBarMaxWidth", 636),
	PROGRESS_BAR_MARGIN = game:DefineFastInt("ProgressLoadingBarMargin", 20),
	DISPLAY_ORDER = game:DefineFastInt("ProgressLoadingDisplayOrder", 20),
	LOADING_SCREEN_DISPLAY_ORDER = v1,
	RATING_DISPLAY_ORDER = v1 + 2
}