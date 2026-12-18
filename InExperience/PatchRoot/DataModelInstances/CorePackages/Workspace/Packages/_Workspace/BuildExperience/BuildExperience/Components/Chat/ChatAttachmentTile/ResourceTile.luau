local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local AttachmentIconModule = require(script.Parent.AttachmentIcon)
local ChatAttachmentTileModule = require(script.Parent.ChatAttachmentTile)
local _ = require(BuildExperience.Chat.chatTypes)
local IconTextTileContentModule = require(script.Parent.IconTextTileContent)
local TileAspectRatioModule = require(script.Parent.TileAspectRatio)

local function ResourceTile(Tile)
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

return if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatUI.ChatAttachmentTile.ResourceTile else ResourceTile