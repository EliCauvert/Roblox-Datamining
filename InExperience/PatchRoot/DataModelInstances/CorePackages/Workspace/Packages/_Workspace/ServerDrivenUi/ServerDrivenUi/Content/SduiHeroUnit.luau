local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local HeroUnitContainer = require(Parent.DiscoveryHeroUnit).HeroUnitContainer
local SduiAttributionRow = require(Parent.SduiSharedContent).SduiAttributionRow
local SduiTextPillModule = require(ServerDrivenUi.Content.SduiTextPill)
local UseSduiHeroUnitAdMenuModule = require(ServerDrivenUi.Content.useSduiHeroUnitAdMenu)
local _ = require(Parent.SduiCoreSystem)
local FFlagLuaAppHeroUnitAdsRefresh = require(Parent.SharedFlags).FFlagLuaAppHeroUnitAdsRefresh

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), SduiAttributionRow (copy), SduiTextPillModule (copy), FFlagLuaAppHeroUnitAdsRefresh (copy), UseSduiHeroUnitAdMenuModule (copy), CryoModule (copy), HeroUnitContainer (copy)
	local Children = p1.children
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), SduiAttributionRow (upval)
		return if p1.asset then ReactModule.createElement(SduiAttributionRow, {
			image = p1.asset.image,
			title = p1.asset.title,
			subtitle = p1.asset.subtitle,
			rightButtonContent = p1.ctaButtonComponent,
			sduiContext = p1.sduiContext,
			onActivated = p1.onActivated
		}) else nil
	end, {
		p1.asset,
		p1.ctaButtonComponent,
		p1.sduiContext,
		p1.onActivated
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), SduiTextPillModule (upval)
		return if p1.badgeText then ReactModule.createElement(SduiTextPillModule, { sduiContext = p1.sduiContext, text = p1.badgeText }) else nil
	end, { p1.badgeText, p1.sduiContext })
	local RenderOverflowMenu = nil
	local OnTouchLongPress = nil
	local OverlayComponent = nil
	
	if FFlagLuaAppHeroUnitAdsRefresh then
		OverlayComponent, RenderOverflowMenu, OnTouchLongPress = UseSduiHeroUnitAdMenuModule(p1.analyticsContext, p1.sduiContext, p1.overflowMenuComponent)
	end
	return ReactModule.createElement(HeroUnitContainer, ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), UseMemoResult (copy), UseMemoResult1 (copy), p1 (copy), FFlagLuaAppHeroUnitAdsRefresh (upval), OverlayComponent (ref), OnTouchLongPress (ref), RenderOverflowMenu (ref)
		local JoinResult = CryoModule.Dictionary.join({
			bottomRowComponent = UseMemoResult,
			overlayComponent = UseMemoResult1,
			sideMargin = p1.pageSideMargin
		}, p1)
		
		if FFlagLuaAppHeroUnitAdsRefresh then
			if OverlayComponent then
				JoinResult.overlayComponent = OverlayComponent
			end
			JoinResult.onTouchLongPress = OnTouchLongPress
			JoinResult.renderOverflowMenu = RenderOverflowMenu
		end
		return JoinResult
	end, {
		p1, UseMemoResult, UseMemoResult1, p1.pageSideMargin,
		if FFlagLuaAppHeroUnitAdsRefresh then OnTouchLongPress else nil,
		if FFlagLuaAppHeroUnitAdsRefresh then RenderOverflowMenu else nil,
		if FFlagLuaAppHeroUnitAdsRefresh then OverlayComponent else nil
	}), Children)
end)