local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local AmpWizard = require(script.Parent.Generated.GamePlayButtonSheetRoutes).Routes.AmpWizard

return table.freeze({
	open = function(Surface, OnDismissed)
		-- upvalues: Parent (copy), AmpWizard (copy)
		return require(Parent.Host.RuntimeHost).getRuntimeHost().showDialog({
			route = AmpWizard,
			routeParameters = { surface = Surface },
			onDismissed = OnDismissed
		})
	end
})