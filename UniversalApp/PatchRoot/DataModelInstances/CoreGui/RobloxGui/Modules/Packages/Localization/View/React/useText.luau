local Parent = script:FindFirstAncestor("Localization").Parent
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1, p2)
	-- upvalues: Parent (copy), SignalsReactModule (copy)
	local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	SignalsReactModule.useSignalState(LocalizationStore.getStringsVersion)
	
	return LocalizationStore.getText(p1, p2)(false)
end