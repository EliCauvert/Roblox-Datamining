local Parent = script:FindFirstAncestor("AppShell").Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local TrackPaneDragModule = require(script.Parent.trackPaneDrag)
local UserInputService = game:GetService("UserInputService")
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens

local function line(BackgroundColor3, BackgroundTransparency)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Active = false,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.fromScale(0.5, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = BackgroundColor3,
		BackgroundTransparency = BackgroundTransparency
	})
end

local function VisualPaneResizer(p1)
	-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), line (copy)
	local UseTokensResult = UseTokensFunction()
	
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = false,
		Position = p1.position,
		Size = UDim2.new(0, p1.hitWidth, 1, 0),
		ZIndex = p1.zIndex
	}, {
		Line = line(UseTokensResult.Color.Stroke.Emphasis.Color3, UseTokensResult.Color.Stroke.Emphasis.Transparency)
	})
end

local function InteractivePaneResizer(Current)
	-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), TrackPaneDragModule (copy), UserInputService (copy), line (copy)
	local UseTokensResult = UseTokensFunction()
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(false)
	local UseRefResult = TypedReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = TypedReactModule.useRef(false)
	local UseRefResult2 = TypedReactModule.useRef(false)
	
	local function _()
		-- upvalues: UseBindingResult2 (copy), UseRefResult1 (copy), UseRefResult2 (copy)
		UseBindingResult2(UseRefResult1.current or UseRefResult2.current)
	end
	
	local UseRefResult3 = TypedReactModule.useRef(nil)
	TypedReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy)
		return function()
			-- upvalues: UseRefResult3 (upval)
			local CurrentFunction: () -> () = UseRefResult3.current
			
			if CurrentFunction then
				CurrentFunction()
			end
		end
	end, {})
	
	return TypedReactModule.createElement("TextButton", {
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = true,
		Position = Current.position,
		Size = UDim2.new(0, Current.hitWidth, 1, 0),
		ZIndex = Current.zIndex,
		[TypedReactModule.Event.InputBegan] = TypedReactModule.useCallback(function(_, Input)
			-- upvalues: UseRefResult1 (copy), UseBindingResult2 (copy), UseRefResult2 (copy), UseRefResult3 (copy), TrackPaneDragModule (upval), UserInputService (upval), UseRefResult (copy)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				UseRefResult1.current = true
				UseBindingResult2(UseRefResult1.current or UseRefResult2.current)
				UseRefResult3.current = TrackPaneDragModule(Input, UserInputService.InputChanged, {
					onDrag = function(p1)
						-- upvalues: UseRefResult (upval)
						local OnDragFunction: (any) -> () = UseRefResult.current.onDrag
						
						if OnDragFunction then
							OnDragFunction(p1)
						end
					end,
					onEnd = function()
						-- upvalues: UseRefResult3 (upval), UseRefResult1 (upval), UseBindingResult2 (upval), UseRefResult2 (upval), UseRefResult (upval)
						UseRefResult3.current = nil
						UseRefResult1.current = false
						UseBindingResult2(UseRefResult1.current or UseRefResult2.current)
						local OnDragEndFunction: () -> () = UseRefResult.current.onDragEnd
						
						if OnDragEndFunction then
							OnDragEndFunction()
						end
					end
				})
				
				return
			end
		end, {}),
		[TypedReactModule.Event.MouseEnter] = function()
			-- upvalues: UseRefResult2 (copy), UseBindingResult2 (copy), UseRefResult1 (copy)
			UseRefResult2.current = true
			UseBindingResult2(UseRefResult1.current or UseRefResult2.current)
		end,
		[TypedReactModule.Event.MouseLeave] = function()
			-- upvalues: UseRefResult2 (copy), UseBindingResult2 (copy), UseRefResult1 (copy)
			UseRefResult2.current = false
			UseBindingResult2(UseRefResult1.current or UseRefResult2.current)
		end
	}, {
		Line = line(UseBindingResult:map(function(p1)
			-- upvalues: UseTokensResult (copy)
			return if p1 then UseTokensResult.Color.System.Emphasis.Color3 else UseTokensResult.Color.Stroke.Emphasis.Color3
		end), (UseBindingResult:map(function(p1)
			-- upvalues: UseTokensResult (copy)
			return if p1 then UseTokensResult.Color.System.Emphasis.Transparency else UseTokensResult.Color.Stroke.Emphasis.Transparency
		end)))
	})
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), InteractivePaneResizer (copy), VisualPaneResizer (copy)
	return if p1.isInteractive then TypedReactModule.createElement(InteractivePaneResizer, p1) else TypedReactModule.createElement(VisualPaneResizer, p1)
end)