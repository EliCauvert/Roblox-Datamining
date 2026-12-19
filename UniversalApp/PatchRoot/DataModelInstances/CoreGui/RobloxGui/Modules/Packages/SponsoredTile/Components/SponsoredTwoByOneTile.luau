local Components = script:FindFirstAncestor("Components")
local SponsoredTwoByOneTile = Components.SponsoredTwoByOneTile

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SponsoredTwoByOneTile" }, {
	viewModel = require(SponsoredTwoByOneTile.SponsoredTwoByOneTileViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SponsoredTwoByOneTile (copy)
			return require(SponsoredTwoByOneTile.View.React.SponsoredTwoByOneTileView)
		end
	}
})