-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local NavigationRailItemContextModule = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local SectionHeaderModule = require(script.Parent.NavigationRailItem.SectionHeader)
local ViewModule = require(Foundation.Components.View)

return function(Frame)
	-- upvalues: ReactModule (copy), NavigationRailItemContextModule (copy), ViewModule (copy), SectionHeaderModule (copy)
	local UseContextResult = ReactModule.useContext(NavigationRailItemContextModule)
	local NoIsCollapsed: boolean = UseContextResult.heldWidth ~= nil and not Frame.isCollapsed
	
	if Frame.sectionTitle == nil and Frame.hasDivider ~= true then
		return nil
	else
		return ReactModule.createElement(ViewModule, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		}, {
			Header = ReactModule.createElement(SectionHeaderModule, {
				isListBreak = true,
				LayoutOrder = 1,
				hasDivider = Frame.hasDivider == true,
				sectionTitle = Frame.sectionTitle,
				isCompact = Frame.isCollapsed,
				isTargetCollapsed = UseContextResult.isTargetCollapsed,
				testId = Frame.testId,
				isHeld = NoIsCollapsed,
				heldWidth = UseContextResult.heldWidth,
				isResizing = UseContextResult.isResizing,
				collapseProgress = UseContextResult.collapseProgress,
				railWidth = UseContextResult.railWidth
			})
		})
	end
end