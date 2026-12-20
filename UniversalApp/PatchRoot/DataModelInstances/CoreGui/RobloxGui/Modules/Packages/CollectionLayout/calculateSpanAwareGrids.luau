local _ = script:FindFirstAncestor("CollectionLayout").Parent
local GetGridDiagnosticsFunction = require(script.Parent.gridDiagnostics).getGridDiagnostics

local function _(p1, p2, p3, p4)
	if p1 then
		p1.reportError(p2, p3, p4)
	end
end

return {
	processOneGrid = function(p1, NextStartIndex, List, ItemsPerRow: number, MaxRows, Callback, p2)
		-- upvalues: GetGridDiagnosticsFunction (copy)
		local P9 = p2 or GetGridDiagnosticsFunction()
		local ScaledMaxRows = MaxRows * ItemsPerRow
		local List1 = {}
		local v1 = 0
		local v2 = 1
		local Layout = {}
		
		local function nextFreePosition(p3: number): number
			-- upvalues: ItemsPerRow (copy), Layout (copy)
			repeat
				local NewFloored = math.floor(p3 / ItemsPerRow) + 1
				local Inverted: boolean = not Layout[NewFloored] or Layout[NewFloored][p3 % ItemsPerRow + 1] ~= -1
				if not Inverted then
					p3 += 1
				end
			until Inverted
			return p3
		end
		
		local function writeLayoutCell(NewFloored, Col, Index)
			-- upvalues: MaxRows (copy), P9 (copy), ItemsPerRow (copy), Layout (copy)
			if MaxRows < NewFloored then
				local config = {
					row = NewFloored,
					col = Col,
					maxRows = MaxRows,
					itemsPerRow = ItemsPerRow
				}
				
				if P9 then
					P9.reportError("CalculateSpanAwareGrids_LayoutWritePastMaxRows", "writeLayoutCell attempted to write past maxRows", config)
				end
				return
			else
				if not Layout[NewFloored] then
					Layout[NewFloored] = {}
				end
				Layout[NewFloored][Col] = Index
			end
		end
		
		local function tryPlaceSpanTile(Index, SpanConfig): boolean
			-- upvalues: nextFreePosition (copy), v1 (ref), ItemsPerRow (copy), v2 (ref), MaxRows (copy), p1 (copy), Layout (copy), writeLayoutCell (copy)
			local ColSpan: number = SpanConfig.colSpan
			local RowSpan: number = SpanConfig.rowSpan
			local MinRowPadding = SpanConfig.minRowPadding
			local AlignmentType = SpanConfig.alignmentType
			local NextFreePositionResult: number = nextFreePosition(v1)
			local NewFloored = math.floor(NextFreePositionResult / ItemsPerRow) + 1
			local NewNextFreePositionResult = NextFreePositionResult % ItemsPerRow + 1
			
			if NewFloored < v2 then
				return false
			end
			if AlignmentType == "LeftPin" and NewNextFreePositionResult ~= 1 then
				return false
			end
			if AlignmentType == "RightPin" and NewNextFreePositionResult + ColSpan - 1 ~= ItemsPerRow then
				return false
			end
			if ItemsPerRow < NewNextFreePositionResult + ColSpan - 1 then
				return false
			end
			if MaxRows < NewFloored + RowSpan - 1 then
				return false
			end
			if RowSpan > 1 and #p1 - Index < NewNextFreePositionResult - 1 then
				return false
			end
			for i = 0, RowSpan - 1 do
				for i1 = 0, ColSpan - 1 do
					local NewNewFloored = NewFloored + i
					
					if Layout[NewNewFloored] and Layout[NewNewFloored][NewNextFreePositionResult + i1] ~= nil then
						return false
					end
				end
			end
			for i2 = 0, RowSpan - 1 do
				for i3 = 0, ColSpan - 1 do
					writeLayoutCell(NewFloored + i2, NewNextFreePositionResult + i3, -1)
				end
			end
			writeLayoutCell(NewFloored, NewNextFreePositionResult, Index)
			v1 = NextFreePositionResult + ColSpan
			v2 = NewFloored + RowSpan - 1 + MinRowPadding
			
			return true
		end
		
		local function tryPlaceDeferredSpanTiles()
			-- upvalues: List1 (copy), tryPlaceSpanTile (copy)
			while #List1 > 0 do
				local Entry = List1[1]
				
				if not tryPlaceSpanTile(Entry.index, Entry.spanConfig) then break end
				table.remove(List1, 1)
			end
		end
		
		for _, value in List do
			if #List1 > 0 then
				table.insert(List1, value)
			elseif not tryPlaceSpanTile(value.index, value.spanConfig) then
				table.insert(List1, value)
			end
		end
		local NextStartIndex1: number = NextStartIndex
		
		for i = NextStartIndex, #p1 do
			local v3 = p1[i]
			
			if v3 then
				if ScaledMaxRows <= v1 then break end
				local CallbackResult = Callback(v3, i)
				
				if CallbackResult then
					if #List1 > 0 then
						table.insert(List1, { index = i, spanConfig = CallbackResult })
					elseif not tryPlaceSpanTile(i, CallbackResult) then
						table.insert(List1, { index = i, spanConfig = CallbackResult })
					end
					NextStartIndex1 = i + 1
				else
					local NextFreePositionResult: number = nextFreePosition(v1)
					
					if ScaledMaxRows <= NextFreePositionResult then break end
					writeLayoutCell(math.floor(NextFreePositionResult / ItemsPerRow) + 1, NextFreePositionResult % ItemsPerRow + 1, i)
					v1 = NextFreePositionResult + 1
					tryPlaceDeferredSpanTiles()
					NextStartIndex1 = i + 1
				end
			else
				local config = {
					allEntriesCount = #p1,
					indexInAllEntries = i,
					itemsPerRow = ItemsPerRow
				}
				
				if P9 then
					P9.reportError("CalculateSpanAwareGrids_InvalidEntry", "calculateSpanAwareGrids called with an invalid entry", config)
				end
				NextStartIndex1 = i + 1
			end
		end
		return {
			pendingSpanTiles = List1,
			nextStartIndex = NextStartIndex1,
			layout = Layout
		}
	end
}