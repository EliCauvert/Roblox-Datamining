local Components = script:FindFirstAncestor("Components")
local HeroUnit = Components.HeroUnit

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: HeroUnit (copy)
			return require(HeroUnit.View.React.HeroUnitView)
		end
	}
})