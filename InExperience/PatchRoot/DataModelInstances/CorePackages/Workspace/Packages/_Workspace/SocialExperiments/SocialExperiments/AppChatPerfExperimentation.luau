-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("SocialExperiments").Parent.ExperimentCacheManager).ExperimentCacheManager
local AppChatPerfExperimentLayer = game:DefineFastString("AppChatPerfExperimentLayer", "Party.Chat.Perf")

local function getIsUserInTreatment(Str) --[[ Line: 8 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: AppChatPerfExperimentLayer (copy), ExperimentCacheManager (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(AppChatPerfExperimentLayer)
	
	return if LayerVariables and LayerVariables[Str] ~= nil then LayerVariables[Str] else false
end

return {
	getChatLandingPaginationEnabled = function()
		-- upvalues: AppChatPerfExperimentLayer (copy), ExperimentCacheManager (copy), getIsUserInTreatment (copy)
		return getIsUserInTreatment("IsChatLandingPaginationEnabled")
	end,
	getChatConversationPaginationEnabled = function()
		-- upvalues: AppChatPerfExperimentLayer (copy), ExperimentCacheManager (copy), getIsUserInTreatment (copy)
		return getIsUserInTreatment("IsChatConversationPaginationEnabled")
	end,
	getChatMembersPaginationEnabled = function()
		-- upvalues: AppChatPerfExperimentLayer (copy), ExperimentCacheManager (copy), getIsUserInTreatment (copy)
		return getIsUserInTreatment("IsChatMembersPaginationEnabled")
	end,
	getChatConversationRenderingFixEnabled = function()
		-- upvalues: AppChatPerfExperimentLayer (copy), ExperimentCacheManager (copy), getIsUserInTreatment (copy)
		return getIsUserInTreatment("IsChatConversationRenderingFixEnabled")
	end,
	logExposure = function()
		-- upvalues: AppChatPerfExperimentLayer (copy), ExperimentCacheManager (copy)
		if ExperimentCacheManager.default:getLayerVariables(AppChatPerfExperimentLayer) ~= nil then
			ExperimentCacheManager.default:logLayerExposure(AppChatPerfExperimentLayer)
		end
	end
}