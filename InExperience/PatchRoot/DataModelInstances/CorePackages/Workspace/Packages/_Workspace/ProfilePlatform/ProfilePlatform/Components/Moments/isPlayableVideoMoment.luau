-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("ProfilePlatform").Parent.DataHydration.MomentsStoreTypes)

return function(p1): boolean
	return p1.metadata.isMomentScene ~= true and p1.metadata.captureType == Enum.CaptureType.Video
end