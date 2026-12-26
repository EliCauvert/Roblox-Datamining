-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local CentralOverlayModule = require(Parent.CentralOverlay)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local RoactNavigationModule = require(Parent.RoactNavigation)
local SharedFlagsModule = require(Parent.SharedFlags)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local AppPage = RobloxAppEnumsModule.AppPage
local CentralOverlayType = RobloxAppEnumsModule.CentralOverlayType
local SetCentralOverlayFunction = CentralOverlayModule.Actions.SetCentralOverlay
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local UseModalSignalStoreModule = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local EntryPointModule = require(ServerTriggeredModals.EntryPoint)
local FetchPromptsModule = require(ServerTriggeredModals.SduiV2.fetchPrompts)
local PromptsEntryPointModule = require(ServerTriggeredModals.SduiV2.PromptsEntryPoint)
local PromptStyleModule = require(ServerTriggeredModals.SduiV2.PromptStyle)
local UsePromptEntriesModule = require(ServerTriggeredModals.SduiV2.usePromptEntries)
local LogPromptModalSkippedModule = require(ServerTriggeredModals.logPromptModalSkipped)
local FFlagSduiAllowNoConfigsBuilt = SharedFlagsModule.FFlagSduiAllowNoConfigsBuilt
local FFlagEnableHomepagePromptsForModalsAndBanners = SharedFlagsModule.FFlagEnableHomepagePromptsForModalsAndBanners
local FFlagPromptsImpressionUsesTitle = SharedFlagsModule.FFlagPromptsImpressionUsesTitle
local FFlagSignalsNavP3hMisc = SharedFlagsModule.FFlagSignalsNavP3hMisc
local WithNavigationFocusIgnoringNavigation = if FFlagSignalsNavP3hMisc then require(Parent.RobloxAppNavigation).withNavigationFocusIgnoringNavigation else nil

local function isValidPromptEntry(p1): boolean --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	return p1 ~= nil and (p1.config ~= nil and (p1.identifier ~= nil and (p1.robloxComponentType ~= nil and p1.title ~= nil)))
end

local function CheckForPrompts(p1)
	-- upvalues: UseDispatchFunction (copy), UseModalSignalStoreModule (copy), UseSignalStateFunction (copy), EntryPointModule (copy), ReactModule (copy), PromptsEntryPointModule (copy), FFlagSduiAllowNoConfigsBuilt (copy), SduiLoadTimer (copy), FetchPromptsModule (copy), FFlagEnableHomepagePromptsForModalsAndBanners (copy), UsePromptEntriesModule (copy), PromptStyleModule (copy), GetSduiApiStoreFunction (copy), LogPromptModalSkippedModule (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy), AppPage (copy), FFlagPromptsImpressionUsesTitle (copy), isValidPromptEntry (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseModalSignalStoreModuleResult = UseModalSignalStoreModule()
	local UseSignalStateResult = UseSignalStateFunction(UseModalSignalStoreModuleResult.getMetadataGetter(EntryPointModule.HomepageLaunch))
	local UseSignalStateResult1 = UseSignalStateFunction(UseModalSignalStoreModuleResult.getHasShownGetter(EntryPointModule.HomepageLaunch))
	local IsFocused = p1.isFocused
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PromptsEntryPointModule (upval), FFlagSduiAllowNoConfigsBuilt (upval), SduiLoadTimer (upval)
		return {
			surfaceKey = "HomepagePrompts",
			configKey = "HomepagePrompts",
			clearOnEmptyResponse = true,
			clientAttributes = nil,
			replaceOnFetch = nil,
			promptStyles = nil,
			entryPoint = PromptsEntryPointModule.HomepageLaunch,
			allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then true else nil,
			loadTimer = SduiLoadTimer.createLoadTimer("HomepagePrompts")
		}
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: FetchPromptsModule (upval), UseMemoResult (copy)
		FetchPromptsModule(UseMemoResult)
	end, { UseMemoResult })
	local Entry1 = nil
	local Entry = nil
	
	if FFlagEnableHomepagePromptsForModalsAndBanners then
		Entry = UsePromptEntriesModule("HomepagePrompts", PromptStyleModule.Modal)
		Entry1 = Entry[1]
	else
		Entry1 = UseSignalStateFunction((ReactModule.useCallback(function(p2)
			-- upvalues: GetSduiApiStoreFunction (upval)
			local DataResult = GetSduiApiStoreFunction().getData("HomepagePrompts").data(p2)
			
			return DataResult and DataResult.HomepagePrompts
		end, {})))
	end
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult1 (copy), LogPromptModalSkippedModule (upval), EntryPointModule (upval), Entry (ref), Entry1 (ref), UseSignalStateResult (copy), IsFocused (copy), UseModalSignalStoreModuleResult (copy), UseDispatchResult (copy), SetCentralOverlayFunction (upval), CentralOverlayType (upval), AppPage (upval), FFlagPromptsImpressionUsesTitle (upval), isValidPromptEntry (upval)
		if UseSignalStateResult1 then
			LogPromptModalSkippedModule.logAll(LogPromptModalSkippedModule.Reason.AlreadyShown, EntryPointModule.HomepageLaunch, Entry or { Entry1 })
			
			return
		end
		if UseSignalStateResult then
			LogPromptModalSkippedModule.logAll(LogPromptModalSkippedModule.Reason.LegacyMetadata, EntryPointModule.HomepageLaunch, Entry or { Entry1 })
			
			return
		end
		if not IsFocused then
			LogPromptModalSkippedModule.logAll(LogPromptModalSkippedModule.Reason.NotFocused, EntryPointModule.HomepageLaunch, Entry or { Entry1 })
			
			return
		end
		local Entry2 = Entry1
		
		if isValidPromptEntry(Entry2) then
			UseModalSignalStoreModuleResult.setHasShown(EntryPointModule.HomepageLaunch, true)
			LogPromptModalSkippedModule.markShown(EntryPointModule.HomepageLaunch, Entry1)
			UseDispatchResult(SetCentralOverlayFunction(CentralOverlayType.SduiPromptModal, {
				configKey = "HomepagePrompts",
				appPage = AppPage.Home,
				modalId = Entry1.identifier,
				modalType = if FFlagPromptsImpressionUsesTitle then Entry1.title else Entry1.robloxComponentType
			}))
		elseif Entry1 ~= nil then
			LogPromptModalSkippedModule.log(LogPromptModalSkippedModule.Reason.IncompleteEntry, EntryPointModule.HomepageLaunch, Entry1)
		end
	end, {
		UseSignalStateResult1, UseSignalStateResult, IsFocused, UseDispatchResult,
		UseModalSignalStoreModuleResult, Entry1, Entry
	})
	
	return nil
end

if FFlagSignalsNavP3hMisc then
	return WithNavigationFocusIgnoringNavigation(CheckForPrompts)
else
	return ReactModule.memo((RoactNavigationModule.withNavigationFocus(CheckForPrompts)))
end