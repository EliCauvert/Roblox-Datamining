local Parent = script:FindFirstAncestor("PageRuntime").Parent
local UseInputStoreModule = require(Parent.Adaptivity.View.React.useInputStore)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local ShouldShowScrollbarModule = require(Parent.PageRuntime.shouldShowScrollbar)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

local function _(Size, LayoutOrder)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = Size,
		LayoutOrder = LayoutOrder
	})
end

return TypedReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseInputStoreModule (copy), SignalsReactModule (copy), TypedReactModule (copy), ShouldShowScrollbarModule (copy), FoundationModule (copy)
	local ScrollStore = p1.scrollStore
	local TopPadding: number = p1.topPadding
	local ChromeDisplacement = p1.chromeDisplacement
	local Geometry = p1.geometry
	local UseTokensResult = UseTokensFunction()
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(UseInputStoreModule().getLastInputMode)
	local ScrollBarThickness = p1.scrollBarThickness
	local ClipExtension = p1.clipExtension
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: ClipExtension (copy), ChromeDisplacement (copy), TopPadding (copy), TypedReactModule (upval)
		return if ClipExtension == nil then if ChromeDisplacement == nil then UDim2.new(1, 0, 0, TopPadding) else ChromeDisplacement:map(function(p2): UDim2
			-- upvalues: TopPadding (upval)
			return UDim2.new(1, 0, 0, TopPadding + p2)
		end) elseif ChromeDisplacement == nil then ClipExtension:map(function(p2): UDim2
			-- upvalues: TopPadding (upval)
			return UDim2.new(1, 0, 0, TopPadding + p2)
		end) else TypedReactModule.joinBindings({ ClipExtension, ChromeDisplacement }):map(function(Entry): UDim2
			-- upvalues: TopPadding (upval)
			return UDim2.new(1, 0, 0, TopPadding + Entry[1] + Entry[2])
		end)
	end, { ClipExtension, ChromeDisplacement, TopPadding })
	local IsFillsParent = p1.fillsParent == true
	
	return TypedReactModule.createElement("ScrollingFrame", {
		Position = TypedReactModule.useMemo(function()
			-- upvalues: ClipExtension (copy)
			return if ClipExtension == nil then nil else ClipExtension:map(function(p2): UDim2
				return UDim2.fromOffset(0, -p2)
			end)
		end, { ClipExtension }),
		Size = TypedReactModule.useMemo(function()
			-- upvalues: ClipExtension (copy)
			return if ClipExtension == nil then nil else ClipExtension:map(function(YOffset): UDim2
				return UDim2.new(1, 0, 1, YOffset)
			end)
		end, { ClipExtension }) or (if IsFillsParent then UDim2.fromScale(1, 1) else UDim2.fromScale(1, 0)),
		AutomaticSize = Enum.AutomaticSize.None,
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex,
		AutoLocalize = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.fromScale(1, 0),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollingEnabled = TypedReactModule.useMemo(function()
			-- upvalues: UseSignalBindingResult (copy)
			return UseSignalBindingResult:map(function(p2): boolean
				return p2 == "Cursor"
			end)
		end, { UseSignalBindingResult }),
		Selectable = false,
		ClipsDescendants = true,
		ScrollBarThickness = TypedReactModule.useMemo(function()
			-- upvalues: ScrollBarThickness (copy), ShouldShowScrollbarModule (upval)
			return if ScrollBarThickness == nil then if ShouldShowScrollbarModule() then 4 else 0 else ScrollBarThickness
		end, { ScrollBarThickness }),
		VerticalScrollBarInset = Enum.ScrollBarInset.None,
		ScrollBarImageColor3 = UseTokensResult.Color.Shift.Shift_400.Color3,
		ScrollBarImageTransparency = 0,
		ElasticBehavior = Enum.ElasticBehavior.Always,
		[TypedReactModule.Change.CanvasPosition] = ScrollStore.setCanvasPositionFromScrollingFrame,
		[TypedReactModule.Change.AbsoluteCanvasSize] = ScrollStore.setExtentsFromScrollingFrame,
		[TypedReactModule.Change.AbsoluteWindowSize] = ScrollStore.setExtentsFromScrollingFrame,
		ref = ScrollStore.setScrollingFrame,
		[TypedReactModule.Tag] = "data-testid=PageScroller"
	}, {
		FlexItem = if IsFillsParent then nil else TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
		Canvas = TypedReactModule.createElement(FoundationModule.View, {
			testId = "PageCanvas",
			tag = `col size-full-0 auto-y {p1.tag or ""}`,
			AnchorPoint = Geometry.AnchorPoint,
			Position = Geometry.Position,
			padding = Geometry.padding,
			sizeConstraint = Geometry.sizeConstraint
		}, {
			TopSpacer = if TopPadding > 0 or (ChromeDisplacement ~= nil or ClipExtension ~= nil) then TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 1,
				Size = UseMemoResult
			}) else nil,
			Content = TypedReactModule.createElement(FoundationModule.View, { tag = "col size-full-0 auto-y", LayoutOrder = 2 }, p1.children),
			BottomSpacer = if p1.bottomPadding > 0 then TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 3,
				Size = UDim2.new(1, 0, 0, p1.bottomPadding)
			}) else nil
		})
	})
end)