-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local ReactModule = require(Parent.React)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local UseAvatarEditorStoresModule = require(AvatarExperienceSlotBasedEditor.Context.useAvatarEditorStores)
local InventorySearchEntryPointEnum = require(Parent.AvatarExperienceSearch).Enums.InventorySearchEntryPointEnum
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local SendUnifiedEventLogFunction = AvatarExperienceAnalyticsModule.sendUnifiedEventLog
local MarketplaceUnifiedAction = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums.MarketplaceUnifiedAction
local InventorySearchTopBar = AvatarExperienceAnalyticsModule.Enums.UnifiedLoggingElementNameEnums.INVENTORY_SEARCH_TOP_BAR
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local FFlagAXInventorySearchUnifiedLogging = require(Parent.AvatarExperienceFlags).FFlagAXInventorySearchUnifiedLogging
local UseInventorySearchQueryModule = require(AvatarExperienceSlotBasedEditor.Hooks.useInventorySearchQuery)
local _ = require(script.Parent.InventorySearchTopBarView)

return function()
	-- upvalues: UseAvatarEditorStoresModule (copy), UseInventorySearchQueryModule (copy), UseNavigationFunction (copy), ReactModule (copy), AvatarScreen (copy), FFlagAXInventorySearchUnifiedLogging (copy), InventorySearchEntryPointEnum (copy), SendUnifiedEventLogFunction (copy), MarketplaceUnifiedAction (copy), InventorySearchTopBar (copy), UnifiedLoggingSurface (copy)
	local InventorySearchStore = UseAvatarEditorStoresModule().inventorySearchStore
	local UseInventorySearchQueryModuleResult = UseInventorySearchQueryModule()
	local UseNavigationResult = UseNavigationFunction()
	
	return {
		query = UseInventorySearchQueryModuleResult,
		searchBarRef = ReactModule.useRef(nil),
		onFocus = ReactModule.useCallback(function(TextBox)
			-- upvalues: InventorySearchStore (copy), UseNavigationResult (copy), AvatarScreen (upval), FFlagAXInventorySearchUnifiedLogging (upval), InventorySearchEntryPointEnum (upval)
			TextBox:ReleaseFocus()
			
			if InventorySearchStore and InventorySearchStore.getQuery(false) ~= "" then
				UseNavigationResult.navigate(AvatarScreen.InventorySearchLanding, if FFlagAXInventorySearchUnifiedLogging then { entryPoint = InventorySearchEntryPointEnum.SearchBar } else nil)
			end
		end, { InventorySearchStore, UseNavigationResult }),
		onClear = ReactModule.useCallback(function()
			-- upvalues: InventorySearchStore (copy), UseNavigationResult (copy), AvatarScreen (upval), FFlagAXInventorySearchUnifiedLogging (upval), InventorySearchEntryPointEnum (upval)
			if InventorySearchStore then
				InventorySearchStore.clearQuery()
			end
			UseNavigationResult.navigate(AvatarScreen.InventorySearchLanding, if FFlagAXInventorySearchUnifiedLogging then { entryPoint = InventorySearchEntryPointEnum.ClearButton } else nil)
		end, { InventorySearchStore, UseNavigationResult }),
		onCancel = ReactModule.useCallback(function()
			-- upvalues: InventorySearchStore (copy), FFlagAXInventorySearchUnifiedLogging (upval), SendUnifiedEventLogFunction (upval), MarketplaceUnifiedAction (upval), InventorySearchTopBar (upval), UnifiedLoggingSurface (upval)
			if InventorySearchStore then
				InventorySearchStore.clearQuery()
			end
			if FFlagAXInventorySearchUnifiedLogging then
				SendUnifiedEventLogFunction({
					action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
					elementName = InventorySearchTopBar.CANCEL_BUTTON,
					surface = UnifiedLoggingSurface.CUSTOMIZE
				})
			end
		end, { InventorySearchStore })
	}
end