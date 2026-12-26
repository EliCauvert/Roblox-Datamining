-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(ExpChat.Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
local _ = require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)

return function(List): boolean
	-- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (copy)
	if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
		return false
	end
	for _, Value in List do
		for _, Category in Value.categories do
			for _, Value1 in Category.contents or {} do
				if Value1.kind == "Emoji" then
					return true
				end
			end
		end
	end
	return false
end