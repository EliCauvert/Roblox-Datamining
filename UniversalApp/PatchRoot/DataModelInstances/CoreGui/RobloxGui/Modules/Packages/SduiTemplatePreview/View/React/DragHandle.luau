local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ControlState = FoundationModule.Enums.ControlState
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local View = FoundationModule.View
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local StateLayer = { affordance = StateLayerAffordance.None }
local Selection = { Selectable = false }

return TypedReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), ControlState (copy), View (copy), StateLayer (copy), Selection (copy)
	local UseTokensResult = UseTokensFunction()
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(false)
	local UseRefResult = TypedReactModule.useRef(false)
	local UseRefResult1 = TypedReactModule.useRef(false)
	local UseRefResult2 = TypedReactModule.useRef(nil)
	local UseRefResult3 = TypedReactModule.useRef(p1.onDrag)
	UseRefResult3.current = p1.onDrag
	local EmphasisColor3 = UseTokensResult.Color.System.Emphasis.Color3
	local DefaultColor3 = UseTokensResult.Color.Stroke.Default.Color3
	
	return TypedReactModule.createElement(View, {
		ZIndex = 10,
		Size = UDim2.new(0, 12, 1, 0),
		onStateChanged = TypedReactModule.useCallback(function(Hover)
			-- upvalues: UseRefResult (copy), ControlState (upval), UseBindingResult2 (copy), UseRefResult1 (copy)
			UseRefResult.current = Hover == ControlState.Hover or Hover == ControlState.Pressed
			UseBindingResult2(UseRefResult.current or UseRefResult1.current)
		end, { UseBindingResult2 }),
		stateLayer = StateLayer,
		selection = Selection,
		LayoutOrder = p1.layoutOrder
	}, {
		DragDetector = TypedReactModule.createElement("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			[TypedReactModule.Event.DragStart] = TypedReactModule.useCallback(function(_, Current)
				-- upvalues: UseRefResult2 (copy), UseRefResult1 (copy), UseBindingResult2 (copy)
				UseRefResult2.current = Current
				UseRefResult1.current = true
				UseBindingResult2(true)
			end, { UseBindingResult2 }),
			[TypedReactModule.Event.DragContinue] = TypedReactModule.useCallback(function(_, Current)
				-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy)
				local Current1 = UseRefResult2.current
				
				if Current1 ~= nil then
					UseRefResult2.current = Current
					UseRefResult3.current(Current.X - Current1.X)
				end
			end, {}),
			[TypedReactModule.Event.DragEnd] = TypedReactModule.useCallback(function()
				-- upvalues: UseRefResult2 (copy), UseRefResult1 (copy), UseBindingResult2 (copy), UseRefResult (copy)
				UseRefResult2.current = nil
				UseRefResult1.current = false
				UseBindingResult2(UseRefResult.current)
			end, { UseBindingResult2 })
		}),
		Grip = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ZIndex = 10,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(3, 48),
			BackgroundColor3 = UseBindingResult:map(function(p2)
				-- upvalues: EmphasisColor3 (copy), DefaultColor3 (copy)
				return if p2 then EmphasisColor3 else DefaultColor3
			end)
		}, {
			Corner = TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) })
		})
	})
end)