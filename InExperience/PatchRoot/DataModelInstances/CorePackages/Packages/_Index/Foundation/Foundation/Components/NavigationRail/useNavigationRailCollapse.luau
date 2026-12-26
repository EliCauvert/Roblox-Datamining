-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local NavigationRailItemContextModule = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local GetLabelTransparencyModule = require(script.Parent.getLabelTransparency)
local UseSettledRailCollapseModule = require(script.Parent.useSettledRailCollapse)

return function()
	-- upvalues: ReactModule (copy), NavigationRailItemContextModule (copy), UseSettledRailCollapseModule (copy), GetLabelTransparencyModule (copy)
	local UseContextResult = ReactModule.useContext(NavigationRailItemContextModule)
	local UseSettledRailCollapseModuleResult = UseSettledRailCollapseModule(false)
	local CollapseProgress = UseContextResult.collapseProgress or UseSettledRailCollapseModuleResult.collapseProgress
	
	return {
		isAnimating = UseContextResult.isResizing == true,
		isCollapsed = UseContextResult.isTargetCollapsed == true,
		labelTransparency = ReactModule.useMemo(function()
			-- upvalues: CollapseProgress (copy), GetLabelTransparencyModule (upval)
			return CollapseProgress:map(GetLabelTransparencyModule)
		end, { CollapseProgress }),
		progress = CollapseProgress
	}
end