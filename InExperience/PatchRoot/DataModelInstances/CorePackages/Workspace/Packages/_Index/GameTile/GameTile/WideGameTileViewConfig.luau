-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("GameTile").Parent.UIBlox)

return {
	getTileHeight = function(p1, Scale: number): number
		return Scale * 0.5625 + (p1.Size.Size_500 + p1.Size.Size_500 + p1.Size.Size_200 + p1.Size.Size_100)
	end,
	getFooterHeight = function(p1)
		return p1.Size.Size_500 + p1.Size.Size_500 + p1.Size.Size_200 + p1.Size.Size_100
	end,
	getMetadataHeight = function(p1)
		return p1.Size.Size_500
	end,
	getPlayButtonHeight = function(p1)
		return p1.Size.Size_900
	end
}