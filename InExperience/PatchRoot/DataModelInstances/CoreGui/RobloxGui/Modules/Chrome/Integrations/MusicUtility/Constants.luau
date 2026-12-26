-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ConstantsModule = require(script:FindFirstAncestor("Chrome").ChromeShared.Unibar.Constants)

return {
	MIN_TRACK_DETAILS_WIDTH = 48 / ConstantsModule.ICON_CELL_WIDTH,
	MAX_TRACK_DETAILS_WIDTH = 78 / ConstantsModule.ICON_CELL_WIDTH,
	MUSIC_WINDOW_MAX_SIZE = Vector2.new(400, 80)
}