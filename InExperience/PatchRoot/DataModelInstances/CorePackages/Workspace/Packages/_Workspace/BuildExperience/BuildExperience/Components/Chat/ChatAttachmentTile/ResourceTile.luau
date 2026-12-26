-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local AttachmentIconModule = require(script.Parent.AttachmentIcon)
local ChatAttachmentTileModule = require(script.Parent.ChatAttachmentTile)
local _ = require(BuildExperience.Chat.chatTypes)
local IconTextTileContentModule = require(script.Parent.IconTextTileContent)
local TileAspectRatioModule = require(script.Parent.TileAspectRatio)

return function(Tile)
	-- upvalues: ReactModule (copy), ChatAttachmentTileModule (copy), TileAspectRatioModule (copy), IconTextTileContentModule (copy), AttachmentIconModule (copy)
	local TestId = Tile.testId or "ResourceTile"
	local Attachment = Tile.attachment
	
	return ReactModule.createElement(ChatAttachmentTileModule, {
		isMedia = false,
		aspectRatio = TileAspectRatioModule.Square,
		tile = Tile,
		testId = TestId
	}, {
		Content = ReactModule.createElement(IconTextTileContentModule, {
			iconName = AttachmentIconModule.fromResourceAttachment(Attachment),
			text = if Attachment.type == "resource_link" then Attachment.name else Attachment.resource.uri,
			testId = `{TestId}.Content`
		})
	})
end