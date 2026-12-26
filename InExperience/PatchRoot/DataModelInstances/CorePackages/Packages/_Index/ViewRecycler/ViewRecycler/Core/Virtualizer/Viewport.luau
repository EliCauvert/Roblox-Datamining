-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.4ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local _ = require(ViewRecycler.Core.Layout)
local ReachedThresholdModule = require(ViewRecycler.Core.ViewportBehavior.ReachedThreshold)
local ScrollAlignmentModule = require(ViewRecycler.Core.Enums.ScrollAlignment)
local TypesModule = require(ViewRecycler.Core.Types)
local Frozen = table.freeze({ firstIndex = 1, lastIndex = 0 })

local function resolveOverscan(p1) --[[ Line: 51 | Recovered 1 call inlined by the compiler ]]
	local p2 = p1 or 1
	assert(p2 >= 0 and p2 % 1 == 0, "Virtualizer: overscan must be a non-negative integer")
	
	return p2
end

local function validateAlignment(ContentAlignment) --[[ Line: 57 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ScrollAlignmentModule (copy)
	assert(ContentAlignment == ScrollAlignmentModule.Start or (ContentAlignment == ScrollAlignmentModule.Center or ContentAlignment == ScrollAlignmentModule.End), "Virtualizer: invalid content alignment")
end

local function validateInset(A: number) --[[ Line: 64 | Recovered 2 calls inlined by the compiler ]]
	assert(A >= 0 and A < math.huge, "Virtualizer: content insets must be finite non-negative numbers")
end

local function sameRange(Frozen, ExpandIndexRangeResult): boolean --[[ Line: 68 | Recovered 2 calls inlined by the compiler ]]
	return Frozen.firstIndex == ExpandIndexRangeResult.firstIndex and Frozen.lastIndex == ExpandIndexRangeResult.lastIndex
end

return function(p1)
	-- upvalues: ScrollAlignmentModule (copy), ReachedThresholdModule (copy), Frozen (copy), TypesModule (copy), FFlagViewRecyclerReact084 (copy), FFlagViewRecyclerReact08 (copy), resolveOverscan (copy), validateAlignment (copy), validateInset (copy), sameRange (copy)
	local Layout = p1.layout
	local Overscan = p1.overscan or 1
	local Insets: boolean = Overscan >= 0 and Overscan % 1 == 0
	assert(Insets, "Virtualizer: overscan must be a non-negative integer")
	local ContentAlignment = p1.contentAlignment or ScrollAlignmentModule.Start
	local EndThreshold = p1.endThreshold
	local Center = ContentAlignment
	local ClampedValue: boolean = Center == ScrollAlignmentModule.Start or (Center == ScrollAlignmentModule.Center or Center == ScrollAlignmentModule.End)
	assert(ClampedValue, "Virtualizer: invalid content alignment")
	
	if EndThreshold ~= nil then
		ReachedThresholdModule.validate(EndThreshold, "Virtualizer: end threshold")
	end
	Insets = 0
	local Insets1 = 0
	ClampedValue = 0
	local Size = 0
	local Size1 = 0
	local ContentLength = 0
	local A = 0
	local Frozen1 = Frozen
	local Frozen2 = Frozen
	
	local function metrics()
		-- upvalues: Layout (ref), Size (ref), Insets (ref), Insets1 (ref), ContentAlignment (ref), ScrollAlignmentModule (upval)
		local ContentLength = Layout.getContentLength()
		local Largest = math.max(0, Size - Insets - Insets1 - ContentLength)
		
		return Insets + ContentLength + Insets1, Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
	end
	
	local function refresh()
		-- upvalues: ContentLength (ref), A (ref), Layout (ref), Size (ref), Insets (ref), Insets1 (ref), ContentAlignment (ref), ScrollAlignmentModule (upval)
		local ContentLength1 = Layout.getContentLength()
		local Largest = math.max(0, Size - Insets - Insets1 - ContentLength1)
		ContentLength = Insets + ContentLength1 + Insets1
		A = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
	end
	
	local function visibleRangeAt(p2, p3)
		-- upvalues: Insets (ref), A (ref), Insets1 (ref), Layout (ref)
		local InsetsDelta = p2 + Insets - A
		
		return Layout.getIntersectingIndexRange(InsetsDelta, (math.max(InsetsDelta, p3 - Insets1 - A)))
	end
	
	local ContentLength1: number = Layout.getContentLength()
	local Largest = math.max(0, Size - Insets - Insets1 - ContentLength1)
	ContentLength = Insets + ContentLength1 + Insets1
	A = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
	
	return {
		setLayout = function(Value)
			-- upvalues: Layout (ref), ContentLength (ref), A (ref), Size (ref), Insets (ref), Insets1 (ref), ContentAlignment (ref), ScrollAlignmentModule (upval)
			Layout = Value
			local ContentLength1 = Layout.getContentLength()
			local Largest = math.max(0, Size - Insets - Insets1 - ContentLength1)
			ContentLength = Insets + ContentLength1 + Insets1
			A = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
		end,
		getLayout = function()
			-- upvalues: Layout (ref)
			return Layout
		end,
		setScrollOffset = function(Value): boolean
			-- upvalues: ClampedValue (ref)
			if ClampedValue == Value then
				return false
			else
				ClampedValue = Value
				
				return true
			end
		end,
		scrollTo = function(Value: number): number
			-- upvalues: ClampedValue (ref), Layout (ref), Size (ref), Insets (ref), Insets1 (ref), ContentAlignment (ref), ScrollAlignmentModule (upval)
			assert(math.abs(Value) < math.huge, "Virtualizer: scroll offset must be finite")
			local ContentLength = Layout.getContentLength()
			local Largest = math.max(0, Size - Insets - Insets1 - ContentLength)
			local _ = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
			ClampedValue = math.clamp(Value, 0, (math.max(0, Insets + ContentLength + Insets1 - Size)))
			
			return ClampedValue
		end,
		clamp = function(Value: number): number
			-- upvalues: Layout (ref), Size (ref), Insets (ref), Insets1 (ref), ContentAlignment (ref), ScrollAlignmentModule (upval)
			local ContentLength = Layout.getContentLength()
			local Largest = math.max(0, Size - Insets - Insets1 - ContentLength)
			local _ = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
			
			return (math.clamp(Value, 0, (math.max(0, Insets + ContentLength + Insets1 - Size))))
		end,
		setSize = function(Value, Value1): boolean
			-- upvalues: Size (ref), Size1 (ref), ContentLength (ref), A (ref), Layout (ref), Insets (ref), Insets1 (ref), ContentAlignment (ref), ScrollAlignmentModule (upval)
			if Size == Value and Size1 == Value1 then
				return false
			else
				Size = Value
				Size1 = Value1
				local ContentLength1 = Layout.getContentLength()
				local Largest = math.max(0, Size - Insets - Insets1 - ContentLength1)
				ContentLength = Insets + ContentLength1 + Insets1
				A = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
				
				return true
			end
		end,
		setOverscan = function(p2)
			-- upvalues: Overscan (ref), resolveOverscan (upval)
			Overscan = resolveOverscan(p2)
		end,
		setContentAlignment = function(p2): boolean
			-- upvalues: ScrollAlignmentModule (upval), ContentAlignment (ref), ContentLength (ref), A (ref), Layout (ref), Size (ref), Insets (ref), Insets1 (ref), validateAlignment (upval)
			local p3 = p2 or ScrollAlignmentModule.Start
			validateAlignment(p3)
			
			if ContentAlignment == p3 then
				return false
			else
				ContentAlignment = p3
				local ContentLength1 = Layout.getContentLength()
				local Largest = math.max(0, Size - Insets - Insets1 - ContentLength1)
				ContentLength = Insets + ContentLength1 + Insets1
				A = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
				
				return true
			end
		end,
		getContentAlignment = function()
			-- upvalues: ContentAlignment (ref)
			return ContentAlignment
		end,
		setInsets = function(Value: number, Value1: number): boolean
			-- upvalues: Insets (ref), Insets1 (ref), ContentLength (ref), A (ref), Layout (ref), Size (ref), ContentAlignment (ref), ScrollAlignmentModule (upval), validateInset (upval)
			validateInset(Value)
			validateInset(Value1)
			
			if Insets == Value and Insets1 == Value1 then
				return false
			else
				Insets = Value
				Insets1 = Value1
				local ContentLength1: number = Layout.getContentLength()
				local Largest = math.max(0, Size - Insets - Insets1 - ContentLength1)
				ContentLength = Insets + ContentLength1 + Insets1
				A = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
				
				return true
			end
		end,
		setEndThreshold = function(Value)
			-- upvalues: ReachedThresholdModule (upval), EndThreshold (ref)
			if Value ~= nil then
				ReachedThresholdModule.validate(Value, "Virtualizer: end threshold")
			end
			EndThreshold = Value
		end,
		refresh = refresh,
		updateRanges = function()
			-- upvalues: ClampedValue (ref), Size (ref), Insets (ref), A (ref), Insets1 (ref), Layout (ref), TypesModule (upval), Frozen (upval), Overscan (ref), Frozen1 (ref), Frozen2 (ref), sameRange (upval)
			local ClampedValueDelta = ClampedValue + Insets - A
			local IntersectingIndexRange = Layout.getIntersectingIndexRange(ClampedValueDelta, (math.max(ClampedValueDelta, ClampedValue + Size - Insets1 - A)))
			local Frozen3 = if TypesModule.isIndexRangeEmpty(IntersectingIndexRange) then Frozen else Layout.expandIndexRange(IntersectingIndexRange, Overscan, Overscan)
			local Frozen4 = Frozen1
			local Inverted = not sameRange(Frozen4, IntersectingIndexRange)
			local Frozen5 = Frozen2
			local Inverted1 = not sameRange(Frozen5, Frozen3)
			
			if Inverted then
				Frozen1 = table.freeze({
					firstIndex = IntersectingIndexRange.firstIndex,
					lastIndex = IntersectingIndexRange.lastIndex
				})
			end
			if Inverted1 then
				Frozen2 = table.freeze({
					firstIndex = Frozen3.firstIndex,
					lastIndex = Frozen3.lastIndex
				})
			end
			return Inverted, Inverted1
		end,
		getScrollOffset = function()
			-- upvalues: ClampedValue (ref)
			return ClampedValue
		end,
		getLength = function()
			-- upvalues: Size (ref)
			return Size
		end,
		getCrossAxisLength = function()
			-- upvalues: Size1 (ref)
			return Size1
		end,
		getContentLength = function()
			-- upvalues: ContentLength (ref)
			return ContentLength
		end,
		getContentStartOffset = function()
			-- upvalues: A (ref)
			return A
		end,
		getVisibleRange = function()
			-- upvalues: Frozen1 (ref)
			return Frozen1
		end,
		getMountedRange = function()
			-- upvalues: Frozen2 (ref)
			return Frozen2
		end,
		visibleRangeAt = visibleRangeAt,
		placedItemLayout = function(p2)
			-- upvalues: Layout (ref), A (ref)
			local ItemLayout = Layout.getItemLayout(p2)
			
			return {
				startOffset = ItemLayout.startOffset + A,
				length = ItemLayout.length,
				crossAxisIndex = ItemLayout.crossAxisIndex,
				crossAxisCount = ItemLayout.crossAxisCount
			}
		end,
		offsetForItem = function(Value: number, Center): number
			-- upvalues: Layout (ref), Size (ref), Insets (ref), Insets1 (ref), ContentAlignment (ref), ScrollAlignmentModule (upval)
			local ItemCount: number = Layout.getItemCount()
			
			if ItemCount == 0 then
				return 0
			else
				local ItemLayout = Layout.getItemLayout((math.clamp(Value, 1, ItemCount)))
				local ContentLength = Layout.getContentLength()
				local Largest = math.max(0, Size - Insets - Insets1 - ContentLength)
				local NewInsets = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
				local Largest1 = math.max(0, Size - Insets - Insets1)
				
				return (math.clamp(if Center == ScrollAlignmentModule.Center then NewInsets + ItemLayout.startOffset + ItemLayout.length / 2 - Insets - Largest1 / 2 elseif Center == ScrollAlignmentModule.End then NewInsets + ItemLayout.startOffset + ItemLayout.length - Size + Insets1 else NewInsets + ItemLayout.startOffset - Insets, 0, (math.max(0, Insets + ContentLength + Insets1 - Size))))
			end
		end,
		scrollState = function(p2)
			-- upvalues: ContentLength (ref), Size (ref), ClampedValue (ref), ReachedThresholdModule (upval), EndThreshold (ref)
			local Largest = math.max(0, ContentLength - Size - ClampedValue)
			local IsClampedValueBelow = ClampedValue <= 0
			local IsLargestBelow = Largest <= ReachedThresholdModule.resolve(EndThreshold, Size, 1)
			
			if p2 == nil or p2.scrollOffset ~= ClampedValue or p2.viewportLength ~= Size or p2.contentLength ~= ContentLength or p2.distanceFromEnd ~= Largest or p2.atStart ~= IsClampedValueBelow or p2.atEnd ~= IsLargestBelow then
				return table.freeze({
					scrollOffset = ClampedValue,
					viewportLength = Size,
					contentLength = ContentLength,
					distanceFromEnd = Largest,
					atStart = IsClampedValueBelow,
					atEnd = IsLargestBelow
				})
			else
				return p2
			end
		end,
		scrollBy = if FFlagViewRecyclerReact084 then nil elseif FFlagViewRecyclerReact08 then nil else function(Value: number): number
			-- upvalues: ClampedValue (ref), Layout (ref), Size (ref), Insets (ref), Insets1 (ref), ContentAlignment (ref), ScrollAlignmentModule (upval)
			assert(math.abs(Value) < math.huge, "Virtualizer: scroll delta must be finite")
			local NewClampedValue = ClampedValue + Value
			assert(math.abs(NewClampedValue) < math.huge, "Virtualizer: scroll offset must be finite")
			local ContentLength = Layout.getContentLength()
			local Largest = math.max(0, Size - Insets - Insets1 - ContentLength)
			local _ = Insets + (if ContentAlignment == ScrollAlignmentModule.End then Largest elseif ContentAlignment == ScrollAlignmentModule.Center then Largest / 2 else 0)
			ClampedValue = math.clamp(NewClampedValue, 0, (math.max(0, Insets + ContentLength + Insets1 - Size)))
			
			return ClampedValue
		end
	}
end