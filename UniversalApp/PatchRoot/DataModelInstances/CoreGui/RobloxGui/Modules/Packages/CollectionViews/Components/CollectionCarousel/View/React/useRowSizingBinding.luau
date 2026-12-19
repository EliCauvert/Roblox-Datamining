local TypedReactModule = require(script:FindFirstAncestor("CollectionViews").Parent.TypedReact.TypedReact)

return function(ItemSize, Gutter, p1)
	-- upvalues: TypedReactModule (copy)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), ItemSize (copy), Gutter (copy)
		local MapResult = TypedReactModule.joinBindings({ itemSize = ItemSize, gutter = Gutter }):map(function(p2)
			return {
				itemSize = UDim2.new(0, p2.itemSize.X, 1, 0),
				columnGap = p2.gutter
			}
		end)
		
		return {
			sizing = MapResult,
			itemSize = MapResult:map(function(p2)
				return p2.itemSize
			end),
			columnGap = MapResult:map(function(p2): UDim
				return UDim.new(0, p2.columnGap)
			end)
		}
	end, { ItemSize, Gutter })
	
	return UseMemoResult, (TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), p1 (copy)
		return UseMemoResult.sizing:map(function(p2): UDim2
			-- upvalues: p1 (upval)
			return UDim2.fromOffset((p1 - 1) * p2.columnGap + p1 * p2.itemSize.X.Offset, 0)
		end)
	end, { UseMemoResult, p1 }))
end