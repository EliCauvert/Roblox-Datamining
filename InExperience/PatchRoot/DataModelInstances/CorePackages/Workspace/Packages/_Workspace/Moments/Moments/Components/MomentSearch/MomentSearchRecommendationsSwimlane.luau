-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local CollectionViewsModule = require(Parent.CollectionViews)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UsePreferredInputModule = require(Moments.Hooks.usePreferredInput)
local ScrollView = FoundationModule.ScrollView
local View = FoundationModule.View
local Enums = FoundationModule.Enums
local CarouselScrollButtons = CollectionViewsModule.CarouselScrollButtons

local function updateScrollAvailability(ScrollFrame)
	local Largest = math.max(0, ScrollFrame.AbsoluteCanvasSize.X - ScrollFrame.AbsoluteWindowSize.X)
	
	return ScrollFrame.CanvasPosition.X > 1, Largest > 1 and ScrollFrame.CanvasPosition.X < Largest - 1
end

return function(Frame)
	-- upvalues: FoundationModule (copy), UsePreferredInputModule (copy), ReactModule (copy), View (copy), ScrollView (copy), Enums (copy), CarouselScrollButtons (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local IsUsePreferredInputModuleResultMatch = UsePreferredInputModule() == Enum.PreferredInput.KeyboardAndMouse
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), IsUsePreferredInputModuleResultMatch (copy), UseStateResult2 (copy), UseStateResult2_1 (copy)
		local Current = UseRefResult.current
		
		if IsUsePreferredInputModuleResultMatch and Current ~= nil then
			local Largest = math.max(0, Current.AbsoluteCanvasSize.X - Current.AbsoluteWindowSize.X)
			local IsXBelow: boolean = Largest > 1 and Current.CanvasPosition.X < Largest - 1
			UseStateResult2(Current.CanvasPosition.X > 1)
			UseStateResult2_1(IsXBelow)
		else
			UseStateResult2(false)
			UseStateResult2_1(false)
		end
	end, { IsUsePreferredInputModuleResultMatch })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.CanvasPosition = Vector2.new(math.max(0, Current.CanvasPosition.X - math.max(1, Current.AbsoluteWindowSize.X * 0.85)), Current.CanvasPosition.Y)
			UseResult()
		end
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.CanvasPosition = Vector2.new(math.min(math.max(0, Current.AbsoluteCanvasSize.X - Current.AbsoluteWindowSize.X), Current.CanvasPosition.X + math.max(1, Current.AbsoluteWindowSize.X * 0.85)), Current.CanvasPosition.Y)
			UseResult()
		end
	end, { UseResult })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		UseResult()
	end, { UseResult, Frame.children })
	
	return ReactModule.createElement(View, {
		testId = "--moments-search-recommended-swimlane",
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.new(1, 0, 0, 200)
	}, {
		Scroll = ReactModule.createElement(ScrollView, {
			tag = "size-full",
			scrollingFrameRef = UseRefResult,
			onAbsoluteSizeChanged = function(_)
				-- upvalues: UseResult (copy)
				UseResult()
			end,
			onAbsoluteCanvasSizeChanged = function(_)
				-- upvalues: UseResult (copy)
				UseResult()
			end,
			onCanvasPositionChanged = function(_)
				-- upvalues: UseResult (copy)
				UseResult()
			end,
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = Frame.gap,
				SortOrder = Enum.SortOrder.LayoutOrder
			},
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.X,
				CanvasSize = UDim2.new(),
				ScrollingDirection = Enum.ScrollingDirection.X,
				scrollBarVisibility = Enums.Visibility.None
			}
		}, Frame.children),
		ScrollButtons = if IsUsePreferredInputModuleResultMatch then ReactModule.createElement(CarouselScrollButtons, {
			ZIndex = 10,
			handleScrollLeft = UseResult1,
			handleScrollRight = UseResult2,
			leftScrollingEnabled = UseStateResult,
			rightScrollingEnabled = UseStateResult1,
			Size = UDim2.fromScale(1, 1),
			buttonOffsetFromEdge = UseTokensResult.Size.Size_200
		}) else nil
	})
end