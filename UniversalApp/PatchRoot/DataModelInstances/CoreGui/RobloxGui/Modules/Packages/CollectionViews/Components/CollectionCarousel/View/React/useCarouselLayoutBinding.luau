local Parent = script:FindFirstAncestor("CollectionViews").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)

return function(p1)
	-- upvalues: UseBoundModule (copy), TypedReactModule (copy)
	local UseBoundModuleResult = UseBoundModule(p1)
	
	return TypedReactModule.useMemo(function()
		-- upvalues: UseBoundModuleResult (copy)
		return {
			gutter = UseBoundModuleResult:map(function(p2)
				return p2.gutter
			end),
			itemSize = UseBoundModuleResult:map(function(p2)
				return p2.itemSize
			end)
		}
	end, { UseBoundModuleResult })
end