-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("SocialExperiments").Parent.ExperimentCacheManager).ExperimentCacheManager
local ExpChatGlobalTabDefaultExperimentLayer = game:DefineFastString("ExpChatGlobalTabDefaultExperimentLayer", "ExperienceChat.TabOrder")
local ExpChatGlobalTabDefaultVariant = game:DefineFastString("ExpChatGlobalTabDefaultVariant", "globalTabDefault")
local ExpChatGlobalTabBubbleChatVariant = game:DefineFastString("ExpChatGlobalTabBubbleChatVariant", "globalTabBubbleChat")
local ExpChatGlobalTabMessagePrefixVariant = game:DefineFastString("ExpChatGlobalTabMessagePrefixVariant", "globalTabMessagePrefix")
local ExpChatGlobalTabShortWelcomeVariant = game:DefineFastString("ExpChatGlobalTabShortWelcomeVariant", "globalTabShortWelcomeMessage")
local ForceEnableExpChatGlobalTabDefault = game:DefineFastFlag("ForceEnableExpChatGlobalTabDefault", false)
local ForceEnableExpChatGlobalTabBubbleChat = game:DefineFastFlag("ForceEnableExpChatGlobalTabBubbleChat", false)
local ForceEnableExpChatGlobalTabMessagePrefix = game:DefineFastFlag("ForceEnableExpChatGlobalTabMessagePrefix", false)
local ForceEnableExpChatGlobalTabShortWelcome = game:DefineFastFlag("ForceEnableExpChatGlobalTabShortWelcome", false)

local function getIsUserInTreatment(ExpChatGlobalTabShortWelcomeVariant) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ExperimentCacheManager (copy), ExpChatGlobalTabDefaultExperimentLayer (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatGlobalTabDefaultExperimentLayer)
	
	return if LayerVariables and LayerVariables[ExpChatGlobalTabShortWelcomeVariant] ~= nil then LayerVariables[ExpChatGlobalTabShortWelcomeVariant] else false
end

return {
	getIsGlobalTabDefault = function()
		-- upvalues: ForceEnableExpChatGlobalTabDefault (copy), ExpChatGlobalTabDefaultVariant (copy), ExperimentCacheManager (copy), ExpChatGlobalTabDefaultExperimentLayer (copy)
		local Flag: boolean = ForceEnableExpChatGlobalTabDefault
		
		if not Flag then
			local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatGlobalTabDefaultExperimentLayer)
			
			if LayerVariables and LayerVariables[ExpChatGlobalTabDefaultVariant] ~= nil then
				return LayerVariables[ExpChatGlobalTabDefaultVariant]
			end
			Flag = false
		end
		return Flag
	end,
	getIsGlobalBubbleChatEnabled = function()
		-- upvalues: ForceEnableExpChatGlobalTabBubbleChat (copy), ExpChatGlobalTabBubbleChatVariant (copy), ExperimentCacheManager (copy), ExpChatGlobalTabDefaultExperimentLayer (copy)
		local Flag: boolean = ForceEnableExpChatGlobalTabBubbleChat
		
		if not Flag then
			local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatGlobalTabDefaultExperimentLayer)
			
			if LayerVariables and LayerVariables[ExpChatGlobalTabBubbleChatVariant] ~= nil then
				return LayerVariables[ExpChatGlobalTabBubbleChatVariant]
			end
			Flag = false
		end
		return Flag
	end,
	getIsGlobalMessagePrefixEnabled = function()
		-- upvalues: ForceEnableExpChatGlobalTabMessagePrefix (copy), ExpChatGlobalTabMessagePrefixVariant (copy), ExperimentCacheManager (copy), ExpChatGlobalTabDefaultExperimentLayer (copy)
		local Flag: boolean = ForceEnableExpChatGlobalTabMessagePrefix
		
		if not Flag then
			local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatGlobalTabDefaultExperimentLayer)
			
			if LayerVariables and LayerVariables[ExpChatGlobalTabMessagePrefixVariant] ~= nil then
				return LayerVariables[ExpChatGlobalTabMessagePrefixVariant]
			end
			Flag = false
		end
		return Flag
	end,
	getGlobalWelcomeMessageKey = function(): string
		-- upvalues: ForceEnableExpChatGlobalTabShortWelcome (copy), ExpChatGlobalTabShortWelcomeVariant (copy), ExperimentCacheManager (copy), ExpChatGlobalTabDefaultExperimentLayer (copy), getIsUserInTreatment (copy)
		local ForceEnableExpChatGlobalTabShortWelcome1 = ForceEnableExpChatGlobalTabShortWelcome
		
		if not ForceEnableExpChatGlobalTabShortWelcome1 then
			ForceEnableExpChatGlobalTabShortWelcome1 = getIsUserInTreatment(ExpChatGlobalTabShortWelcomeVariant)
		end
		return if ForceEnableExpChatGlobalTabShortWelcome1 then "CoreScripts.TextChat.ChatWindow.ChatEnabled.Global3" else "CoreScripts.TextChat.ChatWindow.ChatEnabled.Global2"
	end,
	logExposure = function()
		-- upvalues: ExperimentCacheManager (copy), ExpChatGlobalTabDefaultExperimentLayer (copy)
		if ExperimentCacheManager.default:getLayerVariables(ExpChatGlobalTabDefaultExperimentLayer) ~= nil then
			ExperimentCacheManager.default:logLayerExposure(ExpChatGlobalTabDefaultExperimentLayer)
		end
	end
}