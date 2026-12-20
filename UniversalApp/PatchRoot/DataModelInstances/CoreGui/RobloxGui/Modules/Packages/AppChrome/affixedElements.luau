return {
	order = {
		"navigationRail", "navigationBar", "screenTop", "headerBar", "headerBelowRow",
		"subtab", "screenBottom"
	},
	rows = {
		navigationRail = { region = "navigation", kind = "conditional" },
		navigationBar = { region = "content", kind = "conditional" },
		screenTop = { region = "content", kind = "conditional" },
		headerBar = { region = "content", kind = "conditional" },
		headerBelowRow = { region = "content", kind = "conditional" },
		subtab = { region = "content", kind = "conditional" },
		screenBottom = { region = "content", kind = "conditional" }
	},
	byPosition = {
		screenTop = "screenTop",
		headerBelowRow = "headerBelowRow",
		subtab = "subtab",
		screenBottom = "screenBottom",
		navigationLeading = "navigationRail",
		navigationTrailing = "navigationRail"
	}
}