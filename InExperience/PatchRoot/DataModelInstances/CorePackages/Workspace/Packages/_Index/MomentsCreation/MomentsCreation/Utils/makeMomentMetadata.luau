-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local _ = require(MomentsCreation.Parent.MomentsTypes)
local ConstantsModule = require(MomentsCreation.Constants)

return function(Sound, Description, Edits, A: number, CommentsEnabled)
	-- upvalues: ConstantsModule (copy)
	return {
		assetTotalDuration = if Sound.CaptureType == Enum.CaptureType.Screenshot then ConstantsModule.ScreenshotMusicDuration elseif A == nil or not (A > 0) then Sound.TimeLength else A,
		captureType = Sound.CaptureType,
		description = Description,
		universeId = Sound.SourceUniverseId,
		placeId = Sound.SourcePlaceId,
		edits = Edits,
		commentsEnabled = CommentsEnabled
	}
end