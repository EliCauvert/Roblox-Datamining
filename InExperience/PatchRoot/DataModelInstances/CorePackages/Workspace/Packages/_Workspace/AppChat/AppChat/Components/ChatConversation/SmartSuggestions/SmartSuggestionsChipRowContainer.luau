-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local _ = require(script.Parent.Types)
local SmartSuggestionsChipRowModule = require(script.Parent.SmartSuggestionsChipRow)
local UseSmartSuggestionsModule = require(script.Parent.useSmartSuggestions)

return ReactModule.memo(function(Frame)
	-- upvalues: UseSmartSuggestionsModule (copy), ReactModule (copy), SmartSuggestionsChipRowModule (copy)
	local UseSmartSuggestionsModuleResult = UseSmartSuggestionsModule(Frame.conversationId, Frame.sendMessage, Frame.sendGameLinkChatMessage)
	local Suggestions = Frame.suggestions or UseSmartSuggestionsModuleResult.suggestions
	
	if #Suggestions == 0 or UseSmartSuggestionsModuleResult.areSuggestionsDismissed then
		return nil
	else
		return ReactModule.createElement(SmartSuggestionsChipRowModule, {
			LayoutOrder = Frame.LayoutOrder,
			suggestions = Suggestions,
			onActivated = UseSmartSuggestionsModuleResult.onActivated
		})
	end
end)