-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.9ms ]]

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local FoundationModule = require(Parent.Foundation)
local UseAnimateScrollViewToSelectionFunction = require(Parent.AppBlox).useAnimateScrollViewToSelection
local UseLastInputModeFunction = require(Parent.FocusNavigationUtils).useLastInputMode
local CollectionLayoutStoreProvider = require(Parent.CollectionViews).CollectionLayoutStoreProvider
local IsSubjectToDesktopPoliciesFunction = require(Parent.SharedFlags).isSubjectToDesktopPolicies
local PageListItemViewModule = require(AppPageShell.PageListItemView)
local _ = require(AppPageShell.PageTypes)
local _ = require(AppPageShell.createPageScrollStore)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Frozen = table.freeze({
	recordMeasurementAndShouldUpdateEstimates = function(_): boolean
		return false
	end
})
local RecyclableComponent = nil

local function getRecyclableRow()
	-- upvalues: RecyclableComponent (ref), ViewRecyclerModule (copy), ReactModule (copy), PageListItemViewModule (copy)
	if RecyclableComponent == nil then
		RecyclableComponent = ViewRecyclerModule.createRecyclableComponent(function(p1)
			-- upvalues: ReactModule (upval), PageListItemViewModule (upval)
			return ReactModule.createElement(PageListItemViewModule, p1)
		end, { readiness = "ReadyOnCommit", hideWhilePending = true })
	end
	return RecyclableComponent
end

local function getItemKey(p1)
	return p1.itemKey
end

local function SelectionScroll(p1)
	-- upvalues: UseAnimateScrollViewToSelectionFunction (copy)
	UseAnimateScrollViewToSelectionFunction(p1.scrollingFrameRef, 0.4)
	
	return nil
end

local function createSpacerRender(Size)
	-- upvalues: ReactModule (copy)
	return function()
		-- upvalues: ReactModule (upval), Size (copy)
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = Size
		})
	end
end

return ReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), ReactModule (copy), ViewRecyclerModule (copy), Frozen (copy), UseLastInputModeFunction (copy), UseTokensFunction (copy), IsSubjectToDesktopPoliciesFunction (copy), SelectionScroll (copy), View (copy), CollectionLayoutStoreProvider (copy), getItemKey (copy), getRecyclableRow (copy)
	local ScrollStore = p1.scrollStore
	local Items = p1.items
	local Tag = p1.tag
	local ScrollingFrameRef = p1.scrollingFrameRef
	local UseSignalStateResult = SignalsReactModule.useSignalState(ScrollStore.getScrollingFrame)
	local ContentTopPadding = p1.contentTopPadding or 0
	local ContentBottomPadding = p1.contentBottomPadding or 0
	local ChromeDisplacement = p1.chromeDisplacement
	local ItemSpacing = p1.itemSpacing
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(1)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult1 (copy)
		UseRefResult1.current = p2.firstIndex
	end, {})
	local UseRefResult2 = ReactModule.useRef(nil)
	
	if UseRefResult2.current == nil then
		UseRefResult2.current = ViewRecyclerModule.Layout.measured({ estimatedItemLength = 120, estimationPolicy = Frozen })
	end
	local Current = UseRefResult2.current
	ReactModule.useEffect(function()
		-- upvalues: Current (copy)
		return function()
			-- upvalues: Current (upval)
			Current.destroy()
		end
	end, { Current })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ChromeDisplacement (copy), ContentTopPadding (copy), ReactModule (upval)
		if ChromeDisplacement ~= nil then
			local MapResult = ChromeDisplacement:map(function(p2): UDim2
				-- upvalues: ContentTopPadding (upval)
				return UDim2.new(1, 0, 0, ContentTopPadding + p2)
			end)
			
			return function()
				-- upvalues: ReactModule (upval), MapResult (copy)
				return ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = MapResult
				})
			end
		elseif ContentTopPadding > 0 then
			local _UDim2 = UDim2.new(1, 0, 0, ContentTopPadding)
			
			return function()
				-- upvalues: ReactModule (upval), _UDim2 (copy)
				return ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = _UDim2
				})
			end
		else
			return nil
		end
	end, { ChromeDisplacement, ContentTopPadding })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ContentBottomPadding (copy), ReactModule (upval)
		if ContentBottomPadding > 0 then
			local _UDim2 = UDim2.new(1, 0, 0, ContentBottomPadding)
			
			return function()
				-- upvalues: ReactModule (upval), _UDim2 (copy)
				return ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = _UDim2
				})
			end
		else
			return nil
		end
	end, { ContentBottomPadding })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: Items (copy), UseMemoResult (copy), Tag (copy), ItemSpacing (copy), UseMemoResult1 (copy)
		local Buffer = table.create(#Items + 2)
		
		if UseMemoResult ~= nil then
			table.insert(Buffer, {
				itemKey = "__PageListContent.TopSpacer",
				render = UseMemoResult
			})
		end
		for i, Item in Items do
			table.insert(Buffer, {
				itemKey = Item.key,
				render = Item.render,
				tag = Tag,
				paddingTop = Item.spacingBefore or (if i > 1 then ItemSpacing else nil),
				zIndex = Item.zIndex
			})
		end
		if UseMemoResult1 ~= nil then
			table.insert(Buffer, {
				itemKey = "__PageListContent.BottomSpacer",
				render = UseMemoResult1
			})
		end
		return Buffer
	end, {
		Items,
		Tag,
		ItemSpacing,
		UseMemoResult,
		UseMemoResult1
	})
	ReactModule.useEffect(function()
		-- upvalues: ChromeDisplacement (copy), ReactModule (upval), UseRefResult (copy), UseRefResult1 (copy)
		if ChromeDisplacement == nil then
			return nil
		else
			local Value = ChromeDisplacement:getValue()
			
			return ReactModule.__subscribeToBinding(ChromeDisplacement, function(p2)
				-- upvalues: Value (ref), UseRefResult (upval), UseRefResult1 (upval)
				local v1 = p2 - Value
				Value = p2
				local Current = UseRefResult.current
				
				if v1 ~= 0 and Current ~= nil and UseRefResult1.current > 1 then
					Current.scrollBy(-v1)
				end
			end)
		end
	end, { ChromeDisplacement })
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: ScrollingFrameRef (copy), ScrollStore (copy)
		ScrollingFrameRef.current = Current
		ScrollStore.setScrollingFrame(Current)
	end, { ScrollingFrameRef, ScrollStore })
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), ScrollStore (copy)
		if UseSignalStateResult == nil then
			return nil
		else
			local function syncCanvasPosition() --[[ Line: 222 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: ScrollStore (upval), UseSignalStateResult (copy)
				ScrollStore.setCanvasPositionFromScrollingFrame(UseSignalStateResult)
			end
			
			local function syncExtents() --[[ Line: 225 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: ScrollStore (upval), UseSignalStateResult (copy)
				ScrollStore.setExtentsFromScrollingFrame(UseSignalStateResult)
			end
			
			syncCanvasPosition()
			syncExtents()
			local Connections = {
				UseSignalStateResult:GetPropertyChangedSignal("CanvasPosition"):Connect(syncCanvasPosition),
				UseSignalStateResult:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(syncExtents),
				UseSignalStateResult:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(syncExtents)
			}
			
			return function()
				-- upvalues: Connections (copy)
				for _, Connection in Connections do
					Connection:Disconnect()
				end
			end
		end
	end, { UseSignalStateResult, ScrollStore })
	local IsNotCursor = UseLastInputModeFunction() ~= "Cursor"
	local UseTokensResult = UseTokensFunction()
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: IsNotCursor (copy), IsSubjectToDesktopPoliciesFunction (upval), UseTokensResult (copy)
		return {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Selectable = false,
			ScrollBarImageTransparency = 0,
			ScrollingEnabled = not IsNotCursor,
			ScrollBarThickness = if IsSubjectToDesktopPoliciesFunction() then 4 else 0,
			ScrollBarImageColor3 = UseTokensResult.Color.Shift.Shift_400.Color3,
			ElasticBehavior = Enum.ElasticBehavior.Always
		}
	end, { IsNotCursor, UseTokensResult })
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Size = p1.size or UDim2.fromScale(1, 1),
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex
	}, {
		SelectionScroll = if UseSignalStateResult == nil then nil else ReactModule.createElement(SelectionScroll, { scrollingFrameRef = ScrollingFrameRef }),
		FlexItem = if p1.flexMode == nil then nil else ReactModule.createElement("UIFlexItem", { FlexMode = p1.flexMode }),
		LayoutProbe = ReactModule.createElement(View, { tag = `size-full-0 {Tag or ""}`, ref = UseStateResult2 }),
		Layout = ReactModule.createElement(CollectionLayoutStoreProvider, { container = UseStateResult }, {
			Sidecars = if p1.sidecarSlot == nil or UseSignalStateResult == nil then nil else ReactModule.createElement(ReactModule.Fragment, nil, p1.sidecarSlot),
			List = ReactModule.createElement(ViewRecyclerModule.VirtualList, {
				axis = ViewRecyclerModule.Axis.Y,
				data = { items = UseMemoResult2, getItemKey = getItemKey },
				itemType = getRecyclableRow(),
				layout = Current,
				listRef = UseRefResult,
				onVisibleRangeChanged = UseResult,
				scrollingFrameRef = UseResult1,
				scrollingFrameProps = UseMemoResult3
			})
		})
	})
end)