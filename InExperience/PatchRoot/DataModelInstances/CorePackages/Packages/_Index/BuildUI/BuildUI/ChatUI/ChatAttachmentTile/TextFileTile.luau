local ReactModule = require(script:FindFirstAncestor("BuildUI").Parent.React)
local AttachmentIconModule = require(script.Parent.AttachmentIcon)
local ChatAttachmentTileModule = require(script.Parent.ChatAttachmentTile)
local IconTextTileContentModule = require(script.Parent.IconTextTileContent)
local TileAspectRatioModule = require(script.Parent.TileAspectRatio)
local TruncateWithEllipsisModule = require(script.Parent.truncateWithEllipsis)

local function splitFileName(Text: string)
	-- upvalues: TruncateWithEllipsisModule (copy)
	local TruncateWithEllipsisModuleResult = TruncateWithEllipsisModule(Text, 20)
	local Match, Match2 = string.match(Text, "^(.+)%.([^.]+)$")
	
	if TruncateWithEllipsisModuleResult == Text or Match == nil or Match2 == nil or #Match2 > 6 then
		return TruncateWithEllipsisModuleResult, nil
	else
		return TruncateWithEllipsisModule(Match, 12), `.{Match2}`
	end
end

return function(Tile)
	-- upvalues: splitFileName (copy), ReactModule (copy), ChatAttachmentTileModule (copy), TileAspectRatioModule (copy), IconTextTileContentModule (copy), AttachmentIconModule (copy)
	local TestId = Tile.testId or "TextFileTile"
	local SplitFileNameResult, SplitFileNameResult2 = splitFileName(Tile.fileName)
	
	return ReactModule.createElement(ChatAttachmentTileModule, {
		isMedia = false,
		aspectRatio = TileAspectRatioModule.Square,
		tile = Tile,
		testId = TestId
	}, {
		Content = ReactModule.createElement(IconTextTileContentModule, {
			iconName = AttachmentIconModule.TextFile,
			text = SplitFileNameResult,
			suffix = SplitFileNameResult2,
			testId = `{TestId}.Content`
		})
	})
end