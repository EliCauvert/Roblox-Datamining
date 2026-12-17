local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local GetCallEndedMessageKeyModule = require(script.Parent.getCallEndedMessageKey)
local SnackbarDEPRECATED = FoundationModule.Snackbar_DEPRECATED
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: UseTokensFunction (copy), GetCallEndedMessageKeyModule (copy), UseLocalizationFunction (copy), ReactModule (copy), SnackbarDEPRECATED (copy)
	local UseTokensResult = UseTokensFunction()
	local CallEndedMessageKeyModule = GetCallEndedMessageKeyModule(p1.endReason)
	local UseLocalizationResult = UseLocalizationFunction({ title = CallEndedMessageKeyModule })
	
	return if CallEndedMessageKeyModule == nil then nil else ReactModule.createElement(SnackbarDEPRECATED, {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -math.max(20, UseTokensResult.Padding.XLarge)),
		testId = p1.testId or "friends-calling-call-ended-snackbar",
		title = UseLocalizationResult.title
	})
end