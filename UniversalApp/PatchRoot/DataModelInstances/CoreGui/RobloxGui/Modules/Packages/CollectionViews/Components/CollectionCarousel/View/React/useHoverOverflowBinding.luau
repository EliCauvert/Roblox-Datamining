local TypedReactModule = require(script:FindFirstAncestor("CollectionViews").Parent.TypedReact.TypedReact)

return function(p1, ItemSize, IsScrolling, Gutter)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.useMemo(function()
		-- upvalues: p1 (copy), TypedReactModule (upval), ItemSize (copy), IsScrolling (copy), Gutter (copy)
		if p1 then
			local function _(p2, p3: number): number
				return if p2 then 0 else p3 * 0.5
			end
			
			local JoinBindingsResult = TypedReactModule.joinBindings({
				itemSize = ItemSize,
				isScrolling = IsScrolling,
				gutter = Gutter
			})
			
			return {
				rowSize = JoinBindingsResult:map(function(p2): UDim2
					local Gutter: number = p2.gutter
					
					return UDim2.new(1, -(if p2.isScrolling then 0 else Gutter * 0.5) * 2, 0, p2.itemSize.Y)
				end),
				rowPosition = JoinBindingsResult:map(function(p2): UDim2
					local Gutter: number = p2.gutter
					
					return UDim2.new(0, if p2.isScrolling then 0 else Gutter * 0.5, 0, 500)
				end),
				clipSize = JoinBindingsResult:map(function(p2): UDim2
					local Gutter: number = p2.gutter
					
					return UDim2.new(1, (if p2.isScrolling then 0 else Gutter * 0.5) * 2, 1, 1000)
				end),
				clipPosition = JoinBindingsResult:map(function(p2): UDim2
					local Gutter: number = p2.gutter
					
					return UDim2.new(0, -(if p2.isScrolling then 0 else Gutter * 0.5), 0, -500)
				end),
				itemsSize = ItemSize:map(function(p2): UDim2
					return UDim2.new(1, 0, 0, p2.Y)
				end)
			}
		else
			return nil
		end
	end, { p1, ItemSize, IsScrolling, Gutter })
end