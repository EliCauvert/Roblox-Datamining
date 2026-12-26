-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UseTrackerModeModule = require(script.Parent.useTrackerMode)

return function(): boolean
	-- upvalues: UseTrackerModeModule (copy)
	local UseTrackerModeModuleResult = UseTrackerModeModule()
	
	return UseTrackerModeModuleResult == Enum.TrackerMode.Video or UseTrackerModeModuleResult == Enum.TrackerMode.AudioVideo
end