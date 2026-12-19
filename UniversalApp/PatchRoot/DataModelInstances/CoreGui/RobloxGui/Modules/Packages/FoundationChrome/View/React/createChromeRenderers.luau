local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local HeaderBarModule = require(Parent.FoundationChrome.Components.HeaderBar)
local NavigationBarModule = require(Parent.FoundationChrome.NavigationBar)
local NavigationRailModule = require(Parent.FoundationChrome.NavigationRail)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1, p2)
	-- upvalues: TypedReactModule (copy), NavigationBarModule (copy), NavigationRailModule (copy), HeaderBarModule (copy)
	local NavigationBar = p1.navigationBar
	local NavigationRail = p1.navigationRail
	
	return {
		renderHeader = function(p3)
			-- upvalues: p1 (copy), TypedReactModule (upval), HeaderBarModule (upval), p2 (copy)
			local HeaderBarOfResult = p1.headerBarOf(p3)
			
			return if HeaderBarOfResult == nil then nil else TypedReactModule.createElement(HeaderBarModule.react(), {
				viewModel = HeaderBarOfResult,
				headerBarWidgets = p2.headerBarWidgets,
				contributionRenderers = p2.contributionRenderers,
				shell = p2.shell
			})
		end,
		NavigationBar = function(p3)
			-- upvalues: NavigationBar (copy), TypedReactModule (upval), NavigationBarModule (upval)
			return if NavigationBar == nil then nil else TypedReactModule.createElement(NavigationBarModule.react(), { viewModel = NavigationBar, zIndex = p3.zIndex })
		end,
		NavigationRail = function(p3)
			-- upvalues: NavigationRail (copy), TypedReactModule (upval), NavigationRailModule (upval), p2 (copy)
			return if NavigationRail == nil then nil else TypedReactModule.createElement(NavigationRailModule.react(), {
				viewModel = NavigationRail,
				contributionRenderers = p2.contributionRenderers,
				zIndex = p3.zIndex
			})
		end
	}
end