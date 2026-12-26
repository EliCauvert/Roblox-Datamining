-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagEnableSplitPane = require(script:FindFirstAncestor("AppComposition").Parent.SharedFlags).FFlagEnableSplitPane

return {
	NavigationRegion = if FFlagEnableSplitPane then { Root = "composition-navigation-root" } else nil,
	ContentRegion = {
		Root = "composition-content-root",
		Header = "composition-content-header",
		Body = "composition-content-body"
	},
	SupportRegion = if FFlagEnableSplitPane then {
		Root = "composition-support-root",
		Collapsed = "composition-support-collapsed"
	} else nil,
	Layout = {
		Discovery = "composition-layout-discovery",
		Detail = "composition-layout-detail"
	},
	Utility = { ClipAtMaxWidth = "composition-clip-at-max-width" }
}