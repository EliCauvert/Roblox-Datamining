-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local View = FoundationModule.View
local GetIntegrationsStoreModule = require(InExperienceSideSheet.Stores.GetIntegrationsStore)
local UnibarItemModule = require(InExperienceSideSheet.Components.UnibarItem)

local function getIntegrations(p1)
	-- upvalues: GetIntegrationsStoreModule (copy)
	return GetIntegrationsStoreModule(p1).getUnibarIntegrations(p1)
end

return ReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), getIntegrations (copy), ReactModule (copy), UnibarItemModule (copy), View (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(getIntegrations)
	
	if #UseSignalStateResult == 0 then
		return nil
	end
	local Elements = {}
	
	for LayoutOrder, Value in UseSignalStateResult do
		Elements[Value.id] = ReactModule.createElement(UnibarItemModule, {
			label = Value.integration.label,
			layoutOrder = LayoutOrder,
			onActivated = Value.activated,
			icon = Value.component,
			notification = Value.integration.notification,
			disableGamepadDirections = if LayoutOrder == 1 then { left = true } else nil
		})
	end
	return ReactModule.createElement(View, {
		tag = "auto-xy row gap-xsmall align-y-center",
		LayoutOrder = p1.layoutOrder
	}, Elements)
end)