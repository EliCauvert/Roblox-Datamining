return function(p1)
	local Rounded = math.round(p1.screenTopHeight)
	local NewStatusBarHeight: number = Rounded
	local Rounded1 = 0
	local Rounded2 = 0
	local StatusBarHeight = 0
	
	if p1.isHeaderBarVisible then
		Rounded1 = math.round(p1.headerBelowRowHeight)
		Rounded2 = math.round(p1.subtabHeight)
		NewStatusBarHeight += p1.statusBarHeight + p1.metrics.headerBarHeight(p1.viewportWidth, p1.scope) + Rounded1 + Rounded2
		
		if Rounded2 > 0 then
			StatusBarHeight = p1.statusBarHeight
		end
	end
	local NavigationBarHeightResult = 0
	local NavigationRailWidthResult = 0
	local Panel = 0
	local NewNavButtonHeightResult = 0
	
	if p1.hasNavBar then
		if p1.placement == "bottom" then
			NavigationBarHeightResult = p1.metrics.navigationBarHeight(p1.isFloatingBar, p1.scope)
		elseif p1.placement == "rail" and p1.isNavBarVisible then
			if p1.isContained then
				local PanelMarginResult: number = p1.metrics.panelMargin(p1.scope)
				NavigationRailWidthResult = 2 * PanelMarginResult + p1.metrics.containedNavWidth(p1.scope)
				Panel = PanelMarginResult
				NewNavButtonHeightResult = PanelMarginResult + ((if p1.hasLeading then 1 else 0) + (if p1.hasTrailing then 1 else 0)) * (p1.metrics.navButtonHeight(p1.scope) + PanelMarginResult)
			else
				NavigationRailWidthResult = p1.metrics.navigationRailWidth(p1.isRailExpanded, p1.scope)
			end
		end
	end
	local ScreenBottomHeight = if p1.screenBottomHeight > 0 then if Panel > 0 then p1.screenBottomHeight else math.max(p1.screenBottomHeight - math.ceil(p1.deviceBottomInset), 0) else 0
	
	return {
		top = NewStatusBarHeight,
		bottom = NavigationBarHeightResult + ScreenBottomHeight,
		left = NavigationRailWidthResult,
		panel = Panel,
		navTop = NewNavButtonHeightResult,
		screenTop = Rounded,
		headerBelowRow = Rounded1,
		subtab = Rounded2,
		pinned = StatusBarHeight,
		screenBottom = ScreenBottomHeight
	}
end