local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local _ = require(Parent.DiscoveryHeroUnit)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SduiHeroUnitAdChipModule = require(ServerDrivenUi.Content.SduiHeroUnitAdChip)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystemModule.SduiComponentType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local FindAnalyticsFieldInAncestorsFunction = SduiCoreSystemModule.findAnalyticsFieldInAncestors
local GameTileOverflowMenuActionFunction = require(Parent.DiscoveryAnalytics).Events.gameTileOverflowMenuAction
local GetOverflowMenuSignalStoreFunction = require(Parent.AppBlox).getOverflowMenuSignalStore
local GetSduiComponentWrapperFunction = SduiCoreSystemModule.getSduiComponentWrapper
local UseGameTileOverflowMenuFocusNavigationFunction = require(Parent.GameTile).useGameTileOverflowMenuFocusNavigation
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseUidRefStringFunction = SduiCoreSystemModule.useUidRefString
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning

local function _(p1, p2)
	-- upvalues: FindAnalyticsFieldInAncestorsFunction (copy)
	local AnalyticsFieldInAncestors = FindAnalyticsFieldInAncestorsFunction(p1, p2)
	
	return if AnalyticsFieldInAncestors == nil or AnalyticsFieldInAncestors == "" then nil else tostring(AnalyticsFieldInAncestors)
end

local function AdChipOverflowMenu(p1)
	-- upvalues: UseTokensFunction (copy), UseGameTileOverflowMenuFocusNavigationFunction (copy), ReactModule (copy), GetSduiComponentWrapperFunction (copy), PopoverAlign (copy), PopoverSide (copy)
	return ReactModule.createElement(GetSduiComponentWrapperFunction(p1.componentConfig), {
		debugName = "SduiHeroUnit.OverflowMenu",
		componentConfig = p1.componentConfig,
		sduiContext = p1.sduiContext,
		extraLocalProps = {
			hasOverflowButton = false,
			includeMenuItemTelemetry = true,
			shouldShowAnchor = true,
			zIndex = 5,
			anchorPoint = Vector2.new(0, 0),
			menuKey = p1.menuKey,
			onMenuOpenChanged = p1.onMenuOpenChanged,
			popoverAlign = PopoverAlign.Start,
			popoverSide = PopoverSide.Bottom,
			position = UDim2.fromOffset(p1.contentPadding, p1.contentPadding + UseTokensFunction().Size.Size_600),
			setFocusRef = UseGameTileOverflowMenuFocusNavigationFunction(p1.menuKey, p1.isSelected, p1.parentRef, p1.onMenuOpenChanged)
		}
	})
end

return function(p1, SduiContext, ComponentConfig)
	-- upvalues: UseUidRefStringFunction (copy), FindAnalyticsFieldInAncestorsFunction (copy), ReactModule (copy), SduiErrorType (copy), SduiComponentType (copy), GameTileOverflowMenuActionFunction (copy), FFlagLuaAppEnableNxMRoduxApportioning (copy), GetOverflowMenuSignalStoreFunction (copy), SduiHeroUnitAdChipModule (copy), AdChipOverflowMenu (copy)
	local Current = UseUidRefStringFunction().current
	local AdFlag = FindAnalyticsFieldInAncestorsFunction("adFlag", p1)
	local Text = if AdFlag == nil or AdFlag == "" then nil else tostring(AdFlag)
	local IsTrue = Text == "true"
	local HasComponentConfig: boolean = Text == nil and ComponentConfig ~= nil
	ReactModule.useEffect(function()
		-- upvalues: HasComponentConfig (copy), SduiContext (copy), SduiErrorType (upval), SduiComponentType (upval)
		if HasComponentConfig then
			SduiContext.dependencies.logger.reportError(SduiErrorType.InvalidProps, {
				message = "Missing adFlag analytics field with overflowMenuComponent set",
				propName = "overflowMenuComponent",
				componentType = SduiComponentType.HeroUnit
			}, SduiContext.appPage)
		end
	end, { HasComponentConfig, SduiContext })
	local UniverseId = FindAnalyticsFieldInAncestorsFunction("universeId", p1)
	local Text1 = if UniverseId == nil or UniverseId == "" then nil else tostring(UniverseId)
	local CollectionId = FindAnalyticsFieldInAncestorsFunction("collectionId", p1)
	local Text11 = if CollectionId == nil or CollectionId == "" then nil else tostring(CollectionId)
	local AppPage = SduiContext.appPage
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: GameTileOverflowMenuActionFunction (upval), Text1 (copy), Text11 (copy), FFlagLuaAppEnableNxMRoduxApportioning (upval), AppPage (copy)
		GameTileOverflowMenuActionFunction({
			universeId = Text1,
			sortId = Text11,
			contentType = if FFlagLuaAppEnableNxMRoduxApportioning then "Game" else nil,
			actionType = if p2 then "GameTileOverflowMenuClosed" else "GameTileOverflowMenuOpened"
		}, AppPage or "Unknown")
	end, { Text1, Text11, AppPage })
	local HasComponentConfig1: boolean = IsTrue and ComponentConfig ~= nil
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: GetOverflowMenuSignalStoreFunction (upval), Current (copy), UseResult (copy)
		local OverflowMenuSignalStore = GetOverflowMenuSignalStoreFunction()
		local IsMenuOpen = OverflowMenuSignalStore.getIsMenuOpen(Current)
		OverflowMenuSignalStore.toggleMenu(Current)
		UseResult(IsMenuOpen)
	end, { Current, UseResult })
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: ComponentConfig (copy), ReactModule (upval), AdChipOverflowMenu (upval), Current (copy), UseResult (copy), SduiContext (copy)
		return if ComponentConfig then ReactModule.createElement(AdChipOverflowMenu, {
			componentConfig = ComponentConfig,
			contentPadding = p2.contentPadding or 0,
			isSelected = p2.isSelected,
			menuKey = Current,
			onMenuOpenChanged = UseResult,
			parentRef = p2.parentRef,
			sduiContext = SduiContext
		}) else nil
	end, { ComponentConfig, SduiContext, UseResult, Current })
	local TriggerFeedbackFunction = SduiContext.dependencies.triggerFeedback
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: GetOverflowMenuSignalStoreFunction (upval), TriggerFeedbackFunction (copy), Current (copy), AppPage (copy), Text1 (copy), Text11 (copy), UseResult (copy)
		local OverflowMenuSignalStore = GetOverflowMenuSignalStoreFunction()
		
		if TriggerFeedbackFunction and not OverflowMenuSignalStore.getIsMenuOpen(Current) then
			TriggerFeedbackFunction("TileLongPress", "Press", AppPage or "Unknown", { universeId = Text1, sortId = Text11 })
		end
		OverflowMenuSignalStore.openMenu(Current)
		UseResult(false)
	end, {
		Current, TriggerFeedbackFunction, AppPage, Text1, Text11, UseResult
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: HasComponentConfig1 (copy), ReactModule (upval), SduiHeroUnitAdChipModule (upval), UseResult1 (copy)
		return if HasComponentConfig1 then ReactModule.createElement(SduiHeroUnitAdChipModule, { onActivated = UseResult1 }) else nil
	end, { HasComponentConfig1, UseResult1 })
	local UseResult4 = if HasComponentConfig1 then UseResult2 else nil
	
	if HasComponentConfig1 then
		return UseMemoResult, UseResult4, UseResult3
	else
		return UseMemoResult, UseResult4, nil
	end
end