local Parent = script:FindFirstAncestor("Localization").Parent
local SignalsReactModule = require(Parent.SignalsReact)

return function()
	-- upvalues: Parent (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState(require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId)
end