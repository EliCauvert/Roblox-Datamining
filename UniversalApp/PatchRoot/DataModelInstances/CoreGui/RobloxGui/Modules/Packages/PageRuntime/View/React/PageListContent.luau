local Parent = script:FindFirstAncestor("PageRuntime").Parent
local UseInputStoreModule = require(Parent.Adaptivity.View.React.useInputStore)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local ViewRecyclerReactModule = require(Parent.ViewRecyclerReact)
local ShouldShowScrollbarModule = require(Parent.PageRuntime.shouldShowScrollbar)
local RegisterListRowModule = require(Parent.Impressions.registerListRow)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CreateRowShowingFunction = require(Parent.PageRuntime.createRowShowing).createRowShowing
local HoldWhileShowingFunction = require(Parent.PageRuntime.createRowShowing).holdWhileShowing
local UseDefaultFocusRefModule = require(script.Parent.useDefaultFocusRef)
local BindScrollStoreFunction = require(script.Parent.useScrollStoreBinding).bindScrollStore
local RunService = game:GetService("RunService")
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local FlexItem = { FlexMode = Enum.UIFlexMode.Fill }
local VirtualList = ViewRecyclerReactModule.VirtualList

local function rowKeyOf(p1)
	return if p1.kind == "row" and p1.item then p1.item.key else nil
end

local function spacer(Size, LayoutOrder)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = Size,
		LayoutOrder = LayoutOrder
	})
end

local function LoadingMoreTail(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.resource.isLoadingMore)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		testId = if UseSignalStateResult then "PageLoadingMore" else nil,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	}, {
		Layout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		Loading = if UseSignalStateResult then TypedReactModule.createElement(FoundationModule.Loading, {}) else nil
	})
end

local function entryContent(UseSignalStateResult)
	-- upvalues: TypedReactModule (copy), LoadingMoreTail (copy), spacer (copy)
	local Context = UseSignalStateResult.context
	
	if UseSignalStateResult.kind == "top" then
		return {
			TopSpacer = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 1,
				Size = Context.topSize
			}),
			TopInset = if Context.topInset > 0 then TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 3,
				Size = UDim2.new(1, 0, 0, Context.topInset)
			}) else nil
		}
	elseif UseSignalStateResult.kind == "status" then
		return Context.status
	elseif UseSignalStateResult.kind == "loadingMore" then
		return TypedReactModule.createElement(LoadingMoreTail, { resource = Context.resource })
	elseif UseSignalStateResult.kind == "bottom" then
		return spacer(UDim2.new(1, 0, 0, UseSignalStateResult.estimatedHeight or 0), 1)
	else
		local Item = UseSignalStateResult.item
		local Row = Context.Row
		
		return if Item == nil or Row == nil then nil else {
			Gap = if UseSignalStateResult.spacing > 0 then TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = -1,
				Size = UDim2.new(1, 0, 0, UseSignalStateResult.spacing)
			}) else nil,
			Row = TypedReactModule.createElement(Row, {
				item = Item,
				viewModel = Context.viewModel,
				resource = Context.resource
			})
		}
	end
end

local RecyclableView = ViewRecyclerReactModule.createRecyclableView(function(p1)
	-- upvalues: SignalsReactModule (copy), ViewRecyclerReactModule (copy), TypedReactModule (copy), CreateRowShowingFunction (copy), HoldWhileShowingFunction (copy), rowKeyOf (copy), RegisterListRowModule (copy), FoundationModule (copy), entryContent (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
	local Geometry = UseSignalStateResult.context.geometry
	local Mounts = UseSignalStateResult.context.mounts
	local EntryKey = UseSignalStateResult.context.entryKey
	local UseRecyclingAssignmentResult = ViewRecyclerReactModule.useRecyclingAssignment()
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: CreateRowShowingFunction (upval), UseRecyclingAssignmentResult (copy)
		return (CreateRowShowingFunction(UseRecyclingAssignmentResult))
	end, { UseRecyclingAssignmentResult })
	TypedReactModule.useLayoutEffect(function()
		-- upvalues: UseMemoResult (copy), UseSignalStateResult (copy)
		UseMemoResult.setCommitted(UseSignalStateResult)
	end, { UseMemoResult, UseSignalStateResult })
	TypedReactModule.useEffect(function()
		-- upvalues: Mounts (copy), HoldWhileShowingFunction (upval), UseMemoResult (copy), rowKeyOf (upval)
		return if Mounts == nil then nil else HoldWhileShowingFunction(Mounts, UseMemoResult, rowKeyOf)
	end, { Mounts, UseMemoResult })
	local ZIndex = if UseSignalStateResult.item then UseSignalStateResult.item.zIndex else nil
	local UseRefResult = TypedReactModule.useRef(nil)
	local FocusRefFunction = UseSignalStateResult.focusRef
	local UseResult = TypedReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), FocusRefFunction (copy)
		UseRefResult.current = Current
		
		if FocusRefFunction then
			FocusRefFunction(Current)
		end
	end, { FocusRefFunction })
	TypedReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), EntryKey (copy), RegisterListRowModule (upval), UseMemoResult (copy)
		local Current = UseRefResult.current
		
		return if Current == nil or EntryKey == nil then nil else RegisterListRowModule(EntryKey, Current, UseMemoResult.showing)
	end, { UseMemoResult, EntryKey })
	TypedReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), ZIndex (copy)
		local Current = UseRefResult.current
		local Parent = if Current then Current.Parent else nil
		
		if Parent == nil or not Parent:IsA("GuiObject") then
			return nil
		end
		local ZIndex1 = ZIndex or 1
		
		local function apply()
			-- upvalues: Parent (copy), ZIndex1 (copy)
			if Parent.ZIndex ~= ZIndex1 then
				Parent.ZIndex = ZIndex1
			end
			local Parent1 = Parent.Parent
			
			if Parent1 ~= nil and Parent1.Name == "Leading" and Parent1:IsA("GuiObject") and Parent1.ZIndex ~= 2 then
				Parent1.ZIndex = 2
			end
		end
		
		if Parent.ZIndex ~= ZIndex1 then
			Parent.ZIndex = ZIndex1
		end
		local Parent1 = Parent.Parent
		
		if Parent1 ~= nil and Parent1.Name == "Leading" and Parent1:IsA("GuiObject") and Parent1.ZIndex ~= 2 then
			Parent1.ZIndex = 2
		end
		local Connection = Parent:GetPropertyChangedSignal("ZIndex"):Connect(apply)
		local Connection1 = Parent:GetPropertyChangedSignal("Parent"):Connect(apply)
		
		return function()
			-- upvalues: Connection (copy), Connection1 (copy)
			Connection:Disconnect()
			Connection1:Disconnect()
		end
	end, { ZIndex })
	
	return TypedReactModule.createElement(FoundationModule.View, {
		testId = "PageListEntry",
		tag = UseSignalStateResult.context.tag,
		ref = UseResult,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		AnchorPoint = Geometry.AnchorPoint,
		Position = Geometry.Position,
		padding = Geometry.padding,
		sizeConstraint = Geometry.sizeConstraint
	}, {
		Layout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		Content = TypedReactModule.createElement(TypedReactModule.Fragment, nil, entryContent(UseSignalStateResult))
	})
end)

local function getEntryKey(p1)
	return p1.key
end

local function getEntryEstimate(p1)
	local EstimatedHeight = p1.estimatedHeight
	
	if p1.kind == "top" then
		local TopSize = p1.context.topSize
		EstimatedHeight = (if typeof(TopSize) == "UDim2" then TopSize else TopSize:getValue()).Y.Offset + p1.context.topInset
	end
	return if EstimatedHeight == nil then nil else EstimatedHeight + p1.spacing
end

local function PageListContentBody(p1, OnContentLengthChanged, UseMemoResult)
	-- upvalues: UseTokensFunction (copy), UseInputStoreModule (copy), SignalsReactModule (copy), TypedReactModule (copy), ShouldShowScrollbarModule (copy), BindScrollStoreFunction (copy), UseDefaultFocusRefModule (copy), TypedTutilsModule (copy), getEntryKey (copy), ViewRecyclerReactModule (copy), getEntryEstimate (copy), RunService (copy), RecyclableView (copy), VirtualList (copy), FoundationModule (copy), FlexItem (copy)
	local UseMemoResult1 = UseMemoResult or p1.geometry
	local ScrollStore = p1.scrollStore
	local UseTokensResult = UseTokensFunction()
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(UseInputStoreModule().getLastInputMode)
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: UseSignalBindingResult (copy)
		return UseSignalBindingResult:map(function(p2): boolean
			return p2 == "Cursor"
		end)
	end, { UseSignalBindingResult })
	local UseMemoResult3 = TypedReactModule.useMemo(function(): number
		-- upvalues: ShouldShowScrollbarModule (upval)
		return if ShouldShowScrollbarModule() then 4 else 0
	end, {})
	local UseRefResult = TypedReactModule.useRef(nil)
	local UseRefResult1 = TypedReactModule.useRef(nil)
	local UseResult = TypedReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), ScrollStore (copy), BindScrollStoreFunction (upval)
		UseRefResult.current = Current
		local CurrentFunction: () -> () = UseRefResult1.current
		
		if CurrentFunction then
			UseRefResult1.current = nil
			CurrentFunction()
		end
		ScrollStore.setIsContentSettled(Current == nil)
		
		if Current then
			UseRefResult1.current = BindScrollStoreFunction(ScrollStore, Current)
		end
	end, { ScrollStore })
	local HostScrollingFrame = p1.hostScrollingFrame
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.listItems)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(p1.listOverscan)
	local UseDefaultFocusRefModuleResult = UseDefaultFocusRefModule(p1.viewModel)
	local TopPadding = p1.topPadding
	local ChromeHeight = p1.chromeHeight
	local ChromeDisplacement = p1.chromeDisplacement
	local UseMemoResult4 = TypedReactModule.useMemo(function()
		-- upvalues: ChromeHeight (copy), TopPadding (copy)
		return ChromeHeight:map(function(p2): UDim2
			-- upvalues: TopPadding (upval)
			return UDim2.new(1, 0, 0, TopPadding + p2)
		end)
	end, { ChromeHeight, TopPadding })
	local UseMemoResult5 = TypedReactModule.useMemo(function()
		-- upvalues: ChromeDisplacement (copy), ChromeHeight (copy), TypedReactModule (upval)
		return if ChromeDisplacement == nil then ChromeHeight:map(function(p2)
			return { p2, 0 }
		end) else TypedReactModule.joinBindings({ ChromeHeight, ChromeDisplacement })
	end, { ChromeHeight, ChromeDisplacement })
	local UseMemoResult6 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult5 (copy)
		return UseMemoResult5:map(function(Entry): UDim2
			return UDim2.fromOffset(0, Entry[2] - Entry[1])
		end)
	end, { UseMemoResult5 })
	local UseMemoResult7 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult5 (copy)
		return UseMemoResult5:map(function(Entry): UDim2
			return UDim2.new(1, 0, 1, Entry[1] - Entry[2])
		end)
	end, { UseMemoResult5 })
	local UseResult1 = TypedReactModule.useCallback(function()
		-- upvalues: UseMemoResult5 (copy)
		local Value = UseMemoResult5:getValue()
		
		return Value[1] - Value[2]
	end, { UseMemoResult5 })
	TypedReactModule.useEffect(function()
		-- upvalues: ScrollStore (copy), UseResult1 (copy)
		ScrollStore.scrollToSelection.setTopInset(UseResult1)
		
		return function()
			-- upvalues: ScrollStore (upval)
			ScrollStore.scrollToSelection.setTopInset(nil)
		end
	end, { ScrollStore, UseResult1 })
	local ItemSpacing = p1.itemSpacing or 0
	local UseMemoResult8 = TypedReactModule.useMemo(function()
		-- upvalues: p1 (copy), UseMemoResult1 (copy), UseMemoResult4 (copy)
		return table.freeze({
			Row = p1.row,
			viewModel = p1.viewModel,
			resource = p1.resource,
			geometry = UseMemoResult1,
			tag = p1.tag,
			mounts = p1.mounts,
			entryKey = p1.entryKey,
			topSize = UseMemoResult4,
			topInset = if p1.resolved then p1.topInset else 0,
			status = p1.status
		})
	end, {
		p1.row, p1.viewModel, p1.resource, UseMemoResult1, p1.tag, p1.mounts,
		p1.entryKey, UseMemoResult4, p1.resolved, p1.topInset, p1.status
	})
	local UseRefResult2 = TypedReactModule.useRef({})
	local UseMemoResult9 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult8 (copy), p1 (copy), UseSignalStateResult (copy), ItemSpacing (copy), UseDefaultFocusRefModuleResult (copy), UseRefResult2 (copy), TypedTutilsModule (upval)
		local List = {
			(table.freeze({
				key = "pageList:top",
				kind = "top",
				spacing = 0,
				context = UseMemoResult8
			}))
		}
		
		if p1.resolved then
			for i, Item in UseSignalStateResult do
				table.insert(List, (table.freeze({
					kind = "row",
					key = Item.key,
					estimatedHeight = Item.estimatedHeight,
					item = Item,
					spacing = Item.spacingBefore or (if i == 1 then 0 else ItemSpacing),
					focusRef = if i == 1 then UseDefaultFocusRefModuleResult else nil,
					context = UseMemoResult8
				})))
			end
			if #UseSignalStateResult > 0 then
				table.insert(List, (table.freeze({
					key = "pageList:loadingMore",
					kind = "loadingMore",
					estimatedHeight = 0,
					spacing = 0,
					context = UseMemoResult8
				})))
			elseif p1.status ~= nil then
				table.insert(List, (table.freeze({
					key = "pageList:status",
					kind = "status",
					spacing = 0,
					context = UseMemoResult8
				})))
			end
		else
			table.insert(List, (table.freeze({
				key = "pageList:status",
				kind = "status",
				spacing = 0,
				context = UseMemoResult8
			})))
		end
		table.insert(List, (table.freeze({
			key = "pageList:bottom",
			kind = "bottom",
			spacing = 0,
			estimatedHeight = p1.bottomPadding,
			context = UseMemoResult8
		})))
		local Current = {}
		
		for i1, value in List do
			local CurrentEntry = UseRefResult2.current[value.key]
			
			if CurrentEntry ~= nil and TypedTutilsModule.shallowEqual(CurrentEntry, value) then
				List[i1] = CurrentEntry
			end
			Current[value.key] = List[i1]
		end
		UseRefResult2.current = Current
		
		return List
	end, {
		UseSignalStateResult, p1.resolved, UseMemoResult8, p1.bottomPadding,
		ItemSpacing, UseDefaultFocusRefModuleResult
	})
	local UseMemoResult10 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult9 (copy), getEntryKey (upval)
		return { items = UseMemoResult9, getItemKey = getEntryKey }
	end, { UseMemoResult9 })
	local UseRefResult3 = TypedReactModule.useRef(0)
	UseRefResult3.current = #UseMemoResult9
	local UseMeasuredLayoutResult = ViewRecyclerReactModule.useMeasuredLayout({
		estimatedItemLength = 100,
		getEstimatedItemLength = getEntryEstimate
	})
	local IsLoading = p1.loading == true
	TypedReactModule.useEffect(function()
		-- upvalues: ScrollStore (copy), IsLoading (copy), HostScrollingFrame (copy), UseRefResult (copy), UseMeasuredLayoutResult (copy), UseRefResult3 (copy), RunService (upval)
		ScrollStore.setIsContentSettled(false)
		
		if IsLoading then
			return nil
		end
		local function measuredFirstWindow(): boolean
			-- upvalues: HostScrollingFrame (upval), UseRefResult (upval), UseMeasuredLayoutResult (upval), UseRefResult3 (upval)
			local HostScrollingFrame1 = HostScrollingFrame or UseRefResult.current
			local IsItemMeasuredFunction = UseMeasuredLayoutResult.isItemMeasured
			
			if HostScrollingFrame1 == nil or IsItemMeasuredFunction == nil then
				return HostScrollingFrame1 ~= nil
			end
			local Y = HostScrollingFrame1.CanvasPosition.Y
			local IntersectingIndexRange = UseMeasuredLayoutResult.getIntersectingIndexRange(Y, Y + HostScrollingFrame1.AbsoluteWindowSize.Y)
			
			if IntersectingIndexRange.lastIndex < IntersectingIndexRange.firstIndex then
				return false
			end
			if IntersectingIndexRange.lastIndex < 2 and UseRefResult3.current > 1 then
				return false
			end
			for i = math.max(IntersectingIndexRange.firstIndex, 2), IntersectingIndexRange.lastIndex do
				if not IsItemMeasuredFunction(i) then
					return false
				end
			end
			return true
		end
		
		local Connection = nil
		Connection = RunService.Heartbeat:Connect(function()
			-- upvalues: measuredFirstWindow (copy), ScrollStore (upval), Connection (ref)
			if measuredFirstWindow() then
				ScrollStore.setIsContentSettled(true)
				
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end
		end)
		
		if measuredFirstWindow() then
			ScrollStore.setIsContentSettled(true)
			
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
		return function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
			end
		end
	end, {
		ScrollStore, UseMeasuredLayoutResult,
		if p1.resolved and UseSignalStateResult[1] ~= nil then UseSignalStateResult[1].key else "",
		SignalsReactModule.useSignalState(p1.resource.refreshGeneration),
		HostScrollingFrame, IsLoading
	})
	TypedReactModule.useEffect(function()
		-- upvalues: UseMemoResult9 (copy), UseMeasuredLayoutResult (copy), ScrollStore (copy), HostScrollingFrame (copy), UseRefResult (copy), RunService (upval)
		local v1 = 0
		local v2 = false
		
		for i, value in UseMemoResult9 do
			local Item = value.item
			
			if value.kind == "loadingMore" then
				v2 = v1 > 0
				break
			elseif value.kind == "row" and Item ~= nil then
				if Item.placeholder == true then
					v2 = v1 > 0
					break
				else
					v1 = i
				end
			end
		end
		local Connection = nil
		
		local function update()
			-- upvalues: UseMeasuredLayoutResult (upval), v1 (ref), ScrollStore (upval), Connection (ref), v2 (ref)
			local IsItemMeasuredFunction = UseMeasuredLayoutResult.isItemMeasured
			
			if v1 > 0 and IsItemMeasuredFunction ~= nil and IsItemMeasuredFunction(v1) then
				local ItemLayout = UseMeasuredLayoutResult.getItemLayout(v1)
				ScrollStore.setLastRealRowEnd(ItemLayout.startOffset + ItemLayout.length)
				
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end
			if v2 and IsItemMeasuredFunction ~= nil and IsItemMeasuredFunction(v1) then
				local ItemLayout = UseMeasuredLayoutResult.getItemLayout(v1)
				ScrollStore.setListRealContentEnd(ItemLayout.startOffset + ItemLayout.length)
				
				return
			else
				ScrollStore.setListRealContentEnd(nil)
			end
		end
		
		local HostScrollingFrame1 = HostScrollingFrame or UseRefResult.current
		local Connection1 = if HostScrollingFrame1 then HostScrollingFrame1:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(update) else nil
		update()
		
		if v1 > 0 and Connection == nil and UseMeasuredLayoutResult.isItemMeasured ~= nil and not UseMeasuredLayoutResult.isItemMeasured(v1) then
			Connection = RunService.Heartbeat:Connect(update)
		end
		return function()
			-- upvalues: Connection1 (copy), Connection (ref)
			if Connection1 then
				Connection1:Disconnect()
			end
			if Connection then
				Connection:Disconnect()
			end
		end
	end, {
		ScrollStore,
		UseMeasuredLayoutResult,
		UseMemoResult9,
		HostScrollingFrame
	})
	TypedReactModule.useEffect(function()
		-- upvalues: ScrollStore (copy)
		return function()
			-- upvalues: ScrollStore (upval)
			ScrollStore.setListRealContentEnd(nil)
		end
	end, { ScrollStore })
	local UseMemoResult11 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult2 (copy), UseMemoResult3 (copy), UseTokensResult (copy)
		return {
			AutoLocalize = false,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Selectable = false,
			ClipsDescendants = true,
			ScrollBarImageTransparency = 0,
			ScrollingEnabled = UseMemoResult2,
			ScrollBarThickness = UseMemoResult3,
			VerticalScrollBarInset = Enum.ScrollBarInset.None,
			ScrollBarImageColor3 = UseTokensResult.Color.Shift.Shift_400.Color3,
			ElasticBehavior = Enum.ElasticBehavior.Always
		}
	end, { UseMemoResult2, UseMemoResult3, UseTokensResult })
	local config = {
		data = UseMemoResult10,
		layout = UseMeasuredLayoutResult,
		axis = ViewRecyclerReactModule.Axis.Y,
		itemType = RecyclableView,
		scrollingFrameProps = if HostScrollingFrame then nil else UseMemoResult11,
		scrollingFrameRef = if HostScrollingFrame then nil else UseResult,
		scrollingFrame = HostScrollingFrame,
		onContentLengthChanged = OnContentLengthChanged,
		overscan = UseSignalStateResult1
	}
	
	if HostScrollingFrame then
		return TypedReactModule.createElement(VirtualList, config)
	else
		local IsClipsUnderChrome = p1.clipsUnderChrome == true
		
		return TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0",
			testId = "PageList",
			LayoutOrder = p1.layoutOrder,
			ZIndex = p1.zIndex,
			ClipsDescendants = not IsClipsUnderChrome,
			flexItem = FlexItem
		}, {
			ListPlacement = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ClipsDescendants = IsClipsUnderChrome,
				Position = UseMemoResult6,
				Size = UseMemoResult7,
				[TypedReactModule.Tag] = "data-testid=PageListPlacement"
			}, {
				List = TypedReactModule.createElement(VirtualList, config)
			})
		})
	end
end

return {
	PageListContent = TypedReactModule.memo(function(p2)
		-- upvalues: PageListContentBody (copy)
		return PageListContentBody(p2, nil, nil)
	end),
	AttachedPageListContent = TypedReactModule.memo(function(p2)
		-- upvalues: TypedReactModule (copy), SignalsReactModule (copy), PageListContentBody (copy)
		local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(0)
		local ContentInset = p2.contentInset or 0
		local UseSignalBindingResult = SignalsReactModule.useSignalBinding(assert(p2.contentWidth, "AttachedPageListContent: the content width"))
		
		return TypedReactModule.createElement("Frame", {
			Size = TypedReactModule.useMemo(function()
				-- upvalues: UseBindingResult (copy)
				return UseBindingResult:map(function(YOffset): UDim2
					return UDim2.new(1, 0, 0, YOffset)
				end)
			end, { UseBindingResult }),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = p2.layoutOrder,
			[TypedReactModule.Tag] = "data-testid=PageList"
		}, {
			List = PageListContentBody(p2, UseBindingResult2, (TypedReactModule.useMemo(function()
				-- upvalues: UseSignalBindingResult (copy), ContentInset (copy)
				return table.freeze({
					padding = {
						left = UseSignalBindingResult:map(function(): UDim
							-- upvalues: ContentInset (upval)
							return UDim.new(0, ContentInset)
						end),
						right = UseSignalBindingResult:map(function(): UDim
							return UDim.new(0, 0)
						end)
					},
					sizeConstraint = {
						MaxSize = UseSignalBindingResult:map(function(p3): Vector2
							-- upvalues: ContentInset (upval)
							return Vector2.new(ContentInset + p3, 1e999)
						end)
					}
				})
			end, { UseSignalBindingResult, ContentInset })))
		})
	end)
}