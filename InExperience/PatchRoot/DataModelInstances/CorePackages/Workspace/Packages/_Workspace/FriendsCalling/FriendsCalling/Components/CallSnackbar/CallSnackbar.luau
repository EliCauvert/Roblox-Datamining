local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local SnackbarDEPRECATED = FoundationModule.Snackbar_DEPRECATED
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), SnackbarDEPRECATED (copy)
	return ReactModule.createElement(SnackbarDEPRECATED, {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -math.max(20, UseTokensFunction().Padding.XLarge)),
		testId = p1.testId or "friends-calling-snackbar",
		title = UseLocalizationFunction({ title = p1.messageKey }).title
	})
end