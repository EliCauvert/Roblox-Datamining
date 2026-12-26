-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.Promise)
local ReactModule = require(Parent.React)
local _ = require(BuildExperience.Components.SearchBar.SearchBarContainer)
local _ = require(script.Parent.SearchPageView)
local Map = {
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	BackgroundTransparency = 1,
	CanvasSize = UDim2.new(1, 0, 1, 1),
	LayoutOrder = 2,
	ScrollBarThickness = 0,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	Size = UDim2.fromScale(1, 1),
	[ReactModule.Tag] = "fill"
}

return function(p1, ScrollingFrameRef)
	-- upvalues: ReactModule (copy), CryoModule (copy), Map (copy)
	return {
		children = p1.children,
		createFooter = p1.createFooter,
		onBack = p1.onBack,
		onCanvasPositionChangedCallback = p1.onCanvasPositionChangedCallback,
		onCanvasSizeChangedCallback = p1.onCanvasSizeChangedCallback,
		refresh = p1.refresh,
		scrollingElementProps = ReactModule.useMemo(function()
			-- upvalues: CryoModule (upval), Map (upval), p1 (copy)
			return CryoModule.Dictionary.join(Map, p1.scrollingElementProps or {})
		end, { p1.scrollingElementProps }),
		scrollingFrameRef = ScrollingFrameRef,
		searchBarProps = p1.searchBarProps,
		showEmptyState = p1.showEmptyState
	}
end