-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("SocialExperiments").Parent.ExperimentCacheManager).ExperimentCacheManager
local ExpChatOpenChatWindowHasChatAccessExperimentLayer = game:DefineFastString("ExpChatOpenChatWindowHasChatAccessExperimentLayer", "User.Communication.OpenChatWindow.HasChatAccess.UserId")
local Flag = false

return {
	logExposure = function()
		-- upvalues: Flag (ref), ExperimentCacheManager (copy), ExpChatOpenChatWindowHasChatAccessExperimentLayer (copy)
		if not Flag then
			Flag = true
			pcall(function()
				-- upvalues: ExperimentCacheManager (upval), ExpChatOpenChatWindowHasChatAccessExperimentLayer (upval)
				ExperimentCacheManager.default:logLayerExposure(ExpChatOpenChatWindowHasChatAccessExperimentLayer)
			end)
		end
	end
}