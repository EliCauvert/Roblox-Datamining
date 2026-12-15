local GuiService = game:GetService("GuiService")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local WasLastInputGamepadFunction = require(Parent.RoactUtils).wasLastInputGamepad
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local InventoryRecentSearchTermsAppStorageModule = require(AvatarExperienceSearch.Utils.InventoryRecentSearchTermsAppStorage)
local _ = require(AvatarExperienceSearch.Components.SuggestedItemList)
local SuggestedItemTypeEnumModule = require(AvatarExperienceSearch.Enums.SuggestedItemTypeEnum)
local _ = require(AvatarExperienceSearch.Enums.InventorySearchEntryPointEnum)
local _ = require(script.Parent.InventorySearchLandingPageView)
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local SendPassthroughUnifiedEventLogFunction = AvatarExperienceAnalyticsModule.sendPassthroughUnifiedEventLog
local MarketplaceUnifiedAction = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums.MarketplaceUnifiedAction
local INVENTORYSEARCHLANDING = AvatarExperienceAnalyticsModule.Enums.UnifiedLoggingElementNameEnums.INVENTORY_SEARCH_LANDING
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local FFlagAXInventorySearchUnifiedLogging = require(Parent.AvatarExperienceFlags).FFlagAXInventorySearchUnifiedLogging

local function _(Action, ElementMetadata)
	-- upvalues: SendPassthroughUnifiedEventLogFunction (copy), INVENTORYSEARCHLANDING (copy), UnifiedLoggingSurface (copy)
	SendPassthroughUnifiedEventLogFunction({
		action = Action,
		elementName = INVENTORYSEARCHLANDING.PAGE,
		surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
		elementMetadata = ElementMetadata
	})
end

local _ = function(ElementName, Keyword, ItemPosition)
	-- upvalues: SendPassthroughUnifiedEventLogFunction (copy), MarketplaceUnifiedAction (copy), UnifiedLoggingSurface (copy)
	SendPassthroughUnifiedEventLogFunction({
		action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
		elementName = ElementName,
		surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
		keyword = Keyword,
		itemPosition = ItemPosition
	})
end

local config = {
	placeholder = "Feature.Avatar.Placeholder.SearchInventory",
	recentSearchesTitle = "Feature.Avatar.Label.SearchLandingPage.Title.RecentSearches"
}

local function mapTokens(p1)
	return { horizontalPadding = p1.Size.Size_300 }
end

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), config (copy), UseDesignTokensFunction (copy), mapTokens (copy), ReactModule (copy), InventoryRecentSearchTermsAppStorageModule (copy), DashModule (copy), FFlagAXInventorySearchUnifiedLogging (copy), INVENTORYSEARCHLANDING (copy), SendPassthroughUnifiedEventLogFunction (copy), MarketplaceUnifiedAction (copy), UnifiedLoggingSurface (copy), SuggestedItemTypeEnumModule (copy), WasLastInputGamepadFunction (copy), GuiService (copy)
	local UseLocalizationResult = UseLocalizationFunction(config)
	local UseDesignTokensResult = UseDesignTokensFunction(mapTokens)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local InitialQuery = p1.initialQuery or ""
	local UseStateResult, UseStateResult2 = ReactModule.useState(InitialQuery)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(InventoryRecentSearchTermsAppStorageModule.getTerms)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: DashModule (upval), UseStateResult2_1 (copy), InventoryRecentSearchTermsAppStorageModule (upval), p1 (copy)
		local TrimResult = DashModule.trim(p2)
		
		if TrimResult ~= "" then
			UseStateResult2_1(InventoryRecentSearchTermsAppStorageModule.addTerm(TrimResult))
			p1.onSubmitQuery(TrimResult)
			
			return
		end
	end, { p1.onSubmitQuery })
	local UseRefResult2 = if FFlagAXInventorySearchUnifiedLogging then ReactModule.useRef(nil) else nil
	local UseResult1 = if FFlagAXInventorySearchUnifiedLogging then ReactModule.useCallback(function(p2)
		-- upvalues: DashModule (upval), UseRefResult2 (copy), INVENTORYSEARCHLANDING (upval), SendPassthroughUnifiedEventLogFunction (upval), MarketplaceUnifiedAction (upval), UnifiedLoggingSurface (upval), UseResult (copy)
		local TrimResult = DashModule.trim(p2)
		
		if TrimResult ~= "" then
			if UseRefResult2 then
				UseRefResult2.current = "SUBMIT"
			end
			SendPassthroughUnifiedEventLogFunction({
				itemPosition = nil,
				action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
				elementName = INVENTORYSEARCHLANDING.SUBMIT,
				surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
				keyword = TrimResult
			})
		end
		UseResult(p2)
	end, { UseResult }) else UseResult
	local UseResult2 = if FFlagAXInventorySearchUnifiedLogging then ReactModule.useCallback(function()
		-- upvalues: UseRefResult2 (copy), INVENTORYSEARCHLANDING (upval), SendPassthroughUnifiedEventLogFunction (upval), MarketplaceUnifiedAction (upval), UnifiedLoggingSurface (upval), p1 (copy)
		if UseRefResult2 then
			UseRefResult2.current = "CANCEL_BUTTON"
		end
		SendPassthroughUnifiedEventLogFunction({
			keyword = nil,
			itemPosition = nil,
			action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
			elementName = INVENTORYSEARCHLANDING.CANCEL_BUTTON,
			surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE
		})
		p1.onCancel()
	end, { p1.onCancel }) else p1.onCancel
	
	if FFlagAXInventorySearchUnifiedLogging then
		ReactModule.useEffect(function()
			-- upvalues: MarketplaceUnifiedAction (upval), p1 (copy), SendPassthroughUnifiedEventLogFunction (upval), INVENTORYSEARCHLANDING (upval), UnifiedLoggingSurface (upval), UseRefResult2 (copy)
			local HttpService = game:GetService("HttpService")
			SendPassthroughUnifiedEventLogFunction({
				action = MarketplaceUnifiedAction.PAGE_VIEW,
				elementName = INVENTORYSEARCHLANDING.PAGE,
				surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
				elementMetadata = if p1.entryPoint then HttpService:JSONEncode({ entryPoint = p1.entryPoint }) else nil
			})
			
			return function()
				-- upvalues: UseRefResult2 (upval), MarketplaceUnifiedAction (upval), HttpService (copy), SendPassthroughUnifiedEventLogFunction (upval), INVENTORYSEARCHLANDING (upval), UnifiedLoggingSurface (upval)
				SendPassthroughUnifiedEventLogFunction({
					action = MarketplaceUnifiedAction.PAGE_EXIT,
					elementName = INVENTORYSEARCHLANDING.PAGE,
					surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
					elementMetadata = HttpService:JSONEncode({
						exitReason = (if UseRefResult2 then UseRefResult2.current else nil) or "OTHER"
					})
				})
			end
		end, { p1.entryPoint })
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: InventoryRecentSearchTermsAppStorageModule (upval), UseStateResult (copy), SuggestedItemTypeEnumModule (upval), FFlagAXInventorySearchUnifiedLogging (upval), UseRefResult2 (copy), INVENTORYSEARCHLANDING (upval), SendPassthroughUnifiedEventLogFunction (upval), MarketplaceUnifiedAction (upval), UnifiedLoggingSurface (upval), UseResult (copy), UseStateResult2_1 (copy), WasLastInputGamepadFunction (upval), UseRefResult (copy), GuiService (upval)
		local List = {}
		
		for ItemPosition, Keyword in InventoryRecentSearchTermsAppStorageModule.findTermsForQuery(UseStateResult) do
			table.insert(List, {
				text = Keyword,
				type = SuggestedItemTypeEnumModule.Recent,
				onActivate = function()
					-- upvalues: FFlagAXInventorySearchUnifiedLogging (upval), UseRefResult2 (upval), INVENTORYSEARCHLANDING (upval), Keyword (copy), ItemPosition (copy), SendPassthroughUnifiedEventLogFunction (upval), MarketplaceUnifiedAction (upval), UnifiedLoggingSurface (upval), UseResult (upval)
					if FFlagAXInventorySearchUnifiedLogging then
						if UseRefResult2 then
							UseRefResult2.current = "RECENT_TERM"
						end
						SendPassthroughUnifiedEventLogFunction({
							action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
							elementName = INVENTORYSEARCHLANDING.RECENT_TERM,
							surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE,
							keyword = Keyword,
							itemPosition = ItemPosition
						})
					end
					UseResult(Keyword)
				end,
				onRemove = function()
					-- upvalues: UseStateResult2_1 (upval), InventoryRecentSearchTermsAppStorageModule (upval), Keyword (copy), WasLastInputGamepadFunction (upval), UseRefResult (upval), GuiService (upval)
					UseStateResult2_1(InventoryRecentSearchTermsAppStorageModule.removeTerm(Keyword))
					
					if WasLastInputGamepadFunction() and UseRefResult.current then
						GuiService.SelectedCoreObject = UseRefResult.current
					end
				end
			})
		end
		return List
	end, { UseStateResult, UseStateResult1, UseResult })
	
	return {
		initialQuery = InitialQuery,
		placeholder = UseLocalizationResult.placeholder,
		recentSearchesTitle = UseLocalizationResult.recentSearchesTitle,
		hasQuery = UseStateResult ~= "",
		recentTerms = UseMemoResult,
		shouldShowEmptyState = #UseMemoResult == 0 and UseStateResult == "",
		padding = {
			top = p1.statusBarHeight or 0,
			left = UseDesignTokensResult.horizontalPadding,
			right = UseDesignTokensResult.horizontalPadding
		},
		searchBarRef = UseRefResult,
		firstRecentTermRef = UseRefResult1,
		onChangeQuery = UseStateResult2,
		onSubmitQuery = UseResult1,
		onClearQuery = ReactModule.useCallback(function()
			-- upvalues: FFlagAXInventorySearchUnifiedLogging (upval), INVENTORYSEARCHLANDING (upval), SendPassthroughUnifiedEventLogFunction (upval), MarketplaceUnifiedAction (upval), UnifiedLoggingSurface (upval), UseStateResult2 (copy)
			if FFlagAXInventorySearchUnifiedLogging then
				SendPassthroughUnifiedEventLogFunction({
					keyword = nil,
					itemPosition = nil,
					action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
					elementName = INVENTORYSEARCHLANDING.CLEAR_BUTTON,
					surface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE
				})
			end
			UseStateResult2("")
		end, {}),
		onCancel = UseResult2
	}
end