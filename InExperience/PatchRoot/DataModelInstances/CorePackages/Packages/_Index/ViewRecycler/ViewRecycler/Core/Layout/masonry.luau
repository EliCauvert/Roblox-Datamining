-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Layout.LayoutRuntime)
local TypesModule = require(ViewRecycler.Core.Types)
local StaticPartsModule = require(ViewRecycler.Core.Layout.staticParts)

local function validateNonNegative(p1, p2: number)
	if p2 < 0 or p2 >= math.huge then
		assert(false, `Layout.masonry: {p1} must be finite and non-negative`)
	end
end

return function(p1)
	-- upvalues: TypesModule (copy), DataSourceChangeTypeModule (copy), StaticPartsModule (copy)
	assert(type(p1.getItemLength) == "function", "Layout.masonry: getItemLength must be a function")
	assert((p1.crossAxisCount ~= nil) ~= (p1.crossAxisItemLength ~= nil), "Layout.masonry: provide exactly one of crossAxisCount or crossAxisItemLength")
	
	if p1.crossAxisCount ~= nil then
		assert(p1.crossAxisCount > 0 and p1.crossAxisCount % 1 == 0, "Layout.masonry: crossAxisCount must be a positive integer")
	end
	if p1.crossAxisItemLength ~= nil then
		assert(p1.crossAxisItemLength > 0 and p1.crossAxisItemLength < math.huge, "Layout.masonry: crossAxisItemLength must be finite and positive")
	end
	local GetItemLengthFunction = p1.getItemLength
	local Spacing = p1.spacing or 0
	local CrossAxisSpacing = p1.crossAxisSpacing or 0
	local PaddingBefore = p1.paddingBefore or 0
	local PaddingAfter = p1.paddingAfter or 0
	
	if Spacing < 0 or Spacing >= math.huge then
		assert(false, "Layout.masonry: spacing must be finite and non-negative")
	end
	if CrossAxisSpacing < 0 or CrossAxisSpacing >= math.huge then
		assert(false, "Layout.masonry: crossAxisSpacing must be finite and non-negative")
	end
	if PaddingBefore < 0 or PaddingBefore >= math.huge then
		assert(false, "Layout.masonry: paddingBefore must be finite and non-negative")
	end
	if PaddingAfter < 0 or PaddingAfter >= math.huge then
		assert(false, "Layout.masonry: paddingAfter must be finite and non-negative")
	end
	local CrossAxisCount = p1.crossAxisCount or 1
	local List = {}
	local CrossAxisInfos = {}
	local Tbl = {}
	local A = 0
	local Flag = true
	
	local function markGeometryDirty()
		-- upvalues: Flag (ref)
		Flag = true
	end
	
	local function rebuildGeometry()
		-- upvalues: Flag (ref), CrossAxisInfos (copy), Tbl (copy), CrossAxisCount (ref), PaddingBefore (copy), List (ref), GetItemLengthFunction (copy), CrossAxisSpacing (copy), Spacing (copy), A (ref), PaddingAfter (copy)
		if not Flag then return end
		table.clear(CrossAxisInfos)
		table.clear(Tbl)
		local Buffer = table.create(CrossAxisCount, PaddingBefore)
		
		for i = 1, CrossAxisCount do
			Buffer[i] = PaddingBefore
			Tbl[i] = {}
		end
		for i = 1, #List do
			local ItemLength: number = GetItemLengthFunction(i)
			
			if type(ItemLength) ~= "number" or ItemLength <= 0 or ItemLength >= math.huge then
				assert(false, `Layout.masonry: getItemLength({i}) must return a finite positive number`)
			end
			local CrossAxisIndex = 1
			local BufferEntry = Buffer[1]
			
			for i1 = 2, CrossAxisCount do
				local BufferEntry1 = Buffer[i1]
				
				if BufferEntry1 < BufferEntry then
					CrossAxisIndex = i1
					BufferEntry = BufferEntry1
				end
			end
			CrossAxisInfos[i] = {
				startOffset = BufferEntry,
				length = ItemLength,
				crossAxisIndex = CrossAxisIndex,
				crossAxisCount = CrossAxisCount,
				crossAxisSpacing = CrossAxisSpacing
			}
			table.insert(Tbl[CrossAxisIndex], i)
			Buffer[CrossAxisIndex] = BufferEntry + ItemLength + Spacing
		end
		if #List == 0 then
			A = 0
			Flag = false
			
			return
		end
		local Largest: number = PaddingBefore
		
		for i = 1, CrossAxisCount do
			Largest = math.max(Largest, Buffer[i])
		end
		A = Largest - Spacing + PaddingAfter
		Flag = false
	end
	
	local function firstIntersectingInColumn(p2, p3, p4)
		-- upvalues: CrossAxisInfos (copy)
		if #p2 == 0 then
			return nil, nil
		end
		local A = 1
		local CountP4 = #p2
		while A < CountP4 do
			local CountPRatio = (A + CountP4) // 2
			local CrossAxisInfo = CrossAxisInfos[p2[CountPRatio]]
			
			if p3 < CrossAxisInfo.startOffset + CrossAxisInfo.length then
				CountP4 = CountPRatio
			else
				A = CountPRatio + 1
			end
		end
		local B: number = A
		local CrossAxisInfo = CrossAxisInfos[p2[B]]
		
		if CrossAxisInfo.startOffset + CrossAxisInfo.length <= p3 or p4 <= CrossAxisInfo.startOffset then
			return nil, nil
		end
		local C: number = B
		local CountP41 = #p2
		while C < CountP41 do
			local CountPRatio = (C + CountP41 + 1) // 2
			
			if CrossAxisInfos[p2[CountPRatio]].startOffset < p4 then
				C = CountPRatio
			else
				CountP41 = CountPRatio - 1
			end
		end
		return p2[B], p2[C]
	end
	
	return {
		getItemCount = function(): number
			-- upvalues: List (ref)
			return #List
		end,
		getContentLength = function()
			-- upvalues: rebuildGeometry (copy), A (ref)
			rebuildGeometry()
			
			return A
		end,
		getIntersectingIndexRange = function(p5, p6)
			-- upvalues: rebuildGeometry (copy), List (ref), TypesModule (upval), CrossAxisCount (ref), firstIntersectingInColumn (copy), Tbl (copy)
			rebuildGeometry()
			
			if #List == 0 or p6 <= p5 then
				return TypesModule.EMPTY_INDEX_RANGE
			end
			local Smallest: number? = nil
			local Largest: number? = nil
			
			for i = 1, CrossAxisCount do
				local FirstIntersectingInColumnResult, FirstIntersectingInColumnResult2 = firstIntersectingInColumn(Tbl[i], p5, p6)
				
				if FirstIntersectingInColumnResult ~= nil then
					if Smallest == nil then
						Smallest = FirstIntersectingInColumnResult
					else
						Smallest = math.min(Smallest, FirstIntersectingInColumnResult)
					end
					if Largest == nil then
						Largest = FirstIntersectingInColumnResult2
					else
						Largest = math.max(Largest, FirstIntersectingInColumnResult2)
					end
				end
			end
			return if Smallest == nil then TypesModule.EMPTY_INDEX_RANGE else { firstIndex = Smallest, lastIndex = Largest }
		end,
		expandIndexRange = function(p7, p8, p9)
			-- upvalues: StaticPartsModule (upval), List (ref)
			return StaticPartsModule.expandItemRange(p7, p8, p9 or p8, #List)
		end,
		getItemLayout = function(p7)
			-- upvalues: rebuildGeometry (copy), CrossAxisInfos (copy)
			rebuildGeometry()
			local CrossAxisInfo = CrossAxisInfos[p7]
			
			if CrossAxisInfo == nil then
				assert(false, `Layout.masonry: item index {p7} is out of bounds`)
			end
			return CrossAxisInfo
		end,
		updateItemMeasurement = StaticPartsModule.updateItemMeasurementNoop,
		requiresItemMeasurement = StaticPartsModule.requiresItemMeasurementFalse,
		applyDataSourceChange = function(p7): boolean
			-- upvalues: DataSourceChangeTypeModule (upval), List (ref), Flag (ref)
			if p7.type == DataSourceChangeTypeModule.Reset then
				List = table.clone(p7.keys)
			elseif p7.type == DataSourceChangeTypeModule.Insert then
				for i, Key in p7.keys do
					table.insert(List, p7.index + i - 1, Key)
				end
			elseif p7.type == DataSourceChangeTypeModule.Remove then
				for _, Key1 in p7.keys do
					assert(List[p7.index] == Key1, "Layout.masonry: remove keys do not match current order")
					table.remove(List, p7.index)
				end
			elseif p7.type == DataSourceChangeTypeModule.Move then
				assert(List[p7.fromIndex] == p7.key, "Layout.masonry: move key does not match current order")
				table.remove(List, p7.fromIndex)
				table.insert(List, p7.toIndex, p7.key)
			elseif p7.type == DataSourceChangeTypeModule.Reorder then
				List = table.clone(p7.keys)
			end
			Flag = true
			
			return true
		end,
		setViewportCrossAxisLength = function(p8): boolean
			-- upvalues: p1 (copy), CrossAxisSpacing (copy), CrossAxisCount (ref), Flag (ref)
			if p1.crossAxisItemLength == nil then
				return false
			end
			local Largest = math.max(1, (p8 + CrossAxisSpacing) // (p1.crossAxisItemLength + CrossAxisSpacing))
			
			if Largest == CrossAxisCount then
				return false
			else
				CrossAxisCount = Largest
				Flag = true
				
				return true
			end
		end,
		destroy = StaticPartsModule.noop
	}
end