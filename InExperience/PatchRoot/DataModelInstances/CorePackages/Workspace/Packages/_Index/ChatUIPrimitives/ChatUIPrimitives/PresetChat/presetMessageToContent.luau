-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
local _ = require(script.Parent.Types)
local _ = require(script.Parent.Parent.UniversalMessage.Types)

return {
	presetMessageToContent = function(p1)
		-- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (copy)
		return if p1.presetId == "" then nil else {
			kind = "preset",
			presetId = p1.presetId,
			text = if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then p1.text else p1.value,
			presetVersion = p1.presetVersion
		}
	end,
	presetMessageToExpressionItem = function(p1)
		-- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (copy)
		local PresetInfo = if p1.presetId == "" then nil else {
			kind = "preset",
			presetId = p1.presetId,
			text = if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then p1.text else p1.value,
			presetVersion = p1.presetVersion
		}
		
		return if PresetInfo == nil then nil else { content = PresetInfo }
	end
}