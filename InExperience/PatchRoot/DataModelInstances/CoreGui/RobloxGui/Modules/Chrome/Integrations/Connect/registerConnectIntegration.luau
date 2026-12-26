-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local ServiceModule = require(Chrome.Service)
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local ConnectIconModule = require(script.Parent.ConnectIcon)
local ResponsiveModule = require(CorePackages.Workspace.Packages.Responsive)
local InExperienceAppChatModalModule = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local InExperienceSideSheetModule = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local ChromeIntegrationUtilsModule = require(Chrome.Integrations.ChromeIntegrationUtils)
local LocalStoreModule = require(Chrome.ChromeShared.Service.LocalStore)
local MappedSignal = ChromeUtilsModule.MappedSignal
local GetFStringConnectTooltipLocalStorageKeyModule = require(Chrome.Flags.GetFStringConnectTooltipLocalStorageKey)
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local Symbol = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local UniversalAppPolicyModule = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local AppChatInExpUseUnibarNotification = game:DefineFastFlag("AppChatInExpUseUnibarNotification", false)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagIsSquadEnabledFunction = SharedFlagsModule.GetFFlagIsSquadEnabled
local FFlagAppChatDistinctUnibarEntryPoint = SharedFlagsModule.FFlagAppChatDistinctUnibarEntryPoint
local FFlagKeepSideSheetOpenBesideMenu = SharedFlagsModule.FFlagKeepSideSheetOpenBesideMenu
local ChatEntryPointNames = require(CorePackages.Workspace.Packages.SocialCommon).Enums.ChatEntryPointNames
local NewMappedSignal = MappedSignal.new(InExperienceAppChatModalModule.default.visibilitySignal.Event, function()
	-- upvalues: InExperienceAppChatModalModule (copy)
	return InExperienceAppChatModalModule:getVisible()
end)

return function(Id, InitialAvailability)
	-- upvalues: GetFFlagIsSquadEnabledFunction (copy), FFlagAppChatDistinctUnibarEntryPoint (copy), ChatEntryPointNames (copy), ServiceModule (copy), SideSheetPlacement (copy), FFlagKeepSideSheetOpenBesideMenu (copy), SideSheetOpenBehavior (copy), UniversalAppPolicyModule (copy), InExperienceSideSheetModule (copy), InExperienceAppChatModalModule (copy), ResponsiveModule (copy), FocusUtils (copy), ChromeIntegrationUtilsModule (copy), LocalStoreModule (copy), GetFStringConnectTooltipLocalStorageKeyModule (copy), NewMappedSignal (copy), ReactModule (copy), ConnectIconModule (copy), AppChatInExpUseUnibarNotification (copy), Symbol (copy), MouseIconOverrideService (copy)
	local FFlagIsSquadEnabled = Id == "connect_unibar" and GetFFlagIsSquadEnabledFunction()
	local ChromeUnibar = if FFlagAppChatDistinctUnibarEntryPoint and Id == "connect_unibar" then ChatEntryPointNames.ChromeUnibar else nil
	local RegisterResult = ServiceModule:register({
		id = Id,
		sideSheetPlacement = if Id == "connect_unibar" then SideSheetPlacement.Unibar else SideSheetPlacement.BelowFold,
		sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.WindowBesideSheet else nil,
		label = if UniversalAppPolicyModule.getAppFeaturePolicies().getCanSeeChatTerminology() then "Feature.Chat.Title.FriendsChat" else "Feature.Squads.Label.Party",
		activated = function()
			-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), InExperienceSideSheetModule (upval), InExperienceAppChatModalModule (upval), ResponsiveModule (upval), FocusUtils (upval), ChromeUnibar (copy), ChromeIntegrationUtilsModule (upval), LocalStoreModule (upval), GetFStringConnectTooltipLocalStorageKeyModule (upval)
			local IsWindowShownBesideSideSheetMatch: boolean = FFlagKeepSideSheetOpenBesideMenu and InExperienceSideSheetModule.getWindowShownBesideSideSheet(false) == InExperienceSideSheetModule.Constants.IntegrationIds.ConnectDropdown
			
			if InExperienceAppChatModalModule:getVisible() then
				if not IsWindowShownBesideSideSheetMatch then
					InExperienceAppChatModalModule.default:setVisible(false)
				end
			else
				local function openFriendsChat() --[[ Line: 72 | Recovered 1 call inlined by the compiler ]]
					-- upvalues: ResponsiveModule (upval), FocusUtils (upval), InExperienceAppChatModalModule (upval), ChromeUnibar (upval)
					if ResponsiveModule.GetInputModeStore(false).getLastInputType(false) == ResponsiveModule.Input.Directional then
						FocusUtils.FocusOffChrome()
					end
					InExperienceAppChatModalModule.default:setVisible(true, ChromeUnibar)
				end
				
				if IsWindowShownBesideSideSheetMatch then
					openFriendsChat()
				else
					ChromeIntegrationUtilsModule.dismissRobloxMenuAndRun(openFriendsChat)
				end
			end
			LocalStoreModule.storeForLocalPlayer(GetFStringConnectTooltipLocalStorageKeyModule(), true)
		end,
		isActivated = NewMappedSignal,
		components = {
			Icon = function(p1)
				-- upvalues: ReactModule (upval), ConnectIconModule (upval), Id (copy), AppChatInExpUseUnibarNotification (upval), FFlagIsSquadEnabled (copy)
				return ReactModule.createElement(ConnectIconModule, {
					integrationId = Id,
					isIconVisible = p1.visible,
					shouldShowCustomBadge = not AppChatInExpUseUnibarNotification,
					isSquadIndicatorEnabled = FFlagIsSquadEnabled
				})
			end
		},
		initialAvailability = InitialAvailability
	})
	
	if AppChatInExpUseUnibarNotification then
		if FFlagIsSquadEnabled then
			local function updateNotificationBadge(UnreadCount, IsNotCurrentSquadIdMatch) --[[ Line: 107 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: RegisterResult (copy)
				if UnreadCount == 0 or IsNotCurrentSquadIdMatch then
					RegisterResult.notification:clear()
				else
					RegisterResult.notification:fireCount(UnreadCount)
				end
			end
			
			InExperienceAppChatModalModule.default.currentSquadIdSignal.Event:Connect(function(p1)
				-- upvalues: InExperienceAppChatModalModule (upval), RegisterResult (copy)
				local UnreadCount = InExperienceAppChatModalModule.default.unreadCount
				
				if UnreadCount == 0 or p1 ~= "" then
					RegisterResult.notification:clear()
				else
					RegisterResult.notification:fireCount(UnreadCount)
				end
			end)
			InExperienceAppChatModalModule.default.unreadCountSignal.Event:Connect(function(p1)
				-- upvalues: InExperienceAppChatModalModule (upval), RegisterResult (copy)
				local IsNotCurrentSquadIdMatch = InExperienceAppChatModalModule.default.currentSquadId ~= ""
				
				if p1 == 0 or IsNotCurrentSquadIdMatch then
					RegisterResult.notification:clear()
				else
					RegisterResult.notification:fireCount(p1)
				end
			end)
			local UnreadCount = InExperienceAppChatModalModule.default.unreadCount
			local IsNotCurrentSquadIdMatch = InExperienceAppChatModalModule.default.currentSquadId ~= ""
			updateNotificationBadge(UnreadCount, IsNotCurrentSquadIdMatch)
		else
			local function updateUnreadMessageCount(UnreadCount) --[[ Line: 129 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: RegisterResult (copy)
				if UnreadCount == 0 then
					RegisterResult.notification:clear()
				else
					RegisterResult.notification:fireCount(UnreadCount)
				end
			end
			
			InExperienceAppChatModalModule.default.unreadCountSignal.Event:Connect(function(p1)
				-- upvalues: RegisterResult (copy)
				if p1 == 0 then
					RegisterResult.notification:clear()
				else
					RegisterResult.notification:fireCount(p1)
				end
			end)
			local UnreadCount = InExperienceAppChatModalModule.default.unreadCount
			updateUnreadMessageCount(UnreadCount)
		end
	end
	local InExperienceRobloxConnect = Symbol.named("InExperienceRobloxConnect")
	InExperienceAppChatModalModule.default.visibilitySignal.Event:Connect(function(p1)
		-- upvalues: MouseIconOverrideService (upval), InExperienceRobloxConnect (copy)
		if p1 then
			MouseIconOverrideService.push(InExperienceRobloxConnect, Enum.OverrideMouseIconBehavior.ForceShow)
		else
			MouseIconOverrideService.pop(InExperienceRobloxConnect)
		end
	end)
	
	return RegisterResult
end