local SearchLanding = script:FindFirstAncestor("SearchLanding")
local Parent = SearchLanding.Parent

return require(Parent.SduiPage.routeSduiPage)(require(SearchLanding.Generated.SearchLandingDefinition), {
	viewModel = require(SearchLanding.SearchLandingViewModel),
	view = {
		react = function()
			-- upvalues: SearchLanding (copy)
			return require(SearchLanding.View.React.SearchLandingStickyHeader)
		end,
		stickyHeader = function()
			-- upvalues: SearchLanding (copy)
			return require(SearchLanding.View.React.SearchLandingStickyHeader)
		end,
		bodyReplacement = function()
			-- upvalues: SearchLanding (copy)
			return require(SearchLanding.View.React.SearchLandingBodyReplacement)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	},
	extensions = require(SearchLanding.SearchLandingPageExtensions)
})