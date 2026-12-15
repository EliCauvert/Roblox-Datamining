local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local UseNavigationRailVariantsModule = require(script.Parent.useNavigationRailVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1)
	-- upvalues: UseTokensModule (copy), UseNavigationRailVariantsModule (copy), ReactModule (copy)
	local Widths = UseNavigationRailVariantsModule(UseTokensModule(), p1).widths
	local Collapsed = if p1 then Widths.collapsed else Widths.expanded
	
	return {
		collapseProgress = ReactModule.useMemo(function()
			-- upvalues: ReactModule (upval), p1 (copy)
			return ReactModule.createBinding(if p1 then 1 else 0)
		end, { p1 }),
		railWidth = ReactModule.useMemo(function()
			-- upvalues: ReactModule (upval), Collapsed (copy)
			return ReactModule.createBinding(Collapsed)
		end, { Collapsed })
	}
end