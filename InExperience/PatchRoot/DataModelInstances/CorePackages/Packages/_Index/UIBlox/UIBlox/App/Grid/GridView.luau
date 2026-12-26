-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.6ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local RoactGamepadModule = require(Parent1.RoactGamepad)
local IsCallableModule = require(Parent.Utility.isCallable)
local UIBloxConfigModule = require(Parent.UIBloxConfig)
local RoactModule = require(Parent1.Roact)
local CryoModule = require(Parent1.Cryo)
local TModule = require(Parent1.t)
local IsPositiveVector2Module = require(Parent.Utility.isPositiveVector2)
local GridView = RoactModule.PureComponent:extend("GridView")
GridView.validateProps = TModule.strictInterface({
	renderItem = IsCallableModule,
	itemSize = IsPositiveVector2Module,
	itemPadding = TModule.Vector2,
	items = TModule.table,
	maxHeight = TModule.numberMin(0),
	windowHeight = TModule.optional(TModule.numberMin(0)),
	LayoutOrder = TModule.optional(TModule.integer),
	onWidthChanged = TModule.optional(IsCallableModule),
	onNumItemsPerRowChanged = TModule.optional(IsCallableModule),
	NextSelectionLeft = TModule.optional(TModule.table),
	NextSelectionRight = TModule.optional(TModule.table),
	NextSelectionUp = TModule.optional(TModule.table),
	NextSelectionDown = TModule.optional(TModule.table),
	frameRef = TModule.optional(TModule.table),
	restorePreviousChildFocus = TModule.optional(TModule.boolean),
	onFocusGained = TModule.optional(TModule.callback),
	defaultChildIndex = TModule.optional(TModule.numberMin(1)),
	isRoactGamepadEnabled = TModule.optional(TModule.boolean)
})

function GridView.itemsAreVisible(p1): boolean
	return p1.state.isInDataModel and (p1.state.containerWidth ~= 0 and p1.props.itemSize.X ~= 0)
end

GridView.defaultProps = {
	maxHeight = math.huge,
	restorePreviousChildFocus = true,
	isRoactGamepadEnabled = true
}

function GridView.init(p1)
	-- upvalues: RoactModule (copy), RoactGamepadModule (copy)
	p1.currentItemsPerRow = -1
	p1.frameRef = RoactModule.createRef()
	p1.isMounted = false
	p1.state = {
		containerWidth = 0,
		containerYPosition = 0,
		isInDataModel = false
	}
	p1.focusableRefs = p1.props.isRoactGamepadEnabled and RoactGamepadModule.createRefCache() or {}
	
	function p1.onAncestryChanged(Frame: Frame)
		-- upvalues: p1 (copy)
		if Frame:IsDescendantOf(game) then
			p1:setState(function(State)
				-- upvalues: Frame (copy)
				return if State.isInDataModel and State.containerWidth == Frame.AbsoluteSize.X then nil else {
					isInDataModel = true,
					containerWidth = Frame.AbsoluteSize.X
				}
			end)
		end
	end
end

function GridView.render(p1)
	-- upvalues: RoactModule (copy), RoactGamepadModule (copy), UIBloxConfigModule (copy)
	local Items = p1.props.items
	local CountItems = #Items
	local ItemSize = p1.props.itemSize
	local ItemPadding = p1.props.itemPadding
	local MaxHeight = p1.props.maxHeight
	local ContainerWidth = p1.state.containerWidth
	local ContainerYPosition = p1.state.containerYPosition
	local DefaultChildIndex: number = p1.props.defaultChildIndex
	local OnNumItemsPerRowChangedFunction: (any) -> () = p1.props.onNumItemsPerRowChanged
	local Largest = 1
	local Smallest: number = CountItems
	local T = {}
	local XOffset = 0
	local YOffset = 0
	local FlooredContainerWidth = nil
	local Largest1 = math.max(1, ItemSize.X + ItemPadding.X)
	local Largest2 = math.max(1, ItemSize.Y + ItemPadding.Y)
	FlooredContainerWidth = math.floor((ContainerWidth + ItemPadding.X) / Largest1)
	local FlooredMaxHeight = math.floor((MaxHeight + ItemPadding.Y) / Largest2)
	
	if FlooredContainerWidth ~= p1.currentItemsPerRow then
		p1.currentItemsPerRow = FlooredContainerWidth
		
		if OnNumItemsPerRowChangedFunction then
			OnNumItemsPerRowChangedFunction(FlooredContainerWidth)
		end
	end
	local Smallest1 = math.min(FlooredMaxHeight, (math.ceil(CountItems / FlooredContainerWidth)))
	local NewSmallest = Smallest1 * ItemSize.Y + math.max(Smallest1 - 1, 0) * ItemPadding.Y
	
	if p1.props.windowHeight ~= nil then
		local NewFlooredWindowHeight = math.floor((p1.props.windowHeight + ItemPadding.Y) / (ItemSize.Y + ItemPadding.Y)) + 2
		local FlooredContainerYPosition = math.floor((ContainerYPosition + ItemPadding.Y) / (ItemSize.Y + ItemPadding.Y))
		Largest = math.max(1, FlooredContainerYPosition * FlooredContainerWidth + 1)
		Smallest = math.min(CountItems, (math.min(Smallest1, FlooredContainerYPosition + NewFlooredWindowHeight) + 1) * FlooredContainerWidth)
		YOffset = FlooredContainerYPosition * ItemSize.Y + FlooredContainerYPosition * ItemPadding.Y
	end
	local function getItemIndexRef(NewFloored: number, Column: number) --[[ Line: 152 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: FlooredContainerWidth (ref), Largest (ref), Smallest (ref), p1 (copy)
		local NewNewFloored = 1 + ((NewFloored - 1) * FlooredContainerWidth + (Column - 1))
		
		return Largest <= NewNewFloored and NewNewFloored <= Smallest and (NewFloored > 0 and Column > 0 and Column <= FlooredContainerWidth) and p1.focusableRefs[NewNewFloored] or nil
	end
	
	local function renderItem(DefaultChildIndex: number)
		-- upvalues: FlooredContainerWidth (ref), p1 (copy), RoactModule (upval), RoactGamepadModule (upval), XOffset (ref), YOffset (ref), ItemSize (copy), Largest (ref), Smallest (ref), Items (copy), UIBloxConfigModule (upval), getItemIndexRef (copy)
		local NewFlooredDefaultChildIndex = math.floor((DefaultChildIndex - 1) / FlooredContainerWidth) + 1
		local NewDefaultChildIndex = 1 + (DefaultChildIndex - 1) % FlooredContainerWidth
		local ItemsAreVisibleResult = p1:itemsAreVisible()
		
		if not p1.props.isRoactGamepadEnabled then
			p1.focusableRefs[DefaultChildIndex] = p1.focusableRefs[DefaultChildIndex] or RoactModule.createRef()
		end
		local NewDefaultChildIndexDelta = NewDefaultChildIndex - 1
		local ItemIndexRef = getItemIndexRef(NewFlooredDefaultChildIndex, NewDefaultChildIndexDelta)
		local NewNewDefaultChildIndex = NewDefaultChildIndex + 1
		local ItemIndexRef1 = getItemIndexRef(NewFlooredDefaultChildIndex, NewNewDefaultChildIndex)
		local NewFlooredDefaultChildIndexDelta = NewFlooredDefaultChildIndex - 1
		local ItemIndexRef2 = getItemIndexRef(NewFlooredDefaultChildIndexDelta, NewDefaultChildIndex)
		local NewNewFlooredDefaultChildIndex = NewFlooredDefaultChildIndex + 1
		
		return RoactModule.createElement(if p1.props.isRoactGamepadEnabled then RoactGamepadModule.Focusable.Frame else "Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.new(0, XOffset, 0, YOffset),
			Size = UDim2.new(0, ItemSize.X, 0, ItemSize.Y),
			NextSelectionLeft = ItemIndexRef,
			NextSelectionRight = ItemIndexRef1,
			NextSelectionUp = ItemIndexRef2,
			NextSelectionDown = getItemIndexRef(NewNewFlooredDefaultChildIndex, NewDefaultChildIndex),
			[RoactModule.Ref] = p1.focusableRefs[DefaultChildIndex],
			onFocusGained = if p1.props.isRoactGamepadEnabled then p1.props.onFocusGained else nil
		}, {
			Content = ItemsAreVisibleResult and p1.props.renderItem(Items[DefaultChildIndex], DefaultChildIndex, if UIBloxConfigModule.passRowAndColumnDataToItemInGridView then {
				row = NewFlooredDefaultChildIndex,
				column = NewDefaultChildIndex
			} else nil)
		})
	end
	
	if NewSmallest < MaxHeight then
		local Flag = false
		local IsDefaultChildIndexBelow: boolean = DefaultChildIndex and DefaultChildIndex <= CountItems
		for i = Largest, Smallest do
			if i == DefaultChildIndex then
				Flag = true
			end
			T[tostring(i)] = renderItem(i)
			XOffset = math.floor(XOffset + ItemSize.X + ItemPadding.X)
			
			if ContainerWidth < XOffset + ItemSize.X and i < Smallest then
				XOffset = 0
				YOffset = YOffset + ItemPadding.Y + ItemSize.Y
			end
		end
		if IsDefaultChildIndexBelow and not Flag then
			XOffset = (DefaultChildIndex - 1) % FlooredContainerWidth * (ItemSize.X + ItemPadding.X)
			YOffset = math.floor((DefaultChildIndex - 1) / FlooredContainerWidth) * (ItemPadding.Y + ItemSize.Y)
			T[tostring(DefaultChildIndex)] = renderItem(DefaultChildIndex)
		end
	end
	return RoactModule.createElement(if p1.props.isRoactGamepadEnabled then RoactGamepadModule.Focusable.Frame else "Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = p1.props.LayoutOrder,
		Size = UDim2.new(1, 0, 0, NewSmallest),
		[RoactModule.Change.AbsolutePosition] = if p1.props.windowHeight == nil then nil else function(Frame)
			-- upvalues: p1 (copy)
			if p1.isMounted then
				p1:setState({
					containerYPosition = -math.min(0, Frame.AbsolutePosition.Y)
				})
			end
		end or nil,
		[RoactModule.Change.AbsoluteSize] = function(Frame: Frame)
			-- upvalues: p1 (copy)
			if p1.isMounted then
				if p1.state.isInDataModel then
					p1:setState({ containerWidth = Frame.AbsoluteSize.X })
				end
				if p1.props.onWidthChanged ~= nil then
					p1.props.onWidthChanged(Frame.AbsoluteSize.X)
				end
			end
		end,
		[RoactModule.Event.AncestryChanged] = p1.onAncestryChanged,
		[RoactModule.Ref] = p1.props.frameRef or p1.frameRef,
		NextSelectionLeft = p1.props.NextSelectionLeft,
		NextSelectionRight = p1.props.NextSelectionRight,
		NextSelectionUp = p1.props.NextSelectionUp,
		NextSelectionDown = p1.props.NextSelectionDown,
		defaultChild = if p1.props.isRoactGamepadEnabled and DefaultChildIndex then p1.focusableRefs[DefaultChildIndex] else nil,
		restorePreviousChildFocus = if p1.props.isRoactGamepadEnabled then p1.props.restorePreviousChildFocus else nil
	}, T)
end

function GridView.didMount(p2)
	p2.isMounted = true
	local FrameRef = p2.props.frameRef or p2.frameRef
	
	if FrameRef:getValue() and FrameRef:getValue().AbsoluteSize.X ~= 0 then
		if FrameRef:getValue():IsDescendantOf(game) then
			p2:setState(function(_)
				-- upvalues: FrameRef (copy)
				return if FrameRef:getValue() then {
					isInDataModel = true,
					containerWidth = FrameRef:getValue().AbsoluteSize.X
				} else nil
			end)
		end
		if p2.props.onWidthChanged ~= nil then
			delay(0, function()
				-- upvalues: FrameRef (copy), p2 (copy)
				if FrameRef:getValue() then
					p2.props.onWidthChanged(FrameRef:getValue().AbsoluteSize.X)
				end
			end)
		end
	end
end

function GridView.willUnmount(p2)
	p2.isMounted = false
end

return RoactModule.forwardRef(function(p2, FrameRef)
	-- upvalues: RoactModule (copy), GridView (copy), CryoModule (copy)
	return RoactModule.createElement(GridView, CryoModule.Dictionary.join(p2, { frameRef = FrameRef }))
end)