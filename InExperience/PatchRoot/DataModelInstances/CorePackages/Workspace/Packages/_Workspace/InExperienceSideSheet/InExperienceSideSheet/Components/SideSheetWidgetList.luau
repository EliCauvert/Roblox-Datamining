-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local _ = require(Parent.Chrome)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local View = FoundationModule.View
local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheet.Flags).FFlagKeepSideSheetOpenBesideMenu

return ReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), ReactModule (copy), FFlagKeepSideSheetOpenBesideMenu (copy), View (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.integrationsGetter)
	
	if #UseSignalStateResult == 0 then
		return nil
	end
	local Elements = {}
	
	for LayoutOrder, Value in UseSignalStateResult do
		Elements[Value.id] = ReactModule.createElement(Value.component, {
			layoutOrder = LayoutOrder,
			placement = p1.placement,
			sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then Value.integration.sideSheetOpenBehavior else nil,
			firstIntegrationToFocusCallback = if LayoutOrder == 1 then p1.firstIntegrationToFocusCallback else nil
		})
	end
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder
	}, Elements)
end)