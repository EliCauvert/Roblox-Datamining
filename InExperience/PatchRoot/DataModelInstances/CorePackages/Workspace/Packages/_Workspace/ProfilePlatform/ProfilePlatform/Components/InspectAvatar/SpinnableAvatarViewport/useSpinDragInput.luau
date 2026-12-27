local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ReactModule = require(ProfilePlatform.Parent.React)
local _ = require(script.Parent.Parent.AvatarSpin.AvatarSpinPhysics)
local GetInspectAvatarSpinIntroStoreModule = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)

return function(p1)
	-- upvalues: ReactModule (copy), GetInspectAvatarSpinIntroStoreModule (copy)
	local PhysicsRef = p1.physicsRef
	local DragRef = p1.dragRef
	local WasThrownRef = p1.wasThrownRef
	local IsClosing = p1.isClosing
	local UserInputService = p1.userInputService
	local ClockFunction = p1.clock
	local SetFocusedIdFunction = p1.setFocusedId
	local SetShowHintFunction = p1.setShowHint
	local UseRefResult = ReactModule.useRef(p1.onTap)
	UseRefResult.current = p1.onTap
	local UseRefResult1 = ReactModule.useRef(p1.onSpinStarted)
	UseRefResult1.current = p1.onSpinStarted
	local UseResult = ReactModule.useCallback(function(Layer, Input)
		-- upvalues: DragRef (copy), PhysicsRef (copy), IsClosing (copy), ClockFunction (copy)
		if DragRef.current or not PhysicsRef.current or IsClosing then return end
		local IsUserInputTypeMatch = Input.UserInputType == Enum.UserInputType.Touch
		
		if IsUserInputTypeMatch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
			DragRef.current = {
				isSpinning = false,
				hasMoved = false,
				input = Input,
				isTouch = IsUserInputTypeMatch,
				startX = Input.Position.X,
				startTime = ClockFunction(),
				startPosition = Vector2.new(Input.Position.X, Input.Position.Y),
				layer = Layer
			}
			
			return
		end
	end, { IsClosing, ClockFunction })
	ReactModule.useEffect(function()
		-- upvalues: DragRef (copy), PhysicsRef (copy), WasThrownRef (copy), ClockFunction (copy), UserInputService (copy), SetFocusedIdFunction (copy), SetShowHintFunction (copy), GetInspectAvatarSpinIntroStoreModule (upval), UseRefResult1 (copy), UseRefResult (copy)
		local function _(Current, Input, UserInputType): boolean
			return if Current.isTouch then Input == Current.input else Input.UserInputType == UserInputType
		end
		
		local _ = function(p2)
			-- upvalues: DragRef (upval), PhysicsRef (upval), WasThrownRef (upval), ClockFunction (upval)
			DragRef.current = nil
			local Current = PhysicsRef.current
			
			if p2.isSpinning and Current then
				WasThrownRef.current = true
				Current:dragEnd(ClockFunction())
			end
		end
		
		local InputChangedConnection = UserInputService.InputChanged:Connect(function(Input)
			-- upvalues: DragRef (upval), PhysicsRef (upval), UserInputService (upval), WasThrownRef (upval), ClockFunction (upval), SetFocusedIdFunction (upval), SetShowHintFunction (upval), GetInspectAvatarSpinIntroStoreModule (upval), UseRefResult1 (upval)
			local Current = DragRef.current
			local Current1 = PhysicsRef.current
			
			if Current and Current1 then
				local MouseMovement = Enum.UserInputType.MouseMovement
				
				if if Current.isTouch then Input == Current.input else Input.UserInputType == MouseMovement then
					if Current.isTouch or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
						local X = Input.Position.X
						
						if Current.isSpinning then
							Current1:dragMove(X, ClockFunction())
							
							return
						end
						if (Vector2.new(X, Input.Position.Y) - Current.startPosition).Magnitude >= 6 then
							Current.hasMoved = true
						end
						if math.abs(X - Current.startX) < 6 then return end
						Current.isSpinning = true
						SetFocusedIdFunction(nil)
						SetShowHintFunction(false)
						GetInspectAvatarSpinIntroStoreModule(false).markDragged()
						Current1:dragStart(Current.startX, Current.startTime)
						Current1:dragMove(X, ClockFunction())
						local CurrentFunction: () -> () = UseRefResult1.current
						
						if CurrentFunction then
							CurrentFunction()
						end
						return
					else
						DragRef.current = nil
						local Current2 = PhysicsRef.current
						
						if Current.isSpinning and Current2 then
							WasThrownRef.current = true
							Current2:dragEnd(ClockFunction())
						end
						return
					end
				end
			end
		end)
		local InputEndedConnection = UserInputService.InputEnded:Connect(function(Input)
			-- upvalues: DragRef (upval), PhysicsRef (upval), WasThrownRef (upval), ClockFunction (upval), UseRefResult (upval)
			local Current = DragRef.current
			
			if Current then
				local MouseButton1 = Enum.UserInputType.MouseButton1
				
				if if Current.isTouch then Input == Current.input else Input.UserInputType == MouseButton1 then
					DragRef.current = nil
					local Current1 = PhysicsRef.current
					
					if Current.isSpinning and Current1 then
						WasThrownRef.current = true
						Current1:dragEnd(ClockFunction())
					end
					if not Current.isSpinning and not Current.hasMoved then
						UseRefResult.current(Current)
					end
					return
				end
			end
		end)
		local WindowFocusReleasedConnection = UserInputService.WindowFocusReleased:Connect(function()
			-- upvalues: DragRef (upval), PhysicsRef (upval), WasThrownRef (upval), ClockFunction (upval)
			local Current = DragRef.current
			
			if Current then
				DragRef.current = nil
				local Current1 = PhysicsRef.current
				
				if Current.isSpinning and Current1 then
					WasThrownRef.current = true
					Current1:dragEnd(ClockFunction())
				end
			end
		end)
		
		return function()
			-- upvalues: InputChangedConnection (copy), InputEndedConnection (copy), WindowFocusReleasedConnection (copy), DragRef (upval), PhysicsRef (upval), WasThrownRef (upval), ClockFunction (upval)
			InputChangedConnection:Disconnect()
			InputEndedConnection:Disconnect()
			WindowFocusReleasedConnection:Disconnect()
			local Current = DragRef.current
			
			if Current then
				DragRef.current = nil
				local Current1 = PhysicsRef.current
				
				if Current.isSpinning and Current1 then
					WasThrownRef.current = true
					Current1:dragEnd(ClockFunction())
				end
			end
		end
	end, {
		UserInputService,
		ClockFunction,
		SetFocusedIdFunction,
		SetShowHintFunction
	})
	
	return { onInputBegan = UseResult }
end