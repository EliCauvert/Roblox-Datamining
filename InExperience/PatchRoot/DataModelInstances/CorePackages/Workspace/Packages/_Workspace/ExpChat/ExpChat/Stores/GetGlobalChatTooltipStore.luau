-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("ExpChat").Parent.Signals)
local CreateGlobalChatTooltipStoreModule = require(script.createGlobalChatTooltipStore)
local FetchGlobalChatTooltipEligibilityModule = require(script.fetchGlobalChatTooltipEligibility)

return SignalsModule.createComputed(function()
	-- upvalues: CreateGlobalChatTooltipStoreModule (copy), FetchGlobalChatTooltipEligibilityModule (copy)
	local GlobalChatTooltipStoreModule = CreateGlobalChatTooltipStoreModule()
	GlobalChatTooltipStoreModule.reportImpression = FetchGlobalChatTooltipEligibilityModule.reportImpression
	FetchGlobalChatTooltipEligibilityModule.fetchEligibility(function(p1)
		-- upvalues: GlobalChatTooltipStoreModule (copy)
		GlobalChatTooltipStoreModule.setIsGlobalChatTooltipEligible(p1.shouldShowTooltip)
	end)
	
	return GlobalChatTooltipStoreModule
end)