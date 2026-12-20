local CreateGridBandsModule = require(script:FindFirstAncestor("SduiCollections").Parent.CollectionViews.Components.CollectionGrid.createGridBands)

return function(p1)
	-- upvalues: CreateGridBandsModule (copy)
	local GridFunction = p1.grid
	
	local function _(p2)
		-- upvalues: GridFunction (copy)
		return (GridFunction(p2))
	end
	
	local t = {}
	
	local _ = function(Callback)
		-- upvalues: GridFunction (copy)
		return function(p2)
			-- upvalues: Callback (copy), GridFunction (upval)
			return Callback(GridFunction(p2), p2)
		end
	end
	
	local function v4(p2, p3)
		return p2.geometry(p3)
	end
	
	local function Geometry(p2)
		-- upvalues: v4 (copy), GridFunction (copy)
		return v4(GridFunction(p2), p2)
	end
	
	local function v6(p2, p3)
		return p2.itemsPerRow(p3)
	end
	
	local function ItemsPerRow(p2)
		-- upvalues: v6 (copy), GridFunction (copy)
		return v6(GridFunction(p2), p2)
	end
	
	local function v8(p2, p3)
		return p2.focusTargetIndex(p3)
	end
	
	return (CreateGridBandsModule({
		geometry = Geometry,
		itemsPerRow = ItemsPerRow,
		cellOf = function(Key, p2)
			-- upvalues: GridFunction (copy), t (copy), p1 (copy)
			local ItemRecordsResult = GridFunction(p2).itemRecords(p2)
			local AtResult = if Key <= ItemRecordsResult.count then ItemRecordsResult.at(Key) else nil
			
			if AtResult == nil then
				t[Key] = nil
				
				return nil
			end
			local NodeOfResult = p1.nodeOf(Key, p2)
			local Span = p1.spanOf(p2)(Key)
			local CellGeometryResult = p1.cellGeometry(p2)
			local Entry = t[Key]
			
			if Entry and Entry.record == AtResult and Entry.node == NodeOfResult and Entry.span == Span and Entry.gutter == CellGeometryResult.gutter and Entry.verticalGap == CellGeometryResult.verticalGap then
				return Entry
			else
				local config = {
					record = AtResult,
					node = NodeOfResult,
					span = Span,
					gutter = CellGeometryResult.gutter,
					verticalGap = CellGeometryResult.verticalGap,
					innerWrapperSize = if Span == nil then nil else UDim2.new(Span.colSpan or 1, CellGeometryResult.gutter * ((Span.colSpan or 1) - 1), Span.rowSpan or 1, CellGeometryResult.verticalGap * ((Span.rowSpan or 1) - 1))
				}
				t[Key] = config
				
				return config
			end
		end,
		focusTargetIndex = function(p2)
			-- upvalues: v8 (copy), GridFunction (copy)
			return v8(GridFunction(p2), p2)
		end,
		onMountBand = function(p2, p3)
			-- upvalues: GridFunction (copy)
			return GridFunction(false).onMountBand(p2, p3)
		end,
		onFocusTargetTaken = function()
			-- upvalues: GridFunction (copy)
			GridFunction(false).onFocusTargetTaken()
		end,
		stamp = p1.stamp
	}))
end