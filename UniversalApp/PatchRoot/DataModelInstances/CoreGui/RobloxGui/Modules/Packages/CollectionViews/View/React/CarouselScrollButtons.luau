local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ControlState = FoundationModule.Enums.ControlState
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local MemoResult = TypedReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), ControlState (copy), TypedReactModule (copy), FoundationModule (copy), IconName (copy), IconSize (copy)
	local OnScrollButtonEnterFunction = Frame.onScrollButtonEnter
	local OnScrollButtonLeaveFunction = Frame.onScrollButtonLeave
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-1000 radius-circle bg-over-media-100",
		AnchorPoint = Frame.AnchorPoint,
		Position = Frame.Position,
		Visible = Frame.Visible,
		onStateChanged = function(Hover)
			-- upvalues: ControlState (upval), OnScrollButtonEnterFunction (copy), OnScrollButtonLeaveFunction (copy)
			if Hover == ControlState.Hover or Hover == ControlState.Pressed then
				if OnScrollButtonEnterFunction then
					OnScrollButtonEnterFunction()
					
					return
				end
			elseif OnScrollButtonLeaveFunction then
				OnScrollButtonLeaveFunction()
			end
		end,
		onActivated = Frame.onActivated
	}, {
		Icon = TypedReactModule.createElement(FoundationModule.Icon, {
			name = if Frame.isLeft then IconName.ChevronLargeLeft else IconName.ChevronLargeRight,
			size = IconSize.Large,
			style = UseTokensFunction().Color.Content.Emphasis,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5)
		})
	})
end)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), MemoResult (copy)
	local ButtonOffsetFromEdge = p1.buttonOffsetFromEdge or 0
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(false)
	
	local function _(p2)
		-- upvalues: UseBindingResult (copy)
		return UseBindingResult:map(function(p3)
			-- upvalues: p2 (copy)
			return p2 and p3
		end)
	end
	
	local IsLeftEnabled = p1.isLeftEnabled
	local MapResult = UseBindingResult:map(function(p2)
		-- upvalues: IsLeftEnabled (copy)
		return IsLeftEnabled and p2
	end)
	local IsRightEnabled = p1.isRightEnabled
	local config = {
		left = MapResult,
		right = UseBindingResult:map(function(p2)
			-- upvalues: IsRightEnabled (copy)
			return IsRightEnabled and p2
		end)
	}
	
	return TypedReactModule.createElement("Frame", {
		AnchorPoint = p1.anchorPoint,
		Position = p1.position,
		Size = p1.size,
		ZIndex = p1.zIndex or 10,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		[TypedReactModule.Event.MouseEnter] = function()
			-- upvalues: UseBindingResult2 (copy)
			UseBindingResult2(true)
		end,
		[TypedReactModule.Event.MouseLeave] = function()
			-- upvalues: UseBindingResult2 (copy)
			UseBindingResult2(false)
		end
	}, {
		LeftScrollButton = TypedReactModule.createElement(MemoResult, {
			isLeft = true,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, ButtonOffsetFromEdge, 0.5, 0),
			Visible = config.left,
			onScrollButtonEnter = p1.onScrollButtonEnter,
			onScrollButtonLeave = p1.onScrollButtonLeave,
			onActivated = p1.scrollLeft
		}),
		RightScrollButton = TypedReactModule.createElement(MemoResult, {
			isLeft = false,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -ButtonOffsetFromEdge, 0.5, 0),
			Visible = config.right,
			onScrollButtonEnter = p1.onScrollButtonEnter,
			onScrollButtonLeave = p1.onScrollButtonLeave,
			onActivated = p1.scrollRight
		})
	})
end)