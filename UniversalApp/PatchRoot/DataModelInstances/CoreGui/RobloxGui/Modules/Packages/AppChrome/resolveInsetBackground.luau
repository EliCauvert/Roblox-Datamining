return function(p1)
	local Insets = p1.insets
	local config = {
		visible = false,
		isRailOnly = false,
		railWidth = 0,
		contentRight = nil,
		insets = Insets
	}
	local IsTopAbove: boolean = Insets.top > 0 or (Insets.bottom > 0 or (Insets.left > 0 or Insets.right > 0))
	local IsRail = p1.placement == "rail"
	
	if not p1.isUsingDeviceSafeInsets or not IsTopAbove and not p1.isTouch then
		return config
	elseif p1.isRevealingSceneBehind and not IsRail then
		return config
	elseif IsRail and not p1.isNavBarVisible and not p1.shouldKeepInsetBackground then
		return config
	else
		local IsRevealingSceneBehind = IsRail and p1.isRevealingSceneBehind
		
		return {
			visible = true,
			isRailOnly = IsRevealingSceneBehind,
			insets = Insets,
			railWidth = p1.railWidth,
			contentRight = if IsRevealingSceneBehind then nil else p1.contentRight
		}
	end
end