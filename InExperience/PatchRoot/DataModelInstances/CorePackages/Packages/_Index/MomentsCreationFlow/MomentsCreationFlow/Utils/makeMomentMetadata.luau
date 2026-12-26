-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local MomentsCommonModule = require(script:FindFirstAncestor("MomentsCreationFlow").Parent.MomentsCommon)

return function(Sound, Description, Edits)
	-- upvalues: MomentsCommonModule (copy)
	return {
		assetTotalDuration = if Sound.CaptureType == Enum.CaptureType.Screenshot then MomentsCommonModule.Constants.ScreenshotMusicDuration else Sound.TimeLength,
		captureType = Sound.CaptureType,
		description = Description,
		universeId = Sound.SourceUniverseId,
		placeId = Sound.SourcePlaceId,
		edits = Edits
	}
end