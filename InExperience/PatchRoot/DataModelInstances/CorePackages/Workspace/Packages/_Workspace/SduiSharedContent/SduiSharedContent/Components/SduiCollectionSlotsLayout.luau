-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.AppCommonLib)
local View = require(Parent.Foundation).View
local CollectionViewsModule = require(Parent.CollectionViews)
local CollectionItemSize = CollectionViewsModule.CollectionViewTypes.CollectionItemSize
local CollectionLayoutStoreContext = CollectionViewsModule.CollectionLayoutStoreContext
local CreateColumnSpanCollectionLayoutStoreFunction = CollectionViewsModule.createColumnSpanCollectionLayoutStore
local GetMainCollectionLayoutStoreFunction = CollectionViewsModule.getMainCollectionLayoutStore
local UseCollectionLayoutFunction = CollectionViewsModule.useCollectionLayout
local _ = require(Parent.SduiCoreSystem)
local GetCollectionSlotsLayoutModule = require(script.Parent.getCollectionSlotsLayout)

local function LayoutSlot(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), CreateColumnSpanCollectionLayoutStoreFunction (copy), View (copy), CollectionLayoutStoreContext (copy)
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		return SignalsModule.createSignal(0)
	end, {})
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseMemoResult2 (copy), UseBindingResult2 (copy)
		UseMemoResult2(Frame.AbsoluteSize.X)
		UseBindingResult2(Frame.AbsoluteSize.Y)
	end, { UseMemoResult2 })
	local GetColumnFraction = p1.getColumnFraction
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: GetColumnFraction (copy), CreateColumnSpanCollectionLayoutStoreFunction (upval), p1 (copy), UseMemoResult (copy)
		if GetColumnFraction then
			return CreateColumnSpanCollectionLayoutStoreFunction(p1.parentStore, GetColumnFraction, UseMemoResult)
		else
			return p1.parentStore
		end
	end, { p1.parentStore, GetColumnFraction, UseMemoResult })
	local Name = p1.name
	local VerticalOverflow = p1.verticalOverflow
	
	local function getSlotLayout(p2)
		-- upvalues: Name (copy)
		return p2[Name]
	end
	
	local Element = ReactModule.createElement(View, {
		Position = p1.layoutBinding:map(function(p2)
			-- upvalues: Name (copy), VerticalOverflow (copy)
			local Position = p2[Name].position
			
			return if VerticalOverflow then Position + UDim2.fromOffset(0, VerticalOverflow) else Position
		end),
		Size = p1.layoutBinding:map(function(p2)
			-- upvalues: Name (copy)
			return p2[Name].size
		end),
		tag = p1.tag,
		onAbsoluteSizeChanged = UseResult,
		testId = `--sdui-collection-slots-layout-{Name}`
	}, {
		Provider = ReactModule.createElement(CollectionLayoutStoreContext.Provider, { value = UseMemoResult1 }, p1.children)
	})
	
	if VerticalOverflow then
		return ReactModule.createElement(View, {
			tag = "col auto-y",
			Position = p1.layoutBinding:map(function(p2)
				-- upvalues: Name (copy)
				return p2[Name].clipPosition
			end),
			Size = p1.layoutBinding:map(function(p2): UDim2
				-- upvalues: Name (copy)
				return UDim2.fromScale(p2[Name].clipSize.X.Scale, 0)
			end),
			testId = `--sdui-collection-slots-layout-{Name}-overflow`
		}, {
			Box = ReactModule.createElement(View, {
				Size = UseBindingResult:map(function(YOffset): UDim2
					return UDim2.new(1, 0, 0, YOffset)
				end)
			}, {
				Clip = ReactModule.createElement(View, {
					Position = UDim2.fromOffset(0, -VerticalOverflow),
					Size = UseBindingResult:map(function(p2): UDim2
						-- upvalues: VerticalOverflow (copy)
						return UDim2.new(1, 0, 0, p2 + 2 * VerticalOverflow)
					end),
					tag = p1.overflowClipTag,
					testId = `--sdui-collection-slots-layout-{Name}-clip`
				}, { Slot = Element })
			})
		})
	else
		return ReactModule.createElement(View, {
			Position = p1.layoutBinding:map(function(p2)
				-- upvalues: Name (copy)
				return p2[Name].clipPosition
			end),
			Size = p1.layoutBinding:map(function(p2)
				-- upvalues: Name (copy)
				return p2[Name].clipSize
			end),
			tag = p1.clipTag,
			testId = `--sdui-collection-slots-layout-{Name}-clip`
		}, { Slot = Element })
	end
end

local function cloneSlotElement(Content, ExtraLocalProps) --[[ Line: 166 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: ReactModule (copy)
	return if Content then ReactModule.cloneElement(Content, { extraLocalProps = ExtraLocalProps }) else nil
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), CollectionItemSize (copy), CollectionLayoutStoreContext (copy), GetMainCollectionLayoutStoreFunction (copy), UseCollectionLayoutFunction (copy), GetCollectionSlotsLayoutModule (copy), View (copy), LayoutSlot (copy), cloneSlotElement (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Vector2.zero)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy)
		UseBindingResult2(Frame.AbsoluteSize)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy)
		if Frame then
			UseBindingResult2(Frame.AbsoluteSize)
		end
	end, {})
	local LeadingCollectionItemSize = if p1.leadingCollectionItemSize and CollectionItemSize[p1.leadingCollectionItemSize] then p1.leadingCollectionItemSize else CollectionItemSize.Small
	local TrailingCollectionItemSize = if p1.trailingCollectionItemSize and CollectionItemSize[p1.trailingCollectionItemSize] then p1.trailingCollectionItemSize else CollectionItemSize.Small
	local UseContextResult = ReactModule.useContext(CollectionLayoutStoreContext) or GetMainCollectionLayoutStoreFunction(false)
	local UseCollectionLayoutResult = UseCollectionLayoutFunction(LeadingCollectionItemSize)
	local ItemsPerRow: number = UseCollectionLayoutResult.itemsPerRow
	local ItemsPerRow1: number = UseCollectionLayoutFunction(TrailingCollectionItemSize).itemsPerRow
	local Gutter = UseCollectionLayoutResult.gutter
	local CarouselPeek = UseCollectionLayoutResult.carouselPeek or 0
	local Margin = UseCollectionLayoutResult.margin
	local HasLeading = p1.leading ~= nil
	local HasTrailing = p1.trailing ~= nil
	local FlooredLeadingColumns: number = if HasLeading then math.floor(p1.leadingColumns or 0) else 0
	local FlooredTrailingColumns: number = if HasTrailing then math.floor(p1.trailingColumns or 0) else 0
	local NewFlooredLeadingColumns = FlooredLeadingColumns / ItemsPerRow + FlooredTrailingColumns / ItemsPerRow1
	local A = 1 / math.max(ItemsPerRow, ItemsPerRow1)
	local IsNewFlooredLeadingColumnsBelow: boolean = if HasLeading then if HasLeading then FlooredLeadingColumns >= 1 and (if HasTrailing then FlooredTrailingColumns >= 1 and NewFlooredLeadingColumns <= 1 - A + 0.000001 else NewFlooredLeadingColumns <= 1 - A + 0.000001) elseif HasTrailing then FlooredTrailingColumns >= 1 and NewFlooredLeadingColumns <= 1 - A + 0.000001 else NewFlooredLeadingColumns <= 1 - A + 0.000001 else HasTrailing and (if HasLeading then FlooredLeadingColumns >= 1 and (if HasTrailing then FlooredTrailingColumns >= 1 and NewFlooredLeadingColumns <= 1 - A + 0.000001 else NewFlooredLeadingColumns <= 1 - A + 0.000001) elseif HasTrailing then FlooredTrailingColumns >= 1 and NewFlooredLeadingColumns <= 1 - A + 0.000001 else NewFlooredLeadingColumns <= 1 - A + 0.000001)
	local MapResult = UseBindingResult:map(function(p2)
		-- upvalues: GetCollectionSlotsLayoutModule (upval), IsNewFlooredLeadingColumnsBelow (copy), FlooredLeadingColumns (copy), ItemsPerRow (copy), FlooredTrailingColumns (copy), ItemsPerRow1 (copy), Gutter (copy), CarouselPeek (copy), Margin (copy), p1 (copy)
		return GetCollectionSlotsLayoutModule(p2.X, {
			sideMargin = 0,
			fractionalItemAmount = 0,
			leadingColumns = if IsNewFlooredLeadingColumnsBelow then FlooredLeadingColumns else 0,
			leadingNumColumns = ItemsPerRow,
			trailingColumns = if IsNewFlooredLeadingColumnsBelow then FlooredTrailingColumns else 0,
			trailingNumColumns = ItemsPerRow1,
			columnGap = Gutter,
			carouselPeek = CarouselPeek,
			bleed = Margin,
			hoverOverflow = if p1.enableHoverOverflow then Gutter / 2 else 0
		})
	end)
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: FlooredLeadingColumns (copy), UseContextResult (copy), LeadingCollectionItemSize (copy)
		return FlooredLeadingColumns / UseContextResult.getItemsPerRow[LeadingCollectionItemSize](p2)
	end, {
		UseContextResult,
		LeadingCollectionItemSize,
		FlooredLeadingColumns
	})
	local UseResult3 = ReactModule.useCallback(function(p2)
		-- upvalues: FlooredTrailingColumns (copy), UseContextResult (copy), TrailingCollectionItemSize (copy)
		return FlooredTrailingColumns / UseContextResult.getItemsPerRow[TrailingCollectionItemSize](p2)
	end, {
		UseContextResult,
		TrailingCollectionItemSize,
		FlooredTrailingColumns
	})
	local UseResult4 = ReactModule.useCallback(function(p2): number
		-- upvalues: UseResult2 (copy), UseResult3 (copy)
		return 1 - UseResult2(p2) - UseResult3(p2)
	end, { UseResult2, UseResult3 })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), IsNewFlooredLeadingColumnsBelow (copy), ReactModule (upval), cloneSlotElement (upval)
		local function getExtraLocalProps(SideMargin)
			-- upvalues: p1 (upval), IsNewFlooredLeadingColumnsBelow (upval)
			return {
				appCompositionEnabled = true,
				scrollViewPositionChangedSignal = p1.scrollViewPositionChangedSignal,
				verticalScrollingFrameRef = p1.verticalScrollingFrameRef,
				startRow = p1.startRow,
				numUpdatesToDelayImpressions = p1.numUpdatesToDelayImpressions,
				index = p1.index,
				selectionOrderBase = p1.selectionOrderBase,
				sideMargin = SideMargin,
				pageSideMargin = if IsNewFlooredLeadingColumnsBelow then nil else p1.pageSideMargin,
				shouldUseFrameBoundsForImpressions = if IsNewFlooredLeadingColumnsBelow then true else nil,
				respectClipAncestors = if IsNewFlooredLeadingColumnsBelow then true else nil
			}
		end
		
		local T = {}
		local CloneSlotElementResult = nil
		
		if IsNewFlooredLeadingColumnsBelow then
			local Leading = p1.leading
			local ExtraLocalProps = getExtraLocalProps(0)
			CloneSlotElementResult = cloneSlotElement(Leading, ExtraLocalProps)
		else
			CloneSlotElementResult = nil
		end
		T.leading = CloneSlotElementResult
		local Content = p1.content
		local ExtraLocalProps = getExtraLocalProps(nil)
		T.content = cloneSlotElement(Content, ExtraLocalProps)
		local CloneSlotElementResult1 = nil
		
		if IsNewFlooredLeadingColumnsBelow then
			local Trailing = p1.trailing
			local ExtraLocalProps1 = getExtraLocalProps(0)
			CloneSlotElementResult1 = cloneSlotElement(Trailing, ExtraLocalProps1)
		else
			CloneSlotElementResult1 = nil
		end
		T.trailing = CloneSlotElementResult1
		
		return T
	end, {
		p1.leading, p1.content, p1.trailing, IsNewFlooredLeadingColumnsBelow,
		p1.scrollViewPositionChangedSignal, p1.verticalScrollingFrameRef,
		p1.startRow, p1.numUpdatesToDelayImpressions, p1.index,
		p1.selectionOrderBase, p1.pageSideMargin
	})
	
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		testId = p1.testId or "--sdui-collection-slots-layout"
	}, {
		Row = ReactModule.createElement(View, {
			tag = "size-full-0 auto-y",
			ref = UseResult1,
			onAbsoluteSizeChanged = UseResult
		}, {
			Leading = if IsNewFlooredLeadingColumnsBelow and FlooredLeadingColumns > 0 then ReactModule.createElement(LayoutSlot, {
				name = "leading",
				clipTag = "clip",
				tag = "col align-y-center",
				layoutBinding = MapResult,
				parentStore = UseContextResult,
				getColumnFraction = UseResult2
			}, { Item = UseMemoResult.leading }) else nil,
			Content = ReactModule.createElement(LayoutSlot, {
				name = "content",
				tag = "col auto-y",
				layoutBinding = MapResult,
				parentStore = UseContextResult,
				getColumnFraction = if IsNewFlooredLeadingColumnsBelow then UseResult4 else nil,
				clipTag = if IsNewFlooredLeadingColumnsBelow then "auto-y clip" else "auto-y",
				overflowClipTag = if IsNewFlooredLeadingColumnsBelow then "clip" else nil,
				verticalOverflow = if p1.enableHoverOverflow then 500 else nil
			}, { Item = UseMemoResult.content }),
			Trailing = if IsNewFlooredLeadingColumnsBelow and FlooredTrailingColumns > 0 then ReactModule.createElement(LayoutSlot, {
				name = "trailing",
				clipTag = "clip",
				tag = "col align-y-center",
				layoutBinding = MapResult,
				parentStore = UseContextResult,
				getColumnFraction = UseResult3
			}, { Item = UseMemoResult.trailing }) else nil
		})
	})
end)