local GetCompositionLayoutModule = require(script:FindFirstAncestor("ViewSwitcher").Parent.AppComposition.getCompositionLayout)

return table.freeze({
	resolveFillBehavior = function(p1): string
		-- upvalues: GetCompositionLayoutModule (copy)
		return if p1 <= GetCompositionLayoutModule().values.compactMaxWidth then "Fill" else "Fit"
	end
})