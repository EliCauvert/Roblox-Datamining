-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local _ = require(Parent.Chrome)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local View = FoundationModule.View
local VerticalItemModule = require(InExperienceSideSheet.Components.VerticalItem)
local ConstantsModule = require(InExperienceSideSheet.Common.Constants)
local GetDidSideSheetOpenWithPeoplePageModule = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local ShouldShowInviteFriendsInSideSheetModule = require(InExperienceSideSheet.Utils.shouldShowInviteFriendsInSideSheet)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagAddInviteFriendsIntegration = SharedFlagsModule.FFlagAddInviteFriendsIntegration
local FFlagHidePeoplePageInviteFriends = SharedFlagsModule.FFlagHidePeoplePageInviteFriends
local FlagsModule = require(InExperienceSideSheet.Flags)
local FFlagKeepSideSheetOpenBesideMenu = FlagsModule.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = FlagsModule.FFlagSideSheetOpenPeoplePage

return ReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), FFlagSideSheetOpenPeoplePage (copy), GetDidSideSheetOpenWithPeoplePageModule (copy), FFlagHidePeoplePageInviteFriends (copy), FFlagAddInviteFriendsIntegration (copy), FFlagKeepSideSheetOpenBesideMenu (copy), ConstantsModule (copy), ShouldShowInviteFriendsInSideSheetModule (copy), ReactModule (copy), VerticalItemModule (copy), View (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.integrationsGetter)
	local UseSignalStateResult1 = if FFlagSideSheetOpenPeoplePage then SignalsReactModule.useSignalState(GetDidSideSheetOpenWithPeoplePageModule) else false
	local Inverted = not (FFlagHidePeoplePageInviteFriends and FFlagAddInviteFriendsIntegration)
	local Elements = {}
	local LayoutOrder = 0
	
	for _, Value in UseSignalStateResult do
		if (not FFlagSideSheetOpenPeoplePage or not FFlagKeepSideSheetOpenBesideMenu or not Inverted or Value.id ~= ConstantsModule.IntegrationIds.InviteFriends) and ShouldShowInviteFriendsInSideSheetModule(Value.id, UseSignalStateResult1, Inverted) then
			LayoutOrder += 1
			Elements[Value.id] = ReactModule.createElement(VerticalItemModule, {
				integrationId = if FFlagKeepSideSheetOpenBesideMenu then Value.id else nil,
				sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then Value.integration.sideSheetOpenBehavior else nil,
				label = Value.integration.label,
				layoutOrder = LayoutOrder,
				onActivated = Value.activated,
				icon = Value.component,
				disableGamepadDirections = { left = true, right = not p1.allowRightFocusEscape },
				firstIntegrationToFocusCallback = if LayoutOrder == 1 then p1.firstIntegrationToFocusCallback else nil
			})
		end
	end
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder
	}, Elements)
end)