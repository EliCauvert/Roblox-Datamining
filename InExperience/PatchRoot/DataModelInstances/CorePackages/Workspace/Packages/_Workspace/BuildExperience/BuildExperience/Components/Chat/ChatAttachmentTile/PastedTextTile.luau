local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local AttachmentIconModule = require(script.Parent.AttachmentIcon)
local ChatAttachmentTileModule = require(script.Parent.ChatAttachmentTile)
local IconTextTileContentModule = require(script.Parent.IconTextTileContent)
local TileAspectRatioModule = require(script.Parent.TileAspectRatio)
local CollapseWhitespaceModule = require(script.Parent.collapseWhitespace)
local TruncateWithEllipsisModule = require(script.Parent.truncateWithEllipsis)

local function PastedTextTile(Tile)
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

return if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatUI.ChatAttachmentTile.PastedTextTile else PastedTextTile