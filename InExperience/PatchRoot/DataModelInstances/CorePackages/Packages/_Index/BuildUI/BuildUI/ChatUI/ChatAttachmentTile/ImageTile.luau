local Parent = script:FindFirstAncestor("BuildUI").Parent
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
		Content = if Tile.image == nil then nil else ReactModule.createElement(Image, {
			tag = "size-full radius-medium",
			Image = if typeof(Tile.image) == "string" then Tile.image else nil,
			ImageContent = if typeof(Tile.image) == "string" then nil else Tile.image,
			ScaleType = Enum.ScaleType.Crop,
			testId = `{TestId}.Image`
		})
	})
end