-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script:FindFirstAncestor("UserTile").Parent
local ReactModule = require(Parent.React)
local HoldDetector = require(Parent.HoldToPlay).HoldDetector
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local InputHandlersModule = require(Parent.InputHandlers)
local _ = require(Parent.FocusNavigationUtils)
local Data = {
	primary = Enum.KeyCode.ButtonA,
	secondary = Enum.KeyCode.ButtonX
}

return function(p1)
	-- upvalues: ReactModule (copy), Data (copy), InputHandlersModule (copy), ReactFocusNavigationModule (copy), HoldDetector (copy)
	local TileRef = p1.tileRef
	local Buttons = p1.buttons
	local OnTileActivatedFunction = p1.onTileActivated
	local UseRefResult = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), p1 (copy)
		UseRefResult.current = Current
		
		if p1.setDisabledForHold then
			p1.setDisabledForHold(Current)
		end
	end, { p1.setDisabledForHold })
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: Buttons (copy)
		if Buttons then
			return Buttons[#Buttons], Buttons[#Buttons - 1]
		else
			return nil, nil
		end
	end, { Buttons })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), OnTileActivatedFunction (copy)
		if not UseRefResult.current then
			OnTileActivatedFunction()
		end
	end, { OnTileActivatedFunction })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy)
		if UseMemoResult and UseMemoResult.onActivated then
			UseMemoResult.onActivated()
		end
	end, { UseMemoResult })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult2 (copy)
		if UseMemoResult2 and UseMemoResult2.onActivated then
			UseMemoResult2.onActivated()
		end
	end, { UseMemoResult2 })
	local UseMemoResult1, UseMemoResult2_1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult2 (copy), Data (upval), InputHandlersModule (upval), UseResult3 (copy)
		local FocusEventName = if UseMemoResult2 then UseMemoResult2.focusEventName else nil
		
		if FocusEventName then
			return { [Data.secondary] = FocusEventName }, {
				[FocusEventName] = { handler = InputHandlersModule.onRelease(UseResult3) }
			}
		else
			return {}, {}
		end
	end, { UseMemoResult2, UseResult3 })
	local UseEventHandlerMapResult = ReactFocusNavigationModule.useEventHandlerMap(UseMemoResult2_1, (ReactFocusNavigationModule.useEventMap(UseMemoResult1)))
	ReactModule.useEffect(function()
		-- upvalues: UseEventHandlerMapResult (copy), TileRef (copy)
		if UseEventHandlerMapResult and TileRef then
			UseEventHandlerMapResult(TileRef.current)
		end
		return function()
			-- upvalues: UseEventHandlerMapResult (upval)
			UseEventHandlerMapResult(nil)
		end
	end, { UseEventHandlerMapResult, TileRef })
	ReactModule.useEffect(function()
		-- upvalues: TileRef (copy), UseRefResult (copy), p1 (copy), Data (upval)
		if not TileRef then return end
		local Current = TileRef.current
		
		if not Current then return end
		local SelectionLostConnection = Current.SelectionLost:Connect(function()
			-- upvalues: UseRefResult (upval), p1 (upval)
			if not UseRefResult.current then return end
			UseRefResult.current = false
			
			if p1.setDisabledForHold then
				p1.setDisabledForHold(false)
			end
		end)
		local InputBeganConnection = Current.InputBegan:Connect(function(Input)
			-- upvalues: Data (upval), UseRefResult (upval), p1 (upval)
			local UserInputType = Input.UserInputType
			local IsUserInputTypeMatch: boolean = UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch
			local IsKeyCodeMatch = Input.KeyCode == Data.primary
			
			if Input.UserInputState == Enum.UserInputState.Begin and (IsUserInputTypeMatch or IsKeyCodeMatch) then
				if not UseRefResult.current then return end
				UseRefResult.current = false
				
				if p1.setDisabledForHold then
					p1.setDisabledForHold(false)
				end
			end
		end)
		
		return function()
			-- upvalues: SelectionLostConnection (copy), InputBeganConnection (copy)
			SelectionLostConnection:Disconnect()
			InputBeganConnection:Disconnect()
		end
	end, { p1.setDisabledForHold, TileRef })
	local FocusEventName = UseMemoResult and UseMemoResult.focusEventName or nil
	
	return if TileRef.current and FocusEventName then ReactModule.createElement(HoldDetector, {
		guiObject = TileRef.current,
		onHoldDetected = UseResult2,
		onRegularActivated = UseResult1,
		setDisabledForHold = UseResult,
		keyCode = Data.primary,
		focusNavigationEventName = FocusEventName,
		disableRegularActionOnHoldIntent = p1.disableRegularActionOnHoldIntent
	}) else nil
end