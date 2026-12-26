-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.1ms ]]

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagBuildExperienceInGameShell = SharedFlagsModule.FFlagBuildExperienceInGameShell
local FFlagBuildExperienceInGameShell1 = SharedFlagsModule.FFlagBuildExperienceInstanceSelection and FFlagBuildExperienceInGameShell
local IsImageAttachmentSupportedModule = if SharedFlagsModule.FFlagBuildExperienceInGameCaptureToChat then require(BuildExperience.utils.isImageAttachmentSupported) else nil
local IsImageAttachmentSupportedModule1 = SharedFlagsModule.FFlagBuildExperienceInGameCaptureToChat and IsImageAttachmentSupportedModule()
local FFlagBuildExperienceInGameShellComposer = SharedFlagsModule.FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceLibraryAppTheme = SharedFlagsModule.FFlagBuildExperienceLibraryAppTheme
local DisplayModule = if FFlagBuildExperienceInGameShell then require(Parent.Display) else nil
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsReactModule = if FFlagBuildExperienceInGameShell then require(Parent.SignalsReact) else nil
local BuildExperienceCompositionStyleSheetModule = require(BuildExperience.Components.BuildExperienceCompositionStyleSheet)
local _ = require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPortal)
local BuildModeLaunchModule = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local ChatSheetModule = require(BuildExperience.Components.ChatSheet.ChatSheet)
local InGameBuildShellModule = if FFlagBuildExperienceInGameShell then require(BuildExperience.Components.ChatSheet.InGameBuildShell) else nil
local InstanceSelectionProtocolModule = if FFlagBuildExperienceInGameShell1 then require(BuildExperience.Components.ChatSheet.InstanceSelectionProtocol) else nil
local LibraryTypesModule = if FFlagBuildExperienceInGameShell1 then require(BuildExperience.Components.Library.LibraryTypes) else nil
local ClientDataModelCollectorModule = if FFlagBuildExperienceInGameShell1 then require(BuildExperience.Chat.clientDataModelCollector) else nil
local UseCaptureToChatModule = require(BuildExperience.Components.ChatSheet.useCaptureToChat)
local GetAssistantBuildStoreModule = if FFlagBuildExperienceInGameShell then require(BuildExperience.Stores.GetAssistantBuildStore) else nil
local GetPlayButtonStoreModule = require(BuildExperience.Stores.GetPlayButtonStore)
local LibraryThemeProviderModule = require(BuildExperience.Components.Library.LibraryThemeProvider)
local TeamCreateUtilsModule = require(Parent.BuildExperiencePlaytestLaunch.teamCreateUtils)
local TrackBuildOpenSafetyServiceModule = require(BuildExperience.utils.trackBuildOpenSafetyService)
local FFlagReportBuildUIVisibilityModule = require(BuildExperience.Flags.FFlagReportBuildUIVisibility)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local IsDictationSupportedModule = require(BuildExperience.utils.isDictationSupported)
local FFlagBuildExperiencePlaytestAppThemeModule = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestAppTheme)
local ClientLogsCollectorModule = require(BuildExperience.Chat.clientLogsCollector)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local LocalizationProvider = LocalizationModule.LocalizationProvider
local AppInteractionFeedbackProvider = require(Parent.RobloxAppInteractionFeedbackConfig).AppInteractionFeedbackProvider

local function createAppLocalization(p1)
	-- upvalues: Parent (copy)
	return require(Parent.InExperienceLocales).Localization.new(p1)
end

local FIntInGameBuildChatSheetSnapPoint: number = game:DefineFastInt("FIntInGameBuildChatSheetSnapPoint", 50)
local List = { FIntInGameBuildChatSheetSnapPoint / 100 }
local List1 = { FIntInGameBuildChatSheetSnapPoint / 100, 1 }

local function beginInstanceSelection(p1, p2)
	-- upvalues: InstanceSelectionProtocolModule (copy), GetPlayButtonStoreModule (copy), ClientDataModelCollectorModule (copy), LibraryTypesModule (copy)
	return InstanceSelectionProtocolModule.beginSelection(function(p3)
		-- upvalues: p2 (copy), GetPlayButtonStoreModule (upval), ClientDataModelCollectorModule (upval), LibraryTypesModule (upval), p1 (copy)
		if p3.status == "selected" and p3.path ~= nil and p3.className ~= nil then
			local ResolveInstancePathResult = ClientDataModelCollectorModule.resolveInstancePath(p3.path, p3.className)
			
			if ResolveInstancePathResult ~= nil then
				local v1 = GetPlayButtonStoreModule()
				v1.setPendingResourceAttachment(LibraryTypesModule.toResourceAttachment({
					path = ResolveInstancePathResult,
					displayName = p3.displayName or ResolveInstancePathResult,
					className = p3.className
				}))
				
				if p1 ~= false then
					v1.setIsActive(true)
				end
				return
			elseif p2 == true then
				GetPlayButtonStoreModule().setIsActive(true)
			end
		elseif p2 == true then
			GetPlayButtonStoreModule().setIsActive(true)
		end
	end)
end

local function ComposerPreviewShell(p1)
	-- upvalues: GetPlayButtonStoreModule (copy), SignalsReactModule (copy), ReactModule (copy), LocalizationModule (copy), LocalizationStringsModule (copy)
	local PlayButtonStoreModule = GetPlayButtonStoreModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(PlayButtonStoreModule.getComposerDraftText)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(PlayButtonStoreModule.getComposerAttachmentCount)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(PlayButtonStoreModule.getPromptQueue)
	local OnEditQueuedFunction = p1.onEditQueued
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult2 (copy), OnEditQueuedFunction (copy)
		if UseSignalStateResult2 == nil then
			return nil
		end
		local Copy = table.clone(UseSignalStateResult2)
		local OnEditFunction = UseSignalStateResult2.onEdit
		
		if OnEditFunction ~= nil and OnEditQueuedFunction ~= nil then
			function Copy.onEdit(p2)
				-- upvalues: OnEditFunction (copy), OnEditQueuedFunction (upval)
				OnEditFunction(p2)
				OnEditQueuedFunction()
			end
		end
		return Copy
	end, { UseSignalStateResult2, OnEditQueuedFunction })
	local UseLocalizationResult = LocalizationModule.Hooks.useLocalization({
		attachmentCount = if UseSignalStateResult1 == 1 then LocalizationStringsModule.CHAT_COMPOSER_ATTACHMENT_COUNT_SINGULAR else {
			LocalizationStringsModule.CHAT_COMPOSER_ATTACHMENT_COUNT,
			count = UseSignalStateResult1
		},
		placeholder = LocalizationStringsModule.CHAT_COMPOSER_PLACEHOLDER
	})
	
	return p1.renderShell(if p1.isLibraryMode then nil else {
		draftText = UseSignalStateResult,
		attachmentCount = UseSignalStateResult1,
		attachmentCountText = UseLocalizationResult.attachmentCount,
		placeholder = UseLocalizationResult.placeholder,
		promptQueue = UseMemoResult
	})
end

local function ConnectedChatSheet(p1)
	-- upvalues: GetPlayButtonStoreModule (copy), IsImageAttachmentSupportedModule1 (copy), UseCaptureToChatModule (copy), TeamCreateUtilsModule (copy), BuildModeLaunchModule (copy), FFlagReportBuildUIVisibilityModule (copy), TrackBuildOpenSafetyServiceModule (copy), ReactModule (copy), FFlagBuildExperienceComposerDictationModule (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperienceInGameShell1 (copy), InstanceSelectionProtocolModule (copy), ClientDataModelCollectorModule (copy), LibraryTypesModule (copy), IsDictationSupportedModule (copy), BuildExperience (copy), ChatSheetModule (copy), List (copy), List1 (copy), FFlagBuildExperienceInGameShell (copy), GetAssistantBuildStoreModule (copy), DisplayModule (copy), SignalsReactModule (copy), InGameBuildShellModule (copy), FFlagBuildExperienceLibraryAppTheme (copy), FFlagBuildExperiencePlaytestAppThemeModule (copy), beginInstanceSelection (copy), ComposerPreviewShell (copy)
	local PlayButtonStoreModule = GetPlayButtonStoreModule()
	local UseIsActiveResult = PlayButtonStoreModule.useIsActive()
	local UseCaptureToChatModuleResult = if IsImageAttachmentSupportedModule1 then UseCaptureToChatModule(function()
		-- upvalues: PlayButtonStoreModule (copy)
		PlayButtonStoreModule.setIsActive(true)
	end, p1.takeCapture) else nil
	local IsViewer = TeamCreateUtilsModule.isViewer()
	local Data = {
		isNewGameTarget = false,
		universeId = game.GameId,
		placeId = game.PlaceId
	}
	local UseResumeTargetResult = PlayButtonStoreModule.useResumeTarget()
	local ChatSessionId = if IsViewer and UseResumeTargetResult == nil then BuildModeLaunchModule:getChatSessionId(game.PlaceId) elseif UseResumeTargetResult then UseResumeTargetResult.sessionId else nil
	
	if FFlagReportBuildUIVisibilityModule then
		TrackBuildOpenSafetyServiceModule(UseIsActiveResult)
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: PlayButtonStoreModule (copy), FFlagBuildExperienceComposerDictationModule (upval)
		PlayButtonStoreModule.setIsActive(false)
		
		if FFlagBuildExperienceComposerDictationModule then
			PlayButtonStoreModule.setIsDictationRequested(false)
		end
	end, { PlayButtonStoreModule })
	local Enabled = false
	local OnComposerActivated: (() -> ())? = nil
	local OnComposerSelectionActivated: (() -> ())? = nil
	local OnComposerSelectionActivated1: (() -> ())? = nil
	
	if FFlagBuildExperienceInGameShellComposer then
		local UseStateResult, UseStateResult2 = ReactModule.useState(false)
		ReactModule.useEffect(function()
			-- upvalues: UseIsActiveResult (copy), UseStateResult2 (copy)
			if not UseIsActiveResult then
				UseStateResult2(false)
			end
		end, { UseIsActiveResult })
		Enabled = UseStateResult
		
		OnComposerActivated = function()
			-- upvalues: UseStateResult2 (copy), PlayButtonStoreModule (copy)
			UseStateResult2(true)
			PlayButtonStoreModule.setIsActive(true)
		end
		
		if FFlagBuildExperienceInGameShell1 and not IsViewer then
			OnComposerSelectionActivated = function()
				-- upvalues: PlayButtonStoreModule (copy), InstanceSelectionProtocolModule (upval), GetPlayButtonStoreModule (upval), ClientDataModelCollectorModule (upval), LibraryTypesModule (upval)
				PlayButtonStoreModule.setIsActive(false)
				local Enabled = true
				local Enabled1 = true
				
				if not InstanceSelectionProtocolModule.beginSelection(function(p2)
					-- upvalues: Enabled (copy), GetPlayButtonStoreModule (upval), ClientDataModelCollectorModule (upval), LibraryTypesModule (upval), Enabled1 (copy)
					if p2.status == "selected" and p2.path ~= nil and p2.className ~= nil then
						local ResolveInstancePathResult = ClientDataModelCollectorModule.resolveInstancePath(p2.path, p2.className)
						
						if ResolveInstancePathResult ~= nil then
							local v1 = GetPlayButtonStoreModule()
							v1.setPendingResourceAttachment(LibraryTypesModule.toResourceAttachment({
								path = ResolveInstancePathResult,
								displayName = p2.displayName or ResolveInstancePathResult,
								className = p2.className
							}))
							
							if Enabled1 ~= false then
								v1.setIsActive(true)
							end
							return
						elseif Enabled == true then
							GetPlayButtonStoreModule().setIsActive(true)
						end
					elseif Enabled == true then
						GetPlayButtonStoreModule().setIsActive(true)
					end
				end) then
					PlayButtonStoreModule.setIsActive(true)
				end
			end
			
			OnComposerSelectionActivated1 = function()
				-- upvalues: InstanceSelectionProtocolModule (upval), GetPlayButtonStoreModule (upval), ClientDataModelCollectorModule (upval), LibraryTypesModule (upval)
				local Enabled = false
				local Enabled1 = false
				local _ = InstanceSelectionProtocolModule.beginSelection(function(p2)
					-- upvalues: Enabled (copy), GetPlayButtonStoreModule (upval), ClientDataModelCollectorModule (upval), LibraryTypesModule (upval), Enabled1 (copy)
					if p2.status == "selected" and p2.path ~= nil and p2.className ~= nil then
						local ResolveInstancePathResult = ClientDataModelCollectorModule.resolveInstancePath(p2.path, p2.className)
						
						if ResolveInstancePathResult ~= nil then
							local v1 = GetPlayButtonStoreModule()
							v1.setPendingResourceAttachment(LibraryTypesModule.toResourceAttachment({
								path = ResolveInstancePathResult,
								displayName = p2.displayName or ResolveInstancePathResult,
								className = p2.className
							}))
							
							if Enabled1 ~= false then
								v1.setIsActive(true)
							end
							return
						elseif Enabled == true then
							GetPlayButtonStoreModule().setIsActive(true)
						end
					elseif Enabled == true then
						GetPlayButtonStoreModule().setIsActive(true)
					end
				end)
			end
		end
	end
	local OnComposerDictationActivated = if FFlagBuildExperienceComposerDictationModule and FFlagBuildExperienceInGameShellComposer and not IsViewer and IsDictationSupportedModule() then function()
		-- upvalues: PlayButtonStoreModule (copy)
		PlayButtonStoreModule.setIsDictationRequested(true)
		PlayButtonStoreModule.setIsActive(true)
	end else nil
	local Element = ReactModule.createElement(if IsViewer then require(BuildExperience.Components.Library.LibraryChatSheet) else ChatSheetModule, {
		defaultSnapPointIndex = 1,
		isOpen = UseIsActiveResult,
		onClose = UseResult,
		snapPoints = if IsViewer then List else List1,
		topBarPillMenuTarget = if UseIsActiveResult and not IsViewer then Data else nil,
		universeId = if UseResumeTargetResult then UseResumeTargetResult.universeId else nil,
		placeId = if UseResumeTargetResult then UseResumeTargetResult.placeId else nil,
		sessionId = ChatSessionId,
		captureToAttach = if UseCaptureToChatModuleResult == nil then nil else UseCaptureToChatModuleResult.captureToAttach,
		onCaptureAttached = if UseCaptureToChatModuleResult == nil then nil else UseCaptureToChatModuleResult.onCaptureAttached,
		onComposerTextChanged = if FFlagBuildExperienceInGameShellComposer then PlayButtonStoreModule.setComposerDraftText else nil,
		onComposerAttachmentCountChanged = if FFlagBuildExperienceInGameShellComposer then PlayButtonStoreModule.setComposerAttachmentCount else nil,
		onPromptQueueChanged = if FFlagBuildExperienceInGameShellComposer then PlayButtonStoreModule.setPromptQueue else nil,
		autoFocusComposer = if FFlagBuildExperienceInGameShellComposer then Enabled else nil,
		onComposerSelectionActivated = OnComposerSelectionActivated,
		onComposerCaptureActivated = if FFlagBuildExperienceInGameShellComposer and UseCaptureToChatModuleResult ~= nil and not IsViewer then UseCaptureToChatModuleResult.onAutoAttachCaptureActivated else nil
	})
	
	if FFlagBuildExperienceInGameShell then
		local AssistantBuildStoreModule = GetAssistantBuildStoreModule()
		local DisplayStore = DisplayModule.GetDisplayStore(false)
		local UseSignalStateResult = SignalsReactModule.useSignalState(AssistantBuildStoreModule.getIsOverlayVisible)
		local UseResult1 = ReactModule.useCallback(function(Left, Right, Bottom)
			-- upvalues: DisplayStore (copy)
			DisplayStore.setGuiInset(function(p2)
				-- upvalues: Left (copy), Right (copy), Bottom (copy)
				return {
					left = Left,
					top = p2.top,
					right = Right,
					bottom = Bottom
				}
			end)
		end, { DisplayStore })
		
		local function renderShell(Composer)
			-- upvalues: ReactModule (upval), InGameBuildShellModule (upval), UseSignalStateResult (copy), IsViewer (copy), FFlagBuildExperienceLibraryAppTheme (upval), FFlagBuildExperiencePlaytestAppThemeModule (upval), PlayButtonStoreModule (copy), OnComposerActivated (ref), FFlagBuildExperienceInGameShellComposer (upval), UseCaptureToChatModuleResult (ref), OnComposerSelectionActivated1 (ref), OnComposerDictationActivated (ref), UseResult1 (copy), FFlagBuildExperienceInGameShell1 (upval), beginInstanceSelection (upval)
			return ReactModule.createElement(InGameBuildShellModule, {
				composer = Composer,
				isVisible = UseSignalStateResult,
				isLibraryMode = IsViewer,
				keepToolbarDark = if FFlagBuildExperienceLibraryAppTheme and IsViewer then true else FFlagBuildExperiencePlaytestAppThemeModule and not IsViewer or nil,
				onActivated = function()
					-- upvalues: PlayButtonStoreModule (upval)
					PlayButtonStoreModule.setIsActive(true)
				end,
				onComposerActivated = OnComposerActivated,
				onComposerCaptureActivated = if FFlagBuildExperienceInGameShellComposer and UseCaptureToChatModuleResult ~= nil then UseCaptureToChatModuleResult.onAutoAttachCaptureActivated else nil,
				onComposerSelectionActivated = OnComposerSelectionActivated1,
				onComposerDictationActivated = OnComposerDictationActivated,
				onCaptureActivated = if UseCaptureToChatModuleResult == nil then nil else UseCaptureToChatModuleResult.onCaptureActivated,
				onInsetsChanged = UseResult1,
				onSelectionActivated = if FFlagBuildExperienceInGameShell1 and not IsViewer then beginInstanceSelection else nil
			})
		end
		
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			ChatSheet = Element,
			Shell = if FFlagBuildExperienceInGameShellComposer then ReactModule.createElement(ComposerPreviewShell, {
				isLibraryMode = IsViewer,
				onEditQueued = OnComposerActivated,
				renderShell = renderShell
			}) else renderShell(nil)
		})
	else
		return Element
	end
end

local LazyComponent = RoactUtilsModule.Components.createLazyComponent(function()
	-- upvalues: ConnectedChatSheet (copy)
	return ConnectedChatSheet
end)

return function(p1)
	-- upvalues: ClientLogsCollectorModule (copy), FFlagBuildExperienceInGameShell (copy), CoreGui (copy), ReactRobloxModule (copy), LocalizationService (copy), Parent (copy), ReactModule (copy), BuildExperienceCompositionStyleSheetModule (copy), LazyComponent (copy), TeamCreateUtilsModule (copy), FFlagBuildExperiencePlaytestAppThemeModule (copy), LibraryThemeProviderModule (copy), FoundationModule (copy), AppInteractionFeedbackProvider (copy), LocalizationProvider (copy)
	ClientLogsCollectorModule.startServerLogCollection()
	local BuildExperienceChatSheet = Instance.new("ScreenGui")
	BuildExperienceChatSheet.Name = "BuildExperienceChatSheet"
	BuildExperienceChatSheet.IgnoreGuiInset = true
	BuildExperienceChatSheet.ResetOnSpawn = false
	
	if FFlagBuildExperienceInGameShell then
		BuildExperienceChatSheet.ClipToDeviceSafeArea = false
		BuildExperienceChatSheet.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
		BuildExperienceChatSheet.ScreenInsets = Enum.ScreenInsets.None
	end
	BuildExperienceChatSheet.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	BuildExperienceChatSheet.Parent = CoreGui
	BuildExperienceChatSheet.DisplayOrder = 9
	local Root = ReactRobloxModule.createRoot(BuildExperienceChatSheet)
	local NewResult = require(Parent.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId)
	local Data = {
		CompositionStyleSheet = ReactModule.createElement(BuildExperienceCompositionStyleSheetModule),
		Sheet = ReactModule.createElement(LazyComponent, p1)
	}
	local Element = if TeamCreateUtilsModule.isViewer() or FFlagBuildExperiencePlaytestAppThemeModule then ReactModule.createElement(LibraryThemeProviderModule, { displayOrder = 9 }, Data) else ReactModule.createElement(FoundationModule.FoundationProvider, {
		colorMode = FoundationModule.Enums.ColorMode.Dark,
		overlayGui = { DisplayOrder = 9 }
	}, Data)
	Root:render(ReactModule.createElement(LocalizationProvider, { localization = NewResult }, {
		ChatSheet = ReactModule.createElement(AppInteractionFeedbackProvider, nil, { FoundationProvider = Element })
	}))
	
	return Root
end