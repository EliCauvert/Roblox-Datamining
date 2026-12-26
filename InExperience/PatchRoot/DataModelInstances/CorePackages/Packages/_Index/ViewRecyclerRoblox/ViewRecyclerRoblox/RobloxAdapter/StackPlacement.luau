-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.3ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact085 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact085
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ViewRecyclerModule = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local CanvasItemPlacerModule = require(ViewRecyclerRoblox.RobloxAdapter.CanvasItemPlacer)
local HostPresentationPhaseModule = require(ViewRecyclerRoblox.RobloxAdapter.HostPresentationPhase)
local TransparentFrameModule = require(ViewRecyclerRoblox.RobloxAdapter.transparentFrame)
local Axis = ViewRecyclerModule.Axis
local Module = {
	isPlacedFromLayoutOffsets = function(State): boolean
		return State.index ~= nil and State.canvasPlacement.mainAxisOffset == nil
	end
}
local _UDim2 = UDim2.new()

local function createStackFrame(Str, IsYMatch, Offset, ViewRecyclerStack)
	-- upvalues: TransparentFrameModule (copy)
	local TransparentFrameModuleResult = TransparentFrameModule(Str)
	TransparentFrameModuleResult.Size = if IsYMatch then UDim2.fromScale(1, 0) else UDim2.fromScale(0, 1)
	TransparentFrameModuleResult.AutomaticSize = if IsYMatch then Enum.AutomaticSize.Y else Enum.AutomaticSize.X
	local ListLayout = Instance.new("UIListLayout")
	ListLayout.FillDirection = if IsYMatch then Enum.FillDirection.Vertical else Enum.FillDirection.Horizontal
	ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	ListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	ListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	ListLayout.Padding = UDim.new(0, Offset)
	ListLayout.Parent = TransparentFrameModuleResult
	TransparentFrameModuleResult.Parent = ViewRecyclerStack
	
	return TransparentFrameModuleResult
end

function Module.new(Parent, Y, p1, p2)
	-- upvalues: Axis (copy), TransparentFrameModule (copy), createStackFrame (copy), FFlagViewRecyclerReact084 (copy), Module (copy), FFlagViewRecyclerReact085 (copy), ViewRecyclerModule (copy), HostPresentationPhaseModule (copy), CanvasItemPlacerModule (copy), _UDim2 (copy)
	local IsYMatch = Y == Axis.Y
	local ViewRecyclerStack = TransparentFrameModule("ViewRecyclerStack")
	ViewRecyclerStack.Size = UDim2.fromScale(1, 1)
	local Leading = createStackFrame("Leading", IsYMatch, p1, ViewRecyclerStack)
	Leading.AnchorPoint = if IsYMatch then Vector2.yAxis else Vector2.xAxis
	local Trailing = createStackFrame("Trailing", IsYMatch, p1, ViewRecyclerStack)
	ViewRecyclerStack.Parent = Parent
	local UIListLayout = Leading:FindFirstChildOfClass("UIListLayout")
	local UIListLayout1 = Trailing:FindFirstChildOfClass("UIListLayout")
	local A = 1
	local B = 0
	local ClampedValue = 1
	local T = {}
	local Tbl = {}
	local NewStartOffsets = {}
	local OriginOffset = 0
	local Tbl1 = {}
	local Meta = if FFlagViewRecyclerReact084 then setmetatable({}, { __mode = "k" }) else nil
	local Tbl2 = {}
	local Placeholders = {}
	local List = {}
	local Tbl3 = {}
	local Flag = false
	local Flag1 = true
	local NewAbsoluteContentSize = nil
	
	local function frameFor(Index) --[[ Line: 128 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: ClampedValue (ref), Leading (copy), Trailing (copy)
		return if Index < ClampedValue then Leading else Trailing
	end
	
	local function contains(Index): boolean --[[ Line: 132 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: A (ref), B (ref)
		return A <= Index and Index <= B
	end
	
	local function releasePlaceholder(LayoutOrder) --[[ Line: 136 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Placeholders (copy), List (copy)
		local Placeholder = Placeholders[LayoutOrder]
		
		if Placeholder ~= nil then
			Placeholders[LayoutOrder] = nil
			Placeholder.Parent = nil
			table.insert(List, Placeholder)
		end
	end
	
	local function refresh(LayoutOrder)
		-- upvalues: A (ref), B (ref), Tbl2 (copy), Placeholders (copy), List (copy), TransparentFrameModule (upval), NewStartOffsets (copy), Tbl (copy), T (ref), IsYMatch (copy), ClampedValue (ref), Leading (copy), Trailing (copy), releasePlaceholder (copy), contains (copy), frameFor (copy)
		if not contains(LayoutOrder) or (Tbl2[LayoutOrder] or 0) > 0 then
			releasePlaceholder(LayoutOrder)
		else
			local Placeholder = Placeholders[LayoutOrder]
			
			if Placeholder == nil then
				Placeholder = table.remove(List)
				
				if Placeholder == nil then
					Placeholder = TransparentFrameModule("Placeholder")
				end
				Placeholders[LayoutOrder] = Placeholder
			end
			local NewStartOffset = NewStartOffsets[LayoutOrder] or 0
			local RoundedNewStartOffsetDelta: number = if Tbl[LayoutOrder] then 0 else math.round(NewStartOffset + (T[LayoutOrder] or 0)) - math.round(NewStartOffset)
			local _UDim2: UDim2 = if IsYMatch then UDim2.new(1, 0, 0, RoundedNewStartOffsetDelta) else UDim2.new(0, RoundedNewStartOffsetDelta, 1, 0)
			
			if Placeholder.Size ~= _UDim2 then
				Placeholder.Size = _UDim2
			end
			if Placeholder.LayoutOrder ~= LayoutOrder then
				Placeholder.LayoutOrder = LayoutOrder
			end
			local FrameForResult = frameFor(LayoutOrder)
			
			if Placeholder.Parent ~= FrameForResult then
				Placeholder.Parent = FrameForResult
			end
		end
	end
	
	local function setOffset(Leading, p3) --[[ Line: 175 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: OriginOffset (ref), IsYMatch (copy)
		local RoundedOriginOffset = math.round(p3 + OriginOffset)
		local _UDim2: UDim2 = if IsYMatch then UDim2.fromOffset(0, RoundedOriginOffset) else UDim2.fromOffset(RoundedOriginOffset, 0)
		
		if Leading.Position ~= _UDim2 then
			Leading.Position = _UDim2
		end
	end
	
	local function positionFrames() --[[ Line: 183 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: NewStartOffsets (copy), ClampedValue (ref), Leading (copy), p1 (copy), OriginOffset (ref), IsYMatch (copy), Trailing (copy), setOffset (copy)
		local NewStartOffset = NewStartOffsets[ClampedValue] or 0
		setOffset(Leading, NewStartOffset - p1)
		setOffset(Trailing, NewStartOffset)
	end
	
	local function setOccupying(Key, Key1) --[[ Line: 189 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl2 (copy), Tbl3 (copy)
		if Key1 == Key then return end
		if Key1 ~= nil then
			Tbl2[Key1] -= 1
			
			if Tbl2[Key1] == 0 then
				Tbl2[Key1] = nil
			end
			Tbl3[Key1] = true
		end
		if Key ~= nil then
			Tbl2[Key] = (Tbl2[Key] or 0) + 1
			Tbl3[Key] = true
		end
	end
	
	return {
		matches = function(Parent, Y1, p3, p4): boolean
			-- upvalues: ViewRecyclerStack (copy), Y (copy), p1 (copy), p2 (copy)
			return ViewRecyclerStack.Parent == Parent and (Y1 == Y and p3 == p1) and p4 == p2
		end,
		setWindow = function(p3, Value)
			-- upvalues: Tbl (copy), Module (upval), FFlagViewRecyclerReact085 (upval), ViewRecyclerModule (upval), A (ref), B (ref), T (ref), ClampedValue (ref), NewStartOffsets (copy), p1 (copy), OriginOffset (ref), Flag (ref), Flag1 (ref), Leading (copy), IsYMatch (copy), Trailing (copy), setOffset (copy), positionFrames (copy)
			local MinValue = math.huge
			local BestMinValue = -math.huge
			local NewStartOffset = 0
			local Lengths = {}
			table.clear(Tbl)
			local MountedRange = p3.mountedRange
			
			for _, MountedView in p3.mountedViews do
				local State = MountedView.state
				local Index: number = State.index
				
				if Index ~= nil and (Module.isPlacedFromLayoutOffsets(State) or MountedRange.firstIndex <= Index and Index <= MountedRange.lastIndex) then
					Lengths[Index] = State.itemLayout.length
					
					if FFlagViewRecyclerReact085 and State.arriving then
						Tbl[Index] = true
					end
					if Index < MinValue then
						MinValue = Index
						NewStartOffset = State.itemLayout.startOffset + State.contentStartOffset
					end
					BestMinValue = math.max(BestMinValue, Index)
				end
			end
			if BestMinValue < MinValue then
				MinValue = 1
				BestMinValue = 0
				NewStartOffset = 0
			end
			local ScrollAnchor = p3.scrollAnchor
			A = MinValue
			B = BestMinValue
			T = Lengths
			ClampedValue = math.clamp(if ScrollAnchor == nil then MinValue elseif ScrollAnchor.alignment == ViewRecyclerModule.ScrollAlignment.End then ScrollAnchor.index + 1 else ScrollAnchor.index, MinValue, (math.max(MinValue, BestMinValue + 1)))
			table.clear(NewStartOffsets)
			local NewStartOffset1: number = NewStartOffset
			
			for i = MinValue, BestMinValue + 1 do
				NewStartOffsets[i] = NewStartOffset1
				NewStartOffset1 += (Lengths[i] or 0) + p1
			end
			OriginOffset = Value
			Flag = true
			Flag1 = true
			positionFrames()
		end,
		setOriginOffset = function(Value)
			-- upvalues: OriginOffset (ref), NewStartOffsets (copy), ClampedValue (ref), Leading (copy), p1 (copy), IsYMatch (copy), Trailing (copy), setOffset (copy), positionFrames (copy)
			if Value ~= OriginOffset then
				OriginOffset = Value
				positionFrames()
			end
		end,
		place = function(Frame: Frame, p4, Geometry, Presented): boolean
			-- upvalues: Tbl1 (copy), FFlagViewRecyclerReact084 (upval), Meta (ref), HostPresentationPhaseModule (upval), A (ref), B (ref), CanvasItemPlacerModule (upval), Y (copy), p2 (copy), _UDim2 (upval), ClampedValue (ref), Leading (copy), Trailing (copy), Tbl2 (copy), Tbl3 (copy), Flag1 (ref), setOccupying (copy), frameFor (copy), contains (copy)
			local Index = Geometry.index
			local Entry = Tbl1[Frame]
			
			if Entry == nil then
				Entry = {
					inWindow = false,
					visible = false,
					index = Index,
					geometry = {},
					restoreLayoutOrder = Frame.LayoutOrder
				}
				Tbl1[Frame] = Entry
				
				if FFlagViewRecyclerReact084 then
					Meta[Frame] = nil
				end
			end
			local IsIndexBelow: boolean = Presented == HostPresentationPhaseModule.Presented and A <= Index and Index <= B
			local Geometry1 = CanvasItemPlacerModule.getGeometry(Geometry.itemLayout, Geometry.canvasPlacement, Y, p2, 0, Entry.geometry)
			Geometry1.position = _UDim2
			CanvasItemPlacerModule.place(Frame, frameFor(Index), Geometry1, p4, IsIndexBelow)
			local Index1 = if IsIndexBelow then Index else nil
			local Index2 = if Entry.visible then Entry.index else nil
			setOccupying(Index1, Index2)
			Entry.index = Index
			Entry.inWindow = contains(Index)
			Entry.visible = IsIndexBelow
			
			if Frame.LayoutOrder ~= Index then
				Frame.LayoutOrder = Index
			end
			Flag1 = true
			
			return IsIndexBelow
		end,
		remove = function(Key)
			-- upvalues: Tbl1 (copy), FFlagViewRecyclerReact084 (upval), Meta (ref), Tbl2 (copy), Tbl3 (copy), Flag1 (ref)
			local Entry = Tbl1[Key]
			
			if Entry == nil then return end
			Tbl1[Key] = nil
			
			if FFlagViewRecyclerReact084 then
				Meta[Key] = true
			end
			local Index = if Entry.visible then Entry.index else nil
			
			if Index ~= nil and Index ~= nil then
				Tbl2[Index] -= 1
				
				if Tbl2[Index] == 0 then
					Tbl2[Index] = nil
				end
				Tbl3[Index] = true
			end
			Key.LayoutOrder = Entry.restoreLayoutOrder
			Flag1 = true
		end,
		isStacked = function(p4): boolean
			-- upvalues: Tbl1 (copy)
			return Tbl1[p4] ~= nil
		end,
		isStackFrame = if FFlagViewRecyclerReact084 then function(Leading1): boolean
			-- upvalues: Leading (copy), Trailing (copy)
			return Leading1 == Leading or Leading1 == Trailing
		end else nil,
		getStaleHosts = function()
			-- upvalues: Tbl1 (copy), A (ref), B (ref), ClampedValue (ref), Leading (copy), Trailing (copy), contains (copy), frameFor (copy)
			local List = {}
			
			for i, Value in Tbl1 do
				local Index = Value.index
				
				if contains(Index) ~= Value.inWindow or i.Parent ~= frameFor(Value.index) then
					table.insert(List, i)
				end
			end
			return List
		end,
		takeChanged = function()
			-- upvalues: UIListLayout (copy), UIListLayout1 (copy), Flag1 (ref), NewAbsoluteContentSize (ref)
			local NewAbsoluteContentSize1 = UIListLayout.AbsoluteContentSize + UIListLayout1.AbsoluteContentSize
			local Flag1_1 = Flag1 or NewAbsoluteContentSize1 ~= NewAbsoluteContentSize
			Flag1 = false
			NewAbsoluteContentSize = NewAbsoluteContentSize1
			
			return Flag1_1
		end,
		commit = function()
			-- upvalues: Flag (ref), Placeholders (copy), A (ref), B (ref), List (copy), refresh (copy), Tbl3 (copy), releasePlaceholder (copy), contains (copy)
			if Flag then
				Flag = false
				
				for Placeholder in Placeholders do
					if not contains(Placeholder) then
						releasePlaceholder(Placeholder)
					end
				end
				for i = A, B do
					refresh(i)
				end
				table.clear(Tbl3)
			else
				for i in Tbl3 do
					refresh(i)
				end
				table.clear(Tbl3)
			end
		end,
		destroy = function()
			-- upvalues: Tbl1 (copy), FFlagViewRecyclerReact084 (upval), Meta (ref), Leading (copy), Trailing (copy), Parent (copy), Tbl2 (copy), Placeholders (copy), List (copy), Tbl (copy), Tbl3 (copy), ViewRecyclerStack (copy)
			for i, Value in Tbl1 do
				i.LayoutOrder = Value.restoreLayoutOrder
			end
			if FFlagViewRecyclerReact084 then
				for i1 in Meta do
					if i1.Parent == Leading or i1.Parent == Trailing then
						i1.Parent = Parent
					end
				end
				table.clear(Meta)
			end
			table.clear(Tbl1)
			table.clear(Tbl2)
			table.clear(Placeholders)
			table.clear(List)
			table.clear(Tbl)
			table.clear(Tbl3)
			ViewRecyclerStack:Destroy()
		end
	}
end

return Module