local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(ItemSize, Gutter, p1, ScrollingEnabled, AutomaticSize)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), ItemSize (copy), Gutter (copy), p1 (copy), ScrollingEnabled (copy), AutomaticSize (copy), FoundationModule (upval)
		return {
			CanvasSize = TypedReactModule.joinBindings({ itemSize = ItemSize, gutter = Gutter }):map(function(p2): UDim2
				-- upvalues: p1 (upval)
				local ItemSize = p2.itemSize
				local Gutter = p2.gutter
				
				return UDim2.new(0, math.max(0, p1 * (ItemSize.X + Gutter) - Gutter), 0, ItemSize.Y)
			end),
			ScrollingEnabled = ScrollingEnabled,
			ScrollingDirection = Enum.ScrollingDirection.X,
			AutomaticSize = AutomaticSize,
			scrollBarVisibility = FoundationModule.Enums.Visibility.None
		}
	end, {
		ItemSize,
		Gutter,
		p1,
		ScrollingEnabled,
		AutomaticSize
	})
end