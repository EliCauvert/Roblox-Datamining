-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local RoactNavigationModule = require(Parent.RoactNavigation)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceAnalytics = SharedFlagsModule.FFlagBuildExperienceAnalytics
local FFlagMyStatsMediaSelector = SharedFlagsModule.FFlagMyStatsMediaSelector
local View = FoundationModule.View
local OverlayProvider = FoundationModule.OverlayProvider
local UseOverlayFunction = FoundationModule.Hooks.useOverlay
local BuildOverflowMenuScreensModule = require(script.Parent.BuildOverflowMenuScreens)
local FFlagBuildExperiencePageImpressionsModule = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)
local UseBuildPageImpressionModule = require(BuildExperience.Telemetry.useBuildPageImpression)
local GetCreatorCreditUsageImpressionParametersModule = require(BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters)
local FFlagBuildExperienceAdsAndRobuxTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local PrivateInvitesPickerContainerModule = require(BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerContainer)
local PrivateInvitesManagementContainerModule = require(BuildExperience.Components.GameConfigurations.PrivateInvitesManagement.PrivateInvitesManagementContainer)
local OverflowMenuPageShellModule = require(script.Parent.OverflowMenuPageShell)
local BuildExperienceCompositionStyleSheetModule = require(BuildExperience.Components.BuildExperienceCompositionStyleSheet)
local CreatorCreditPageContainerModule = require(BuildExperience.Components.CreatorCreditSheet.CreatorCreditPageContainer)
local SubagentStatusModule = require(BuildExperience.Components.SubagentStatus)
local _ = require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)
local BuildNavigationParamsModule = require(BuildExperience.utils.BuildNavigationParams)
local UseSessionSummaryModule = require(BuildExperience.Chat.useSessionSummary)
local CreatorCreditBalanceChipContainerModule = require(BuildExperience.Components.CreatorCreditSheet.CreatorCreditBalanceChip.CreatorCreditBalanceChipContainer)
local BuildConfig = {
	Launcher = "BuildPillMenuLauncher",
	BuildAgents = "BuildPillMenuAgents",
	BuildAgentDetails = "BuildPillMenuAgentDetails",
	BuildCreatorCredit = "BuildPillMenuCreatorCredit"
}

local function findGroup(p1, Name)
	if p1 == nil or Name == nil then
		return nil
	end
	for _, Group in p1.groups do
		if Group.name == Name then
			return Group
		end
	end
	return nil
end

local List = {
	{
		BuildPillMenuLauncher = {
			screen = function(p2)
				-- upvalues: ReactModule (copy), BuildOverflowMenuScreensModule (copy)
				local Navigation = p2.navigation
				local ScreenProps = p2.screenProps
				ReactModule.useEffect(function()
					-- upvalues: ScreenProps (copy), BuildOverflowMenuScreensModule (upval), Navigation (copy)
					if ScreenProps.initialPage ~= nil then
						local ScreenByPageEntry = BuildOverflowMenuScreensModule.SCREEN_BY_PAGE[ScreenProps.initialPage]
						
						if ScreenByPageEntry ~= nil then
							Navigation.navigate(ScreenByPageEntry, { target = ScreenProps.target })
							
							return
						end
					elseif ScreenProps.initialScreen ~= nil then
						Navigation.navigate(ScreenProps.initialScreen, { dismissOnBack = true, target = ScreenProps.target })
					end
				end, {
					Navigation,
					ScreenProps.initialPage,
					ScreenProps.initialScreen,
					ScreenProps.target
				})
				
				return nil
			end
		}
	},
	{
		[BuildOverflowMenuScreensModule.Screens.BuildPublish] = {
			screen = BuildOverflowMenuScreensModule.BuildPublishScreen
		}
	},
	{
		[BuildOverflowMenuScreensModule.Screens.BuildSettings] = {
			screen = BuildOverflowMenuScreensModule.BuildSettingsScreen
		}
	},
	{
		[BuildOverflowMenuScreensModule.Screens.BuildAudience] = {
			screen = BuildOverflowMenuScreensModule.BuildAudienceScreen
		}
	},
	{
		[BuildOverflowMenuScreensModule.Screens.BuildPrivateInvitesPicker] = {
			screen = BuildOverflowMenuScreensModule.BuildPrivateInvitesPickerScreen
		}
	},
	{
		[BuildOverflowMenuScreensModule.Screens.BuildPlaytestInviteManagement] = {
			screen = BuildOverflowMenuScreensModule.BuildPlaytestInviteManagementScreen
		}
	},
	{
		[BuildOverflowMenuScreensModule.Screens.BuildTitleDescription] = {
			screen = BuildOverflowMenuScreensModule.BuildTitleDescriptionScreen
		}
	},
	{
		[BuildOverflowMenuScreensModule.Screens.BuildVersionTitleDescription] = {
			screen = BuildOverflowMenuScreensModule.BuildVersionTitleDescriptionScreen
		}
	},
	{
		BuildPillMenuAgents = {
			screen = function(p2)
				-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), SubagentStatusModule (copy), OverflowMenuPageShellModule (copy)
				local Navigation = p2.navigation
				local ScreenProps = p2.screenProps
				local SubagentTaskState = ScreenProps.subagentTaskState
				local Agents = UseLocalizationFunction({
					agents = LocalizationStringsModule.SUBAGENT_STATUS_AGENTS
				}).agents
				
				return ReactModule.createElement(OverflowMenuPageShellModule, {
					scrollPerformanceIntervalName = "LuaApp_Build_Agents_Scroll",
					testId = "BuildPillMenu.AgentsPage",
					title = Agents,
					onClose = ScreenProps.onClose,
					content = ReactModule.createElement(SubagentStatusModule.AgentsList, {
						testId = "BuildPillMenu.AgentsList",
						groups = if SubagentTaskState == nil then {} else SubagentTaskState.groups,
						onAgentActivated = ReactModule.useCallback(function(p3)
							-- upvalues: Navigation (copy), ScreenProps (copy)
							Navigation.navigate("BuildPillMenuAgentDetails", {
								target = ScreenProps.target,
								subagentTaskGroupName = p3.name
							})
						end, { Navigation, ScreenProps.target })
					})
				})
			end
		}
	},
	{
		BuildPillMenuAgentDetails = {
			screen = function(p2)
				-- upvalues: BuildNavigationParamsModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), SubagentStatusModule (copy), View (copy), OverflowMenuPageShellModule (copy)
				local Navigation = p2.navigation
				local ScreenProps = p2.screenProps
				local SubagentTaskState = BuildNavigationParamsModule.getSubagentTaskState(Navigation) or ScreenProps.subagentTaskState
				local SubagentTaskGroupName = BuildNavigationParamsModule.getSubagentTaskGroupName(Navigation)
				local Group = nil
				
				if SubagentTaskState == nil or SubagentTaskGroupName == nil then
					Group = nil
				else
					Group = nil
					
					for _, Group1 in SubagentTaskState.groups do
						if Group1.name == SubagentTaskGroupName then
							Group = Group1
							break
						end
					end
				end
				local Agents = UseLocalizationFunction({
					agents = LocalizationStringsModule.SUBAGENT_STATUS_AGENTS
				}).agents
				local UseResult = ReactModule.useCallback(function()
					-- upvalues: Navigation (copy)
					Navigation.goBack()
				end, { Navigation })
				local Element = if Group == nil then ReactModule.createElement(View, { tag = "size-full" }) else ReactModule.createElement(SubagentStatusModule.AgentDetailsList, { testId = "BuildPillMenu.AgentDetailsList", group = Group })
				
				return ReactModule.createElement(OverflowMenuPageShellModule, {
					scrollPerformanceIntervalName = "LuaApp_Build_AgentDetails_Scroll",
					testId = "BuildPillMenu.AgentDetailsPage",
					title = SubagentTaskGroupName or Agents,
					onClose = UseResult,
					content = Element
				})
			end
		}
	},
	{
		BuildPillMenuCreatorCredit = {
			screen = function(p3)
				-- upvalues: FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (copy), GetCreatorCreditUsageImpressionParametersModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), CreatorCreditPageContainerModule (copy), OverflowMenuPageShellModule (copy), CreatorCreditBalanceChipContainerModule (copy)
				local ScreenProps = p3.screenProps
				
				if FFlagBuildExperiencePageImpressionsModule then
					UseBuildPageImpressionModule("creator-credit-ai-usage", ScreenProps.target, nil, if FFlagBuildExperienceAdsAndRobuxTelemetryModule then GetCreatorCreditUsageImpressionParametersModule(ScreenProps.usageEntryContext) else nil)
				end
				return ReactModule.createElement(OverflowMenuPageShellModule, {
					scrollPerformanceIntervalName = "LuaApp_Build_CreatorCredit_Scroll",
					testId = "BuildPillMenu.CreatorCreditPage",
					title = UseLocalizationFunction({
						pageTitle = LocalizationStringsModule.CREATOR_CREDIT_PAGE_TITLE
					}).pageTitle,
					onClose = ReactModule.useCallback(function()
						-- upvalues: ScreenProps (copy)
						ScreenProps.onClose()
					end, { ScreenProps.onClose }),
					content = ReactModule.createElement(CreatorCreditPageContainerModule, nil),
					headerTrailing = ReactModule.createElement(CreatorCreditBalanceChipContainerModule)
				})
			end
		}
	}
}

if FFlagBuildExperienceMonetizationNativeUIModule then
	table.insert(List, {
		[BuildOverflowMenuScreensModule.Screens.BuildMonetization] = {
			screen = BuildOverflowMenuScreensModule.BuildMonetizationScreen
		}
	})
end
if FFlagBuildExperienceAnalytics then
	table.insert(List, {
		[BuildOverflowMenuScreensModule.Screens.BuildStats] = { screen = BuildOverflowMenuScreensModule.BuildStatsScreen }
	})
end
if FFlagMyStatsMediaSelector then
	table.insert(List, {
		[BuildOverflowMenuScreensModule.Screens.BuildMediaSelection] = {
			screen = BuildOverflowMenuScreensModule.BuildMediaSelectionScreen
		}
	})
end
local AppContainer = RoactNavigationModule.createAppContainer(RoactNavigationModule.createRobloxStackNavigator(List, { initialRouteName = "BuildPillMenuLauncher" }))

local function getOverlayScreenGui(ScreenGui)
	if ScreenGui:IsA("ScreenGui") then
		return ScreenGui
	else
		return ScreenGui:FindFirstAncestorOfClass("ScreenGui")
	end
end

local function getInitialPage(ActivePage) --[[ Line: 331 | Recovered 1 call inlined by the compiler ]]
	return if ActivePage == nil or ActivePage.type ~= "overflow" then nil else ActivePage.page
end

local function getInitialScreen(p3)
	-- upvalues: BuildOverflowMenuScreensModule (copy)
	return if p3 == nil then nil elseif p3.type == "agents" then "BuildPillMenuAgents" elseif p3.type == "invitePicker" then BuildOverflowMenuScreensModule.Screens.BuildPrivateInvitesPicker elseif p3.type == "creator-credit" then "BuildPillMenuCreatorCredit" elseif p3.type == "screen" then p3.screen else nil
end

local function getScreenTarget(ActivePage) --[[ Line: 356 | Recovered 1 call inlined by the compiler ]]
	return if ActivePage == nil or ActivePage.type ~= "screen" then nil else ActivePage.target
end

local function getUsageEntryContext(ActivePage) --[[ Line: 360 | Recovered 1 call inlined by the compiler ]]
	return if ActivePage == nil or ActivePage.type ~= "creator-credit" then nil else ActivePage.entryContext
end

return ReactModule.memo(function(ScreenProps)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), UseOverlayFunction (copy), ReactModule (copy), BuildConfig (copy), BuildOverflowMenuScreensModule (copy), FFlagBuildExperienceModelPickerModule (copy), SignalsReactModule (copy), LocalUserIdStore (copy), CreatorAgentChatModule (copy), UseSessionSummaryModule (copy), PrivateInvitesPickerContainerModule (copy), View (copy), OverflowMenuPageShellModule (copy), PrivateInvitesManagementContainerModule (copy), AppContainer (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (copy), ReactRobloxModule (copy), BuildExperienceCompositionStyleSheetModule (copy), OverlayProvider (copy), FFlagBuildExperiencePageImpressionsModule (copy), getInitialPage (copy), getScreenTarget (copy), getUsageEntryContext (copy)
	local PrivateInvitesPageTitle = UseLocalizationFunction({
		privateInvitesPageTitle = LocalizationStringsModule.PRIVATE_INVITES_PAGE_TITLE
	}).privateInvitesPageTitle
	local UseOverlayResult = UseOverlayFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local ActivePage = ScreenProps.activePage
	local InitialPage = getInitialPage(ActivePage)
	local ActivePage1 = ScreenProps.activePage
	local BuildAgents = if ActivePage1 == nil then nil elseif ActivePage1.type == "agents" then BuildConfig.BuildAgents elseif ActivePage1.type == "invitePicker" then BuildOverflowMenuScreensModule.Screens.BuildPrivateInvitesPicker elseif ActivePage1.type == "creator-credit" then BuildConfig.BuildCreatorCredit elseif ActivePage1.type == "screen" then ActivePage1.screen else nil
	local ActivePage2 = ScreenProps.activePage
	local ScreenTarget = getScreenTarget(ActivePage2)
	local UseSignalStateResult = if FFlagBuildExperienceModelPickerModule then SignalsReactModule.useSignalState(LocalUserIdStore.getCurrentUserId) else nil
	local SubagentTaskState = UseSessionSummaryModule((ReactModule.useMemo(function()
		-- upvalues: CreatorAgentChatModule (upval), ScreenProps (copy)
		return CreatorAgentChatModule.getCreatorAgentChatStore().getSessionForProject(ScreenProps.target.universeId, ScreenProps.target.placeId, ScreenProps.target.sessionId)
	end, {
		ScreenProps.target.universeId,
		ScreenProps.target.placeId,
		ScreenProps.target.sessionId,
		UseSignalStateResult
	}))).subagentTaskState
	local UseOverlayResult1 = if UseOverlayResult == nil then nil elseif UseOverlayResult:IsA("ScreenGui") then UseOverlayResult else UseOverlayResult:FindFirstAncestorOfClass("ScreenGui")
	local UseOverlayResult2 = if UseOverlayResult1 == nil or UseOverlayResult1.Parent == nil then UseOverlayResult else UseOverlayResult1.Parent
	local DisplayOrder = if UseOverlayResult1 == nil then 0 else UseOverlayResult1.DisplayOrder
	ReactModule.useEffect(function()
		-- upvalues: ScreenProps (copy), UseStateResult2 (copy)
		if ScreenProps.activePage == nil then
			UseStateResult2(nil)
		end
	end, { ScreenProps.activePage })
	
	if ScreenProps.activePage == nil or UseOverlayResult == nil then
		return nil
	end
	local Element = nil
	if ScreenProps.activePage.type == "invitePicker" then
		Element = ReactModule.createElement(PrivateInvitesPickerContainerModule, {
			universeId = ScreenProps.target.universeId,
			onClose = ScreenProps.onClose,
			onInvitesSent = ScreenProps.onInvitesSent or ScreenProps.onClose
		})
	elseif ScreenProps.activePage.type == "playtestManagement" then
		Element = ReactModule.createElement(View, {
			ZIndex = 10,
			tag = "size-full bg-surface-0",
			testId = "build-pill-menu-playtest-management"
		}, {
			Content = ReactModule.createElement(View, { tag = "size-full margin-top-large" }, {
				Management = ReactModule.createElement(OverflowMenuPageShellModule, {
					testId = "BuildPillMenu.playtestInviteManagement.Page",
					title = PrivateInvitesPageTitle,
					onClose = ScreenProps.onClose,
					content = ReactModule.createElement(PrivateInvitesManagementContainerModule, {
						universeId = ScreenProps.target.universeId,
						onOpenInvitePicker = ScreenProps.onOpenInvitePicker or ScreenProps.onClose
					})
				})
			})
		})
	else
		local CreateElementFunction2 = ReactModule.createElement
		local Config = {
			ZIndex = 10,
			tag = "size-full bg-surface-0",
			testId = "build-pill-menu-page-view"
		}
		local T = {}
		local CreateElementFunction1 = ReactModule.createElement
		local Config1 = { tag = "size-full margin-top-large" }
		local T1 = {}
		local CreateElementFunction = ReactModule.createElement
		local T2 = {}
		local ScreenProps1 = {
			showPreviewButton = false,
			isPillMenu = true,
			initialPage = InitialPage,
			initialScreen = BuildAgents,
			target = ScreenTarget or ScreenProps.target,
			subagentTaskState = SubagentTaskState,
			onClose = ScreenProps.onClose,
			onOpenChat = ScreenProps.onOpenChat
		}
		local UsageEntryContext = nil
		
		if FFlagBuildExperienceAdsAndRobuxTelemetryModule then
			local ActivePage3 = ScreenProps.activePage
			UsageEntryContext = getUsageEntryContext(ActivePage3)
		else
			UsageEntryContext = nil
		end
		ScreenProps1.usageEntryContext = UsageEntryContext
		T2.screenProps = ScreenProps1
		T1.Navigator = CreateElementFunction(AppContainer, T2)
		T.Content = CreateElementFunction1(View, Config1, T1)
		Element = CreateElementFunction2(View, Config, T)
	end
	return ReactRobloxModule.createPortal(ReactModule.createElement("ScreenGui", {
		ClipToDeviceSafeArea = false,
		IgnoreGuiInset = true,
		Name = "BuildExperiencePillMenuPage",
		DisplayOrder = DisplayOrder,
		ref = UseStateResult2,
		ScreenInsets = Enum.ScreenInsets.None,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}, {
		CompositionStyleSheet = ReactModule.createElement(BuildExperienceCompositionStyleSheetModule),
		Page = if UseStateResult == nil then if FFlagBuildExperiencePageImpressionsModule or ScreenProps.activePage.type == "invitePicker" then nil else Element else ReactModule.createElement(OverlayProvider, { gui = UseStateResult }, { Page = Element })
	}), UseOverlayResult2)
end)