-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CollectionViewsModule = require(Parent.CollectionViews)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiSharedContentModule = require(Parent.SduiSharedContent)
local SignalsReactModule = require(Parent.SignalsReact)
local UsePreferredTextSizeLineBudgetFunction = require(Parent.SduiSharedUtilities).usePreferredTextSizeLineBudget
local FFlagSduiPreferredTextSizeLineBudgets = require(Parent.SharedFlags).FFlagSduiPreferredTextSizeLineBudgets
local _UDim = UDim.new(0.5625, 48)

return ReactModule.memo(function(p1)
	-- upvalues: FoundationModule (copy), CollectionViewsModule (copy), SignalsReactModule (copy), ReactModule (copy), FFlagSduiPreferredTextSizeLineBudgets (copy), UsePreferredTextSizeLineBudgetFunction (copy), _UDim (copy), SduiCoreSystemModule (copy), SduiSharedContentModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local Scale = UseTokensResult.Config.UI.Scale
	local UseCollectionLayoutResult = CollectionViewsModule.useCollectionLayout(p1.collectionItemSize)
	local ItemsPerRow = UseCollectionLayoutResult.itemsPerRow
	local Gutter = UseCollectionLayoutResult.gutter
	local VerticalGap = UseCollectionLayoutResult.verticalGap
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(UseCollectionLayoutResult.getContainerWidth)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UsePreferredTextSizeLineBudgetResult = if FFlagSduiPreferredTextSizeLineBudgets then UsePreferredTextSizeLineBudgetFunction(p1.preferredTextSizeLineCount) else 0
	local ItemHeightFromWidth = p1.itemHeightFromWidth or _UDim
	local Largest = math.max(0, (math.floor(p1.rowCount or 3)))
	local Size400 = if p1.headerComponent then UseTokensResult.Size.Size_400 else 0
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Size400 (copy)
		return {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, Size400)
		}
	end, { Size400 })
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy)
		UseBindingResult2(Frame.AbsoluteSize.X)
	end, { UseBindingResult2 })
	local UseMemoResult1, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), UseBindingResult (copy), UseSignalBindingResult (copy), CollectionViewsModule (upval), ItemsPerRow (copy), Gutter (copy), ItemHeightFromWidth (copy), Scale (copy), UsePreferredTextSizeLineBudgetResult (copy), Largest (copy), VerticalGap (copy)
		local MapResult = ReactModule.joinBindings({
			measured = UseBindingResult,
			container = UseSignalBindingResult
		}):map(function(p2): number
			-- upvalues: CollectionViewsModule (upval), ItemsPerRow (upval), Gutter (upval), ItemHeightFromWidth (upval), Scale (upval), UsePreferredTextSizeLineBudgetResult (upval)
			return (math.max(0, CollectionViewsModule.calculateItemWidth(ItemsPerRow, Gutter, 0, if p2.measured > 0 then p2.measured else p2.container, 0) * ItemHeightFromWidth.Scale + ItemHeightFromWidth.Offset * Scale + UsePreferredTextSizeLineBudgetResult))
		end)
		local _UDim = UDim.new(1 / ItemsPerRow, (math.floor(-Gutter * (ItemsPerRow - 1) / ItemsPerRow)))
		
		return MapResult:map(function(Offset): UDim2
			-- upvalues: _UDim (copy)
			return UDim2.new(_UDim, UDim.new(0, Offset))
		end), MapResult:map(function(Value: number): UDim2
			-- upvalues: Largest (upval), VerticalGap (upval)
			return UDim2.new(1, 0, 0, Largest * math.floor(Value) + math.max(0, Largest - 1) * VerticalGap)
		end)
	end, {
		UseBindingResult, UseSignalBindingResult, ItemsPerRow, Gutter,
		ItemHeightFromWidth, Scale, UsePreferredTextSizeLineBudgetResult, Largest,
		VerticalGap
	})
	
	if Largest == 0 then
		return nil
	end
	local HeaderComponent = p1.headerComponent
	local ItemPlaceholderComponent = p1.itemPlaceholderComponent
	local TransparencyBinding = p1.transparencyBinding
	
	if TransparencyBinding then
		local Data = { transparencyBinding = TransparencyBinding }
		
		if HeaderComponent then
			HeaderComponent = SduiCoreSystemModule.cloneWithLocalProps(HeaderComponent, Data)
		end
		if ItemPlaceholderComponent then
			ItemPlaceholderComponent = SduiCoreSystemModule.cloneWithLocalProps(ItemPlaceholderComponent, Data)
		end
	end
	local ItemPlaceholderComponent1 = ItemPlaceholderComponent or ReactModule.createElement(SduiSharedContentModule.SduiPlaceholderTile, {
		imageAspectRatio = 1.7777777777777777,
		transparencyBinding = TransparencyBinding
	})
	local Data1 = {
		Layout = ReactModule.createElement("UIGridLayout", {
			CellSize = UseMemoResult1,
			CellPadding = UDim2.fromOffset(Gutter, VerticalGap),
			FillDirectionMaxCells = ItemsPerRow,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	
	for i = 1, Largest * ItemsPerRow do
		Data1[`Placeholder{i}`] = ItemPlaceholderComponent1
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y",
		backgroundStyle = UseTokensResult.Color.None,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		ZIndex = p1.zIndex,
		testId = p1.testId,
		layout = UseMemoResult
	}, {
		HeaderContainer = if HeaderComponent then ReactModule.createElement(FoundationModule.View, {
			tag = "col align-x-center size-full-0 auto-y",
			LayoutOrder = 1,
			backgroundStyle = UseTokensResult.Color.None
		}, { Header = HeaderComponent }) else nil,
		Grid = ReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 2,
			backgroundStyle = UseTokensResult.Color.None,
			Size = UseMemoResult2,
			onAbsoluteSizeChanged = UseResult
		}, Data1)
	})
end)