local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens
local View = FoundationModule.View
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local UseArTranslationFunction = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseArTranslationFunction (copy), ReactModule (copy), View (copy), StateLayerAffordance (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local TranslateIntoStringFunction = UseArTranslationFunction().translateIntoString
	local OnActivatedFunction = p1.onActivated
	local Elements = {}
	
	for LayoutOrder, tab in p1.tabs do
		local IsIdMatch = tab.id == p1.activeTabId
		Elements[tab.id] = ReactModule.createElement(View, {
			tag = "row align-x-center align-y-center fill size-0-full padding-small radius-small",
			testId = `--trust-and-safety-generic-abuse-reporting-list-tab-{tab.id}`,
			LayoutOrder = LayoutOrder,
			backgroundStyle = if IsIdMatch then UseTokensResult.Color.Shift.Shift_400 else nil,
			stateLayer = if IsIdMatch then { affordance = StateLayerAffordance.None } else nil,
			onActivated = function()
				-- upvalues: OnActivatedFunction (copy), tab (copy)
				OnActivatedFunction(tab.id)
			end
		}, {
			Label = ReactModule.createElement(Text, {
				tag = "auto-xy text-body-medium text-truncate-end content-emphasis",
				Text = TranslateIntoStringFunction(tab.label)
			})
		})
	end
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-xsmall size-full-1000 padding-xsmall radius-medium bg-surface-300"
	}, Elements)
end)