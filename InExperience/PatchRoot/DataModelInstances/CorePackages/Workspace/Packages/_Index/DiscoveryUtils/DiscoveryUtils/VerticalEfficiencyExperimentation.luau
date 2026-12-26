-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("DiscoveryUtils").Parent.ExperimentCacheManager).ExperimentCacheManager
local LuaAppVerticalEfficiencyExpLayer = game:DefineFastString("LuaAppVerticalEfficiencyExpLayer", "PlayerApp.HomePage.UX")

local function getIsUserInTreatmentAndSendExposureLog(p1)
	-- upvalues: LuaAppVerticalEfficiencyExpLayer (copy), ExperimentCacheManager (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(LuaAppVerticalEfficiencyExpLayer, true)
	
	if LayerVariables and LayerVariables[p1] ~= nil then
		ExperimentCacheManager.default:sendCustomExposureLog(LuaAppVerticalEfficiencyExpLayer)
		
		return LayerVariables[p1]
	else
		return false
	end
end

return {
	getIsProfileMovedToTopBar = function()
		-- upvalues: LuaAppVerticalEfficiencyExpLayer (copy), ExperimentCacheManager (copy)
		local LayerVariables = ExperimentCacheManager.default:getLayerVariables(LuaAppVerticalEfficiencyExpLayer, true)
		
		if LayerVariables and LayerVariables.IsProfileMovedToTopBar ~= nil then
			ExperimentCacheManager.default:sendCustomExposureLog(LuaAppVerticalEfficiencyExpLayer)
			
			return LayerVariables.IsProfileMovedToTopBar
		else
			return false
		end
	end
}