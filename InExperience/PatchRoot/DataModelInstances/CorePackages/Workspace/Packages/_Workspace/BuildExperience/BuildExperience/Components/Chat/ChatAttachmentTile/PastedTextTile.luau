-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local AttachmentIconModule = require(script.Parent.AttachmentIcon)
local ChatAttachmentTileModule = require(script.Parent.ChatAttachmentTile)
local IconTextTileContentModule = require(script.Parent.IconTextTileContent)
local TileAspectRatioModule = require(script.Parent.TileAspectRatio)
local CollapseWhitespaceModule = require(script.Parent.collapseWhitespace)
local TruncateWithEllipsisModule = require(script.Parent.truncateWithEllipsis)

return function(Tile)
	-- upvalues: ReactModule (copy), ChatAttachmentTileModule (copy), TileAspectRatioModule (copy), IconTextTileContentModule (copy), AttachmentIconModule (copy), TruncateWithEllipsisModule (copy), CollapseWhitespaceModule (copy)
	local TestId = Tile.testId or "PastedTextTile"
	
	return ReactModule.createElement(ChatAttachmentTileModule, {
		isMedia = false,
		aspectRatio = TileAspectRatioModule.Landscape,
		tile = Tile,
		testId = TestId
	}, {
		Content = ReactModule.createElement(IconTextTileContentModule, {
			iconName = AttachmentIconModule.PastedText,
			text = TruncateWithEllipsisModule(CollapseWhitespaceModule(Tile.text), 27),
			testId = `{TestId}.Content`
		})
	})
end