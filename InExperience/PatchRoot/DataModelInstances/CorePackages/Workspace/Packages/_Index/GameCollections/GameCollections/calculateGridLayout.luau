-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.8ms ]]

local Parent = script:FindFirstAncestor("GameCollections").Parent
local _ = require(Parent.DiscoveryTypes)
local ReportWarningFunction = require(Parent.DiscoveryAnalytics).Points.reportWarning
local LoggingProtocolModule = require(Parent.LoggingProtocol)

local function removeFromAvailableCells(List, A, Key)
	for i = 1, #List do
		local Item = List[i]
		
		if Item.X == A and Item.Y == Key then
			table.remove(List, i)
			break
		end
	end
end

local function markOccupiedCell(p1, p2: number, Key: number, p3, p4: number, p5: number, p6)
	-- upvalues: removeFromAvailableCells (copy)
	p1[Key] = p1[Key] or {}
	p1[Key][p2] = p3
	local Largest = math.max(p4, Key)
	local Largest1 = math.max(p5, p2)
	
	if p6 then
		removeFromAvailableCells(p6, p2, Key)
	end
	return Largest, Largest1
end

local function isCellOccupied(p1, p2, p3): boolean --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
	return if p1[p3] then p1[p3][p2] ~= nil else false
end

local function canInsertItem(p1, X: number, LastRow: number, p2: number, p3: number, p4): boolean
	-- upvalues: isCellOccupied (copy)
	if p4 < X + p2 - 1 then
		return false
	end
	for i = 0, p3 - 1 do
		for i1 = 0, p2 - 1 do
			local NewX = X + i1
			local NewLastRow = LastRow + i
			
			if isCellOccupied(p1, NewX, NewLastRow) then
				return false
			end
		end
	end
	return true
end

local function markItemCells(p5, X: number, LastRow: number, p6, p7: number, p8: number, p9: number, p10: number, AvailableCells)
	-- upvalues: removeFromAvailableCells (copy)
	p5[LastRow] = p5[LastRow] or {}
	p5[LastRow][X] = p6
	local Largest = math.max(p9, LastRow)
	local Largest1 = math.max(p10, X)
	
	if AvailableCells then
		removeFromAvailableCells(AvailableCells, X, LastRow)
	end
	local Largest2: number = Largest
	local Largest3: number = Largest1
	
	for i = 0, p8 - 1 do
		for i1 = 0, p7 - 1 do
			if i1 ~= 0 or i ~= 0 then
				local NewX = X + i1
				local NewLastRow = LastRow + i
				p5[NewLastRow] = p5[NewLastRow] or {}
				p5[NewLastRow][NewX] = -1
				local Largest31 = math.max(Largest2, NewLastRow)
				local Largest4 = math.max(Largest3, NewX)
				
				if AvailableCells then
					removeFromAvailableCells(AvailableCells, NewX, NewLastRow)
				end
				Largest2 = Largest31
				Largest3 = Largest4
			end
		end
	end
	return Largest2, Largest3
end

local function findPinnedInsertionPointAndMarkOccupiedItem(Layout, p11, ColSpan: number, RowSpan, p12: number, Largest, Largest1, p13, p14: number, p15, Ceiled)
	-- upvalues: ReportWarningFunction (copy), LoggingProtocolModule (copy), canInsertItem (copy), markItemCells (copy)
	local p16 = p15 or 1
	
	if p12 < ColSpan then
		ReportWarningFunction(LoggingProtocolModule.default, "InvalidGrid", `Item {p11} has colSpan {ColSpan} greater than itemsPerRow {p12}`)
		
		return Largest, Largest1, nil
	end
	if p14 < 1 or p12 < p14 + ColSpan - 1 then
		ReportWarningFunction(LoggingProtocolModule.default, "InvalidGrid", `Item {p11} cannot be pinned at column {p14} with colSpan {ColSpan} in grid with {p12} columns`)
		
		return Largest, Largest1, nil
	end
	while p16 <= Ceiled do
		if p13.lastRow < p16 then
			local LastRow = p13.lastRow
			p13.lastRow = p16
			
			for i = LastRow * p12 + 1, p16 * p12 do
				table.insert(p13.availableCells, Vector2.new((i - 1) % p12 + 1, math.floor((i - 1) / p12) + 1))
			end
		end
		if canInsertItem(Layout, p14, p16, ColSpan, RowSpan, p12) then
			Largest, Largest1 = markItemCells(Layout, p14, p16, p11, ColSpan, RowSpan, Largest, Largest1, p13.availableCells)
			
			return Largest, Largest1, p16
		end
		p16 += 1
	end
	ReportWarningFunction(LoggingProtocolModule.default, "InvalidGrid", `Item {p11} at column {p14} with colSpan {ColSpan} could not be placed within allowed rows`)
	
	return Largest, Largest1, nil
end

local function findInsertionPointAndMarkOccupiedItem(Layout, p17, ColSpan, RowSpan, p18: number, Largest: number, Largest1, p19)
	-- upvalues: ReportWarningFunction (copy), LoggingProtocolModule (copy), canInsertItem (copy), markItemCells (copy)
	if p18 < ColSpan then
		ReportWarningFunction(LoggingProtocolModule.default, "InvalidGrid", `Item {p17} has colSpan {ColSpan} greater than itemsPerRow {p18}`)
		
		return Largest, Largest1
	end
	if p19.lastRow < Largest + 1 then
		local LastRow = p19.lastRow
		local NewLargest = Largest + 1
		p19.lastRow = NewLargest
		
		for i = LastRow * p18 + 1, NewLargest * p18 do
			table.insert(p19.availableCells, Vector2.new((i - 1) % p18 + 1, math.floor((i - 1) / p18) + 1))
		end
	end
	local Index = 1
	local X = nil
	local Y = nil
	while Index <= #p19.availableCells do
		local AvailableCell = p19.availableCells[Index]
		X = AvailableCell.X
		Y = AvailableCell.Y
		
		if canInsertItem(Layout, X, Y, ColSpan, RowSpan, p18) then
			Largest, Largest1 = markItemCells(Layout, X, Y, p17, ColSpan, RowSpan, Largest, Largest1, p19.availableCells)
			
			return Largest, Largest1
		end
		Index += 1
	end
	return Largest, Largest1
end

return function(p20, p21: number, p22)
	-- upvalues: findPinnedInsertionPointAndMarkOccupiedItem (copy), findInsertionPointAndMarkOccupiedItem (copy)
	if not p21 or p21 <= 0 then
		return { totalRows = 0, totalCols = 0, layout = {} }
	end
	local Layout = {}
	local Largest = 0
	local Largest1 = 0
	local Config = { lastRow = 0, availableCells = {} }
	local Flag = false
	local A = 1
	local Total = 0
	
	for i = 1, p20 do
		local v1 = p22 and p22[i]
		Total += (v1 and v1.colSpan or 1) * (v1 and v1.rowSpan or 1)
	end
	local CeiledTotal = math.ceil(Total / p21)
	local CeiledTotal1: number = if Total % p21 == 0 then CeiledTotal else math.max(1, CeiledTotal - 1)
	for i = 1, p20 do
		local ColSpan = p22 and p22[i] and p22[i].colSpan or 1
		local RowSpan = p22 and p22[i] and p22[i].rowSpan or 1
		local AlignmentType = p22 and p22[i] and p22[i].alignmentType or nil
		local MinRowPadding = p22 and p22[i] and p22[i].minRowPadding or 0
		
		if ColSpan ~= 1 or RowSpan ~= 1 or AlignmentType then
			Flag = true
		end
		if Flag then
			if AlignmentType == "RightPin" then
				local PinnedInsertionPointAndMarkOccupiedItem3
				Largest, Largest1, PinnedInsertionPointAndMarkOccupiedItem3 = findPinnedInsertionPointAndMarkOccupiedItem(Layout, i, ColSpan, RowSpan, p21, Largest, Largest1, Config, p21 - ColSpan + 1, A, CeiledTotal1)
				
				if PinnedInsertionPointAndMarkOccupiedItem3 and MinRowPadding and MinRowPadding > 0 then
					A = PinnedInsertionPointAndMarkOccupiedItem3 + MinRowPadding
				end
			elseif AlignmentType == "LeftPin" then
				local PinnedInsertionPointAndMarkOccupiedItem3_1
				Largest, Largest1, PinnedInsertionPointAndMarkOccupiedItem3_1 = findPinnedInsertionPointAndMarkOccupiedItem(Layout, i, ColSpan, RowSpan, p21, Largest, Largest1, Config, 1, A, CeiledTotal)
				
				if PinnedInsertionPointAndMarkOccupiedItem3_1 and MinRowPadding and MinRowPadding > 0 then
					A = PinnedInsertionPointAndMarkOccupiedItem3_1 + MinRowPadding
				end
			else
				Largest, Largest1 = findInsertionPointAndMarkOccupiedItem(Layout, i, ColSpan, RowSpan, p21, Largest, Largest1, Config)
			end
		else
			local NewI = (i - 1) % p21 + 1
			local NewFlooredI = math.floor((i - 1) / p21) + 1
			Layout[NewFlooredI] = Layout[NewFlooredI] or {}
			Layout[NewFlooredI][NewI] = i
			Largest = math.max(Largest, NewFlooredI)
			Largest1 = math.max(Largest1, NewI)
		end
	end
	return {
		layout = Layout,
		totalRows = Largest,
		totalCols = Largest1
	}
end