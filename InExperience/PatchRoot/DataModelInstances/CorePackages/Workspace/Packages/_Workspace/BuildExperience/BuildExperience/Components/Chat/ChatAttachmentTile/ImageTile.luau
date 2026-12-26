-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatAttachmentTileModule = require(script.Parent.ChatAttachmentTile)
local TileAspectRatioModule = require(script.Parent.TileAspectRatio)
local Image = FoundationModule.Image

return function(Tile)
	-- upvalues: ReactModule (copy), ChatAttachmentTileModule (copy), TileAspectRatioModule (copy), Image (copy)
	local TestId = Tile.testId or "ImageTile"
	
	return ReactModule.createElement(ChatAttachmentTileModule, {
		isMedia = true,
		aspectRatio = if Tile.imageAspectRatio == nil then TileAspectRatioModule.Square else TileAspectRatioModule.fit(Tile.imageAspectRatio),
		tile = Tile,
		testId = TestId
	}, {
		Content = ReactModule.createElement(Image, {
			tag = "size-full radius-medium",
			ImageContent = Tile.image,
			ScaleType = Enum.ScaleType.Crop,
			testId = `{TestId}.Image`
		})
	})
end