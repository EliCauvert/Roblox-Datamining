-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.6ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local _ = require(RecycledInlineLayout.Types)
local _ = require(RecycledInlineLayout.Layout.flatten)
local MergeModule = require(RecycledInlineLayout.Layout.merge)

local function sizeOf(p1, p2, p3)
	local Definition = p1.definition
	
	if Definition.split == nil and p3.reportedSize ~= nil then
		local ReportedSizeResult = p3.reportedSize(p1.key, p2)
		
		if ReportedSizeResult ~= nil then
			return ReportedSizeResult
		end
	end
	return Definition.measure(p2, p3)
end

local function closeRow(p1, p2)
	local NewX = 0
	
	for _, Value in p1.pending do
		NewX += Value.size.X
	end
	p1.rawWidth = NewX
	local PendingEntry = p1.pending[#p1.pending]
	
	if PendingEntry ~= nil and PendingEntry.leaf.definition.trimEnd ~= nil then
		local TrimEndResult = PendingEntry.leaf.definition.trimEnd(PendingEntry.props)
		
		if TrimEndResult ~= PendingEntry.props then
			PendingEntry.props = TrimEndResult
			local Leaf = PendingEntry.leaf
			local Definition = Leaf.definition
			local Flag = false
			local MeasureResult = nil
			
			if Definition.split == nil and p2.reportedSize ~= nil then
				local ReportedSizeResult = p2.reportedSize(Leaf.key, TrimEndResult)
				
				if ReportedSizeResult == nil then
					Flag = true
				else
					MeasureResult = ReportedSizeResult
				end
			else
				Flag = true
			end
			if Flag then
				MeasureResult = Definition.measure(TrimEndResult, p2)
			end
			PendingEntry.size = MeasureResult
		end
	end
	local NewX1 = 0
	local Largest = 0
	
	for _, Value1 in p1.pending do
		NewX1 += Value1.size.X
		Largest = math.max(Largest, Value1.size.Y)
	end
	p1.width = NewX1
	p1.height = Largest
end

local function alignOffset(HorizontalAlignment, A, Width) --[[ Line: 74 | Recovered 1 call inlined by the compiler ]]
	return if HorizontalAlignment == Enum.HorizontalAlignment.Center then (A - Width) / 2 elseif HorizontalAlignment == Enum.HorizontalAlignment.Right then A - Width else 0
end

local function breakIntoRows(Leafs, p3, p4)
	-- upvalues: closeRow (copy)
	local List = {}
	local Config = { width = 0, height = 0, rawWidth = 0, pending = {} }
	local Wrapped = false
	local v1 = p3
	local v2 = false
	local Count = 0
	local A = #Leafs * 16 + 1000
	
	local function flushRow(Enabled)
		-- upvalues: closeRow (upval), Config (ref), p4 (copy), List (copy), v1 (ref), p3 (copy), v2 (ref), Wrapped (ref)
		closeRow(Config, p4)
		table.insert(List, Config)
		Config = { width = 0, height = 0, rawWidth = 0, pending = {} }
		v1 = p3
		v2 = Enabled
		Wrapped = Wrapped or Enabled
	end
	
	local function push(Leaf, Props, Size, Index)
		-- upvalues: Config (ref), v1 (ref)
		table.insert(Config.pending, { leaf = Leaf, props = Props, size = Size, index = Index })
		v1 -= Size.X
	end
	local Index = nil
	local MeasureResult = nil
	local Props1 = nil
	
	for _, Leaf in Leafs do
		if Leaf.type == "HardBreak" then
			flushRow(false)
		else
			local Definition = Leaf.definition
			local Props = Leaf.props
			Index = 0
			while Props ~= nil and Count < A do
				Count += 1
				
				if #Config.pending == 0 and v2 and Definition.trimStart ~= nil then
					Props = Definition.trimStart(Props)
					
					if Props == nil then break end
				end
				Props1 = Props
				local Definition1 = Leaf.definition
				local Flag = false
				
				if Definition1.split == nil and p4.reportedSize ~= nil then
					local ReportedSizeResult = p4.reportedSize(Leaf.key, Props1)
					
					if ReportedSizeResult == nil then
						Flag = true
					else
						MeasureResult = ReportedSizeResult
					end
				else
					Flag = true
				end
				if Flag then
					MeasureResult = Definition1.measure(Props1, p4)
				end
				if MeasureResult.X <= v1 then
					table.insert(Config.pending, {
						leaf = Leaf,
						props = Props1,
						size = MeasureResult,
						index = Index + 1
					})
					v1 -= MeasureResult.X
					break
				end
				if Definition.split ~= nil then
					local SplitResult, SplitResult2 = Definition.split(Props1, v1, false, p4)
					local MeasureResult1 = Definition.measure(SplitResult, p4)
					
					if SplitResult2 ~= nil and MeasureResult1.X <= v1 then
						Index += 1
						table.insert(Config.pending, {
							leaf = Leaf,
							props = SplitResult,
							size = MeasureResult1,
							index = Index
						})
						v1 -= MeasureResult1.X
						Props = SplitResult2
						flushRow(true)
						continue
					end
				end
				if #Config.pending == 0 then
					local Props2 = Props1
					local v3 = nil
					
					if Definition.split ~= nil and Definition.canForceSplit then
						Props2, v41 = Definition.split(Props1, v1, true, p4)
					end
					Index += 1
					local Definition2 = Leaf.definition
					local Flag1 = false
					local MeasureResult2 = nil
					
					if Definition2.split == nil and p4.reportedSize ~= nil then
						local ReportedSizeResult = p4.reportedSize(Leaf.key, Props2)
						
						if ReportedSizeResult == nil then
							Flag1 = true
						else
							MeasureResult2 = ReportedSizeResult
						end
					else
						Flag1 = true
					end
					if Flag1 then
						MeasureResult2 = Definition2.measure(Props2, p4)
					end
					table.insert(Config.pending, {
						leaf = Leaf,
						props = Props2,
						size = MeasureResult2,
						index = Index
					})
					v1 -= MeasureResult2.X
					Props = v3
				end
				flushRow(true)
			end
		end
	end
	if #Config.pending > 0 then
		closeRow(Config, p4)
		table.insert(List, Config)
	end
	return { rows = List, wrapped = Wrapped }
end

return function(p5, p6: number, p7, p8)
	-- upvalues: breakIntoRows (copy), MergeModule (copy), alignOffset (copy)
	local HorizontalAlignment = p7.HorizontalAlignment or Enum.HorizontalAlignment.Left
	local VerticalPadding = p7.VerticalPadding or 0
	local BreakIntoRowsResult = if p6 > 0 then breakIntoRows(p5, p6, p8) else { wrapped = false, rows = {} }
	local Rows = BreakIntoRowsResult.rows
	
	if p7.mergeText then
		for _, Row in Rows do
			Row.pending = MergeModule(Row.pending, p8)
			local NewX = 0
			
			for _, Value in Row.pending do
				NewX += Value.size.X
			end
			Row.width = NewX
		end
	end
	local Largest = 0
	local Largest1 = 0
	
	for _, Row in Rows do
		Largest = math.max(Largest, Row.width)
		Largest1 = math.max(Largest1, Row.rawWidth)
	end
	local Largest2: number = if p7.fitContent then Largest else p6
	local Fragments = {}
	local T = {}
	local Keys = {}
	local Y = 0
	
	for i1, Row2 in Rows do
		if i1 > 1 then
			Y += VerticalPadding
		end
		local Width: number = Row2.width
		local AlignOffsetResult: number = alignOffset(HorizontalAlignment, Largest2, Width)
		local T1 = {}
		local List = {}
		
		for _, Value1 in Row2.pending do
			table.insert(Fragments, {
				key = `{Value1.leaf.key}#{Value1.index}`,
				leafKey = Value1.leaf.key,
				definition = Value1.leaf.definition,
				props = Value1.props,
				spans = Value1.leaf.spans,
				position = Vector2.new(AlignOffsetResult, Y + (Row2.height - Value1.size.Y) / 2),
				size = Value1.size
			})
			local Members = Value1.members or { Value1 }
			local XRatio = if Value1.members then Value1.size.X / math.max(Value1.membersWidth or 1, 1) else 1
			local MinX: number = AlignOffsetResult
			
			for _, Member in Members do
				local ScaledX = Member.size.X * XRatio
				
				for _, Span1 in Member.leaf.spans do
					if Span1.definition.decoration ~= nil then
						local Entry2 = T1[Span1.key]
						
						if Entry2 == nil then
							T1[Span1.key] = { minX = MinX, maxX = MinX + ScaledX }
							table.insert(List, Span1)
						else
							Entry2.maxX = MinX + ScaledX
						end
					end
				end
				MinX += ScaledX
			end
			AlignOffsetResult += Value1.size.X
		end
		for _, Span in List do
			local Entry = T1[Span.key]
			local Entry1 = T[Span.key]
			
			if Entry1 == nil then
				Entry1 = { span = Span, rows = {} }
				T[Span.key] = Entry1
				table.insert(Keys, Span.key)
			end
			table.insert(Entry1.rows, {
				position = Vector2.new(Entry.minX, Y),
				size = Vector2.new(Entry.maxX - Entry.minX, Row2.height)
			})
		end
		Y += Row2.height
	end
	local Decorations = {}
	
	for _, Key in Keys do
		local Entry = T[Key]
		local Decoration = Entry.span.definition.decoration
		local Smallest = math.huge
		local Smallest1 = math.huge
		local Largest3 = -math.huge
		local Largest4 = -math.huge
		
		for _, Row3 in Entry.rows do
			Smallest = math.min(Smallest, Row3.position.X)
			Smallest1 = math.min(Smallest1, Row3.position.Y)
			Largest3 = math.max(Largest3, Row3.position.X + Row3.size.X)
			Largest4 = math.max(Largest4, Row3.position.Y + Row3.size.Y)
		end
		local _Vector2 = Vector2.new(Smallest, Smallest1)
		local Buffer = table.create(#Entry.rows)
		
		for i, Row1 in Entry.rows do
			Buffer[i] = { position = Row1.position - _Vector2, size = Row1.size }
		end
		table.insert(Decorations, {
			key = Key,
			span = Entry.span,
			definition = Decoration,
			position = _Vector2,
			size = Vector2.new(Largest3 - Smallest, Largest4 - Smallest1),
			rows = Buffer
		})
	end
	return {
		fragments = Fragments,
		decorations = Decorations,
		height = Y,
		contentWidth = Largest,
		wrapped = BreakIntoRowsResult.wrapped,
		naturalWidth = Largest1
	}
end