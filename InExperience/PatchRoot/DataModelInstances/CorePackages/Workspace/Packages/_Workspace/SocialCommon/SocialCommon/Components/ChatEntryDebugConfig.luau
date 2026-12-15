local ReactModule = require(script:FindFirstAncestor("SocialCommon").Parent.React)
local ChatEntryDebugConfigViewModule = require(script.ChatEntryDebugConfigView)
local UseChatEntryDebugConfigViewModelModule = require(script.useChatEntryDebugConfigViewModel)

return function(p1)
	-- upvalues: UseChatEntryDebugConfigViewModelModule (copy), ReactModule (copy), ChatEntryDebugConfigViewModule (copy)
	local UseChatEntryDebugConfigViewModelModuleResult = UseChatEntryDebugConfigViewModelModule()
	
	return ReactModule.createElement(ChatEntryDebugConfigViewModule, {
		layoutOrder = p1.layoutOrder,
		title = UseChatEntryDebugConfigViewModelModuleResult.title,
		description = UseChatEntryDebugConfigViewModelModuleResult.description,
		options = UseChatEntryDebugConfigViewModelModuleResult.options,
		onToggleOption = UseChatEntryDebugConfigViewModelModuleResult.onToggleOption
	})
end