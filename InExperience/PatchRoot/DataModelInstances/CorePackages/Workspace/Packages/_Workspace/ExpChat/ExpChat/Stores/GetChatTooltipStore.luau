-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local SignalsModule = require(Parent.Signals)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local CreateChatTooltipStoreModule = require(script.createChatTooltipStore)
local PromptsApiModule = require(script.promptsApi)
local FFlagExpChatPresetChatEnabled = ExpChatSharedModule.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatUseUnifiedTooltipStore = ExpChatSharedModule.Flags.FFlagExpChatUseUnifiedTooltipStore

return SignalsModule.createComputed(function()
	-- upvalues: CreateChatTooltipStoreModule (copy), FFlagExpChatUseUnifiedTooltipStore (copy), PromptsApiModule (copy), FFlagExpChatPresetChatEnabled (copy)
	local ChatTooltipStoreModule = CreateChatTooltipStoreModule()
	
	if FFlagExpChatUseUnifiedTooltipStore then
		PromptsApiModule.fetchAllTooltipEligibility(function(p1)
			-- upvalues: ChatTooltipStoreModule (copy), FFlagExpChatPresetChatEnabled (upval)
			local CustomPrompts = p1.customPrompts
			ChatTooltipStoreModule.setIsEligible("GlobalChatTooltip", CustomPrompts.GlobalChatTooltip ~= nil)
			
			if FFlagExpChatPresetChatEnabled then
				ChatTooltipStoreModule.setIsEligible("PresetChatTooltip", CustomPrompts.PresetChatTooltip ~= nil)
			end
		end)
	end
	return ChatTooltipStoreModule
end)