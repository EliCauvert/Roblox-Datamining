-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local A: number = if require(Parent.SharedFlags).FFlagIncreaseLoadingScreenOrder then 8 else 7

return {
	LOADING_SCREEN_FADE_OUT_SECONDS = 0.6,
	PROGRESS_BAR_MAX_WIDTH = game:DefineFastInt("ProgressLoadingBarMaxWidth", 636),
	PROGRESS_BAR_MARGIN = game:DefineFastInt("ProgressLoadingBarMargin", 20),
	DISPLAY_ORDER = game:DefineFastInt("ProgressLoadingDisplayOrder", 20),
	LOADING_SCREEN_DISPLAY_ORDER = A,
	RATING_DISPLAY_ORDER = A + 2
}