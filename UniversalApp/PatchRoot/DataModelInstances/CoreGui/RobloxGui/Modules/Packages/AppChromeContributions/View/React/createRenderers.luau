local _ = script:FindFirstAncestor("AppChromeContributions").Parent
local CreateSubtabRowModule = require(script.Parent.createSubtabRow)

return function(p1, p2, p3)
	-- upvalues: CreateSubtabRowModule (copy)
	return {
		screenTop = require(script.Parent.TopBannerHost),
		headerBelowRow = require(script.Parent.BannerContainerHost),
		subtab = CreateSubtabRowModule(p1),
		screenBottom = if p3 then require(script.Parent.createStickyShortcutBar)(p3) else nil,
		navigationLeading = require(script.Parent.NavigationDrawerButton),
		navigationTrailing = require(script.Parent.createStudioCtaItem)(p2)
	}
end