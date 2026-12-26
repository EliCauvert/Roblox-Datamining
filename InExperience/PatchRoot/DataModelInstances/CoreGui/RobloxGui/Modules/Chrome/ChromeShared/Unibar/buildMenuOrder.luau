-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ConstantsModule = require(script.Parent.Constants)
local InExperienceSideSheetModule = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IntegrationIds = InExperienceSideSheetModule.Constants.IntegrationIds
local IsConnectDropdownEnabledModule = require(Chrome.Integrations.Connect.isConnectDropdownEnabled)
local IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local IsTenFootInterfaceFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isTenFootInterface
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableInExperienceAvatarSwitcher = SharedFlagsModule.FFlagEnableInExperienceAvatarSwitcher
local IsSideSheetEnabledModule = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagAddInviteFriendsIntegration = SharedFlagsModule.FFlagAddInviteFriendsIntegration
local FFlagIntegrateTraversalHistoryInSideSheet = SharedFlagsModule.FFlagIntegrateTraversalHistoryInSideSheet
local FFlagEnableInExperienceShop = SharedFlagsModule.FFlagEnableInExperienceShop
local FFlagRemoveFriendsChatUnibarEntrypoints = SharedFlagsModule.FFlagRemoveFriendsChatUnibarEntrypoints
local FFlagExpChatCanShowFriendsTab = SharedFlagsModule.FFlagExpChatCanShowFriendsTab
local FFlagShowSwitchServerButton = SharedFlagsModule.FFlagShowSwitchServerButton
local IsPioneerLaunchFunction = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagEnableSideSheetRobuxWidgetModule = require(Chrome.Flags.FFlagEnableSideSheetRobuxWidget)
local FFlagSideSheetUnifiedMenuOrder = SharedFlagsModule.FFlagSideSheetUnifiedMenuOrder
local Traversal = if FFlagIntegrateTraversalHistoryInSideSheet then require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).Traversal else nil
local FFlagAddTraversalHistory = if Traversal then Traversal.Flags.FFlagAddTraversalHistory else false

local function reorder(p1, AvatarSwitcherId, p2) --[[ Line: 36 | Recovered 28 calls inlined by the compiler ]]
	if p1[AvatarSwitcherId] ~= nil then
		p1[AvatarSwitcherId] = p2
	end
end

local function removePioneerEntries(p1) --[[ Line: 43 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: IntegrationIds (copy), ConstantsModule (copy)
	p1[IntegrationIds.ConnectDropdown] = nil
	p1[ConstantsModule.AVATAR_SWITCHER_ID] = nil
	p1.emotes = nil
	p1.traversal_history = nil
	p1.camera_entrypoint = nil
	p1.gallery = nil
end

return function()
	-- upvalues: IsConnectDropdownEnabledModule (copy), FFlagRemoveFriendsChatUnibarEntrypoints (copy), FFlagExpChatCanShowFriendsTab (copy), IsSpatialFunction (copy), IsTenFootInterfaceFunction (copy), IsInExperienceUIVREnabled (copy), FFlagAddTraversalHistory (copy), FFlagIntegrateTraversalHistoryInSideSheet (copy), FFlagEnableSideSheetRobuxWidgetModule (copy), IsSideSheetEnabledModule (copy), IntegrationIds (copy), FFlagAddInviteFriendsIntegration (copy), ConstantsModule (copy), FFlagEnableInExperienceAvatarSwitcher (copy), FFlagShowSwitchServerButton (copy), IsPioneerLaunchFunction (copy), FFlagEnableInExperienceShop (copy), InExperienceSideSheetModule (copy), FFlagSideSheetUnifiedMenuOrder (copy), reorder (copy), removePioneerEntries (copy)
	local Inverted: boolean = IsConnectDropdownEnabledModule() and not (FFlagRemoveFriendsChatUnibarEntrypoints and FFlagExpChatCanShowFriendsTab)
	local Inverted1: boolean = not IsSpatialFunction() and not IsTenFootInterfaceFunction()
	local NoIsInExperienceUIVREnabled: boolean = not IsInExperienceUIVREnabled or not IsSpatialFunction()
	local FFlagIntegrateTraversalHistoryInSideSheet1 = FFlagAddTraversalHistory and FFlagIntegrateTraversalHistoryInSideSheet
	local Map = {
		RobuxWidget = if FFlagEnableSideSheetRobuxWidgetModule and IsSideSheetEnabledModule then 5 else nil,
		[IntegrationIds.InviteFriends] = if FFlagAddInviteFriendsIntegration then 10 else nil,
		[IntegrationIds.People] = 20,
		settings = 30,
		trust_and_safety = 40,
		[IntegrationIds.ConnectDropdown] = if Inverted then 50 else nil,
		[ConstantsModule.AVATAR_SWITCHER_ID] = if FFlagEnableInExperienceAvatarSwitcher then 60 else nil,
		[ConstantsModule.SWITCH_SERVER_ID] = if FFlagShowSwitchServerButton or IsPioneerLaunchFunction() then 65 else nil,
		[ConstantsModule.IN_EXPERIENCE_SHOP_ID] = if FFlagEnableInExperienceShop then 70 else nil,
		leaderboard = 80,
		emotes = 90,
		backpack = 100,
		traversal_history = if FFlagIntegrateTraversalHistoryInSideSheet1 then 110 else nil,
		help = 120,
		camera_entrypoint = if NoIsInExperienceUIVREnabled then 130 else nil,
		gallery = 140,
		selfie_view = if NoIsInExperienceUIVREnabled then 150 else nil,
		music_entrypoint = if Inverted1 then 160 else nil,
		AccountUpsell = if IsPioneerLaunchFunction() then 170 else nil,
		[InExperienceSideSheetModule.Enums.ActionBinding.Leave] = 180,
		[InExperienceSideSheetModule.Enums.ActionBinding.Respawn] = 190
	}
	
	if FFlagSideSheetUnifiedMenuOrder and IsSideSheetEnabledModule then
		if IsPioneerLaunchFunction() then
			removePioneerEntries(Map)
			reorder(Map, "AccountUpsell", 185)
		end
		local People = IntegrationIds.People
		reorder(Map, People, 20)
		local ConnectDropdown = IntegrationIds.ConnectDropdown
		reorder(Map, ConnectDropdown, 30)
		local InviteFriends = IntegrationIds.InviteFriends
		reorder(Map, InviteFriends, 40)
		reorder(Map, "settings", 50)
		reorder(Map, "leaderboard", 60)
		reorder(Map, "emotes", 70)
		local AvatarSwitcherId = ConstantsModule.AVATAR_SWITCHER_ID
		reorder(Map, AvatarSwitcherId, 80)
		reorder(Map, "backpack", 90)
		local InExperienceShopId = ConstantsModule.IN_EXPERIENCE_SHOP_ID
		reorder(Map, InExperienceShopId, 100)
		reorder(Map, "gallery", 110)
		reorder(Map, "camera_entrypoint", 120)
		reorder(Map, "help", 130)
		reorder(Map, "trust_and_safety", 140)
		reorder(Map, "music_entrypoint", 150)
		reorder(Map, "selfie_view", 160)
		local SwitchServerId = ConstantsModule.SWITCH_SERVER_ID
		reorder(Map, SwitchServerId, 170)
		reorder(Map, "traversal_history", 180)
		local Leave = InExperienceSideSheetModule.Enums.ActionBinding.Leave
		reorder(Map, Leave, 190)
		local Respawn = InExperienceSideSheetModule.Enums.ActionBinding.Respawn
		reorder(Map, Respawn, 200)
	elseif IsPioneerLaunchFunction() then
		removePioneerEntries(Map)
		local SwitchServerId = ConstantsModule.SWITCH_SERVER_ID
		reorder(Map, SwitchServerId, 200)
	elseif not IsSideSheetEnabledModule then
		local ConnectDropdown = IntegrationIds.ConnectDropdown
		reorder(Map, ConnectDropdown, 10)
		local InExperienceShopId = ConstantsModule.IN_EXPERIENCE_SHOP_ID
		reorder(Map, InExperienceShopId, 20)
		reorder(Map, "selfie_view", 30)
		local AvatarSwitcherId = ConstantsModule.AVATAR_SWITCHER_ID
		reorder(Map, AvatarSwitcherId, 40)
		reorder(Map, "music_entrypoint", 50)
		reorder(Map, "camera_entrypoint", 60)
		reorder(Map, "trust_and_safety", 70)
		Map.respawn = 110
		Map[IntegrationIds.InviteFriends] = nil
		Map[IntegrationIds.People] = nil
		Map.settings = nil
		Map.traversal_history = nil
		Map.help = nil
		Map.gallery = nil
		Map[InExperienceSideSheetModule.Enums.ActionBinding.Leave] = nil
		Map[InExperienceSideSheetModule.Enums.ActionBinding.Respawn] = nil
		Map[ConstantsModule.SWITCH_SERVER_ID] = nil
	end
	local List = {}
	
	for i in Map do
		table.insert(List, i)
	end
	table.sort(List, function(A, B): boolean
		-- upvalues: Map (copy)
		return Map[A] < Map[B]
	end)
	
	return List
end