local Components = script:FindFirstAncestor("Components")
local StudioCta = Components.StudioCta

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "StudioCta" }, {
	viewModel = require(StudioCta.StudioCtaViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: StudioCta (copy)
			return require(StudioCta.View.React.StudioCtaView)
		end
	}
})