-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local OnUserLayerLoadingStatusChanged = require(script.Parent.makeUseExperiment)("OnUserLayerLoadingStatusChanged", "GetUserLayerLoadingStatus", "GetUserLayerVariables", "LogUserLayerExposure", "GetUserStatusForLayer")

return function(p1, p2, p3)
	-- upvalues: OnUserLayerLoadingStatusChanged (copy)
	return OnUserLayerLoadingStatusChanged(p1, p2, p3)
end