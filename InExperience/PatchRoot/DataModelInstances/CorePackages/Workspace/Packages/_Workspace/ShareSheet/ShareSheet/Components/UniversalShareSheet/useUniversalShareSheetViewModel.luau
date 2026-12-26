-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local SignalsReactModule = require(ShareSheet.Parent.SignalsReact)
local _ = require(script.Parent.Parent.useShareSheetViewModel)
local GetUniversalShareSheetStoreModule = require(ShareSheet.Stores.GetUniversalShareSheetStore)

return function()
	-- upvalues: GetUniversalShareSheetStoreModule (copy), SignalsReactModule (copy)
	local UniversalShareSheetStoreModule = GetUniversalShareSheetStoreModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(UniversalShareSheetStoreModule.getRequest)
	
	return if UseSignalStateResult == nil then nil else {
		isOpen = true,
		context = UseSignalStateResult.context,
		formatSuccessSnackbarText = UseSignalStateResult.formatSuccessSnackbarText,
		messagePlaceholder = UseSignalStateResult.messagePlaceholder,
		onCloseWithReason = UniversalShareSheetStoreModule.hide,
		recipientSource = UseSignalStateResult.recipientSource,
		telemetryId = UseSignalStateResult.telemetryId,
		url = UseSignalStateResult.url
	}
end