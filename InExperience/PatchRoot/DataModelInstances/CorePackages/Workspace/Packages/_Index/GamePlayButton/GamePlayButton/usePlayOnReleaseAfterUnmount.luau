-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local PressCaptureUtilsModule = require(script.Parent.PressCaptureUtils)
local IsPointInsideBoundsFunction = PressCaptureUtilsModule.isPointInsideBounds
local GetInputPositionFunction = PressCaptureUtilsModule.getInputPosition
local IsPressInputFunction = PressCaptureUtilsModule.isPressInput

local function disconnectGlobalInputEnded(Current) --[[ Line: 21 | Recovered 5 calls inlined by the compiler ]]
	if Current.inputEndedConnection then
		Current.inputEndedConnection:Disconnect()
		Current.inputEndedConnection = nil
	end
end

local function disconnectInstanceListeners(Current) --[[ Line: 28 | Recovered 10 calls inlined by the compiler ]]
	if Current.destroyingConnection then
		Current.destroyingConnection:Disconnect()
		Current.destroyingConnection = nil
	end
	if Current.instanceInputEndedConnection then
		Current.instanceInputEndedConnection:Disconnect()
		Current.instanceInputEndedConnection = nil
	end
end

local function clearPressTracking(Current) --[[ Line: 39 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: disconnectInstanceListeners (copy)
	Current.isPressed = false
	Current.boundsPosition = nil
	Current.boundsSize = nil
	disconnectInstanceListeners(Current)
end

local function disconnectAllPressCapture(p1)
	-- upvalues: disconnectGlobalInputEnded (copy), disconnectInstanceListeners (copy), clearPressTracking (copy)
	clearPressTracking(p1)
	disconnectGlobalInputEnded(p1)
end

return function(Current)
	-- upvalues: ReactModule (copy), GetInputPositionFunction (copy), IsPointInsideBoundsFunction (copy), UserInputService (copy), IsPressInputFunction (copy), disconnectGlobalInputEnded (copy), disconnectInstanceListeners (copy), clearPressTracking (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = ReactModule.useRef({
		isPressed = false,
		boundsPosition = nil,
		boundsSize = nil,
		destroyingConnection = nil,
		inputEndedConnection = nil,
		instanceInputEndedConnection = nil
	})
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult4 (copy), UseRefResult (copy), disconnectGlobalInputEnded (upval), disconnectInstanceListeners (upval), clearPressTracking (upval)
		local Current = UseRefResult1.current
		
		if not Current.isPressed then
			UseRefResult4.current = false
		elseif UseRefResult4.current then
			return
		end
		UseRefResult4.current = true
		clearPressTracking(Current)
		disconnectGlobalInputEnded(Current)
		UseRefResult.current()
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult1 (copy), GetInputPositionFunction (upval), IsPointInsideBoundsFunction (upval), UseResult (copy), disconnectGlobalInputEnded (upval), disconnectInstanceListeners (upval), clearPressTracking (upval)
		local Current = UseRefResult1.current
		
		if Current.isPressed and Current.boundsPosition and Current.boundsSize then
			if IsPointInsideBoundsFunction(GetInputPositionFunction(p1), Current.boundsPosition, Current.boundsSize) then
				UseResult()
				
				return
			end
			clearPressTracking(Current)
			disconnectGlobalInputEnded(Current)
		else
			clearPressTracking(Current)
			disconnectGlobalInputEnded(Current)
		end
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UserInputService (upval), IsPressInputFunction (upval), UseResult1 (copy)
		local Current = UseRefResult1.current
		
		if not Current.inputEndedConnection then
			Current.inputEndedConnection = UserInputService.InputEnded:Connect(function(Input)
				-- upvalues: IsPressInputFunction (upval), UseResult1 (upval)
				if IsPressInputFunction(Input) then
					UseResult1(Input)
				end
			end)
		end
	end, { UseResult1 })
	local UseResult3 = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseRefResult1 (copy), UseResult2 (copy), IsPressInputFunction (upval), UseRefResult4 (copy), disconnectInstanceListeners (upval), disconnectGlobalInputEnded (upval), clearPressTracking (upval)
		if Frame == nil then
			return function() end
		else
			local function onPressInstanceDestroyed()
				-- upvalues: UseRefResult1 (upval), UseResult2 (upval), disconnectInstanceListeners (upval)
				if not UseRefResult1.current.isPressed then return end
				local Current = UseRefResult1.current
				disconnectInstanceListeners(Current)
				UseResult2()
			end
			
			local InputBeganConnection = Frame.InputBegan:Connect(function(Input)
				-- upvalues: IsPressInputFunction (upval), UseRefResult1 (upval), UseRefResult4 (upval), Frame (copy), onPressInstanceDestroyed (copy), disconnectInstanceListeners (upval), disconnectGlobalInputEnded (upval), clearPressTracking (upval)
				if not IsPressInputFunction(Input) then return end
				local Current = UseRefResult1.current
				UseRefResult4.current = false
				Current.isPressed = true
				Current.boundsPosition = Frame.AbsolutePosition
				Current.boundsSize = Frame.AbsoluteSize
				disconnectInstanceListeners(Current)
				Current.destroyingConnection = Frame.Destroying:Connect(onPressInstanceDestroyed)
				Current.instanceInputEndedConnection = Frame.InputEnded:Connect(function(Input)
					-- upvalues: IsPressInputFunction (upval), UseRefResult1 (upval), disconnectGlobalInputEnded (upval), disconnectInstanceListeners (upval), clearPressTracking (upval)
					if not IsPressInputFunction(Input) then return end
					if UseRefResult1.current.isPressed then
						local Current = UseRefResult1.current
						clearPressTracking(Current)
						disconnectGlobalInputEnded(Current)
					end
				end)
			end)
			
			return function()
				-- upvalues: InputBeganConnection (copy)
				InputBeganConnection:Disconnect()
			end
		end
	end, { UseResult2 })
	local UseResult4 = ReactModule.useCallback(function(Gui)
		-- upvalues: UseRefResult2 (copy), UseResult3 (copy)
		if UseRefResult2.current then
			UseRefResult2.current()
			UseRefResult2.current = nil
		end
		if Gui and Gui:IsA("GuiObject") then
			UseRefResult2.current = UseResult3(Gui)
		end
	end, { UseResult3 })
	local UseResult5 = ReactModule.useCallback(function(Gui)
		-- upvalues: UseRefResult3 (copy), UseResult3 (copy)
		if UseRefResult3.current then
			UseRefResult3.current()
			UseRefResult3.current = nil
		end
		if Gui and Gui:IsA("GuiObject") then
			UseRefResult3.current = UseResult3(Gui)
		end
	end, { UseResult3 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseRefResult1 (copy), UseResult2 (copy), disconnectInstanceListeners (upval), clearPressTracking (upval)
		return function()
			-- upvalues: UseRefResult2 (upval), UseRefResult3 (upval), UseRefResult1 (upval), UseResult2 (upval), disconnectInstanceListeners (upval), clearPressTracking (upval)
			if UseRefResult2.current then
				UseRefResult2.current()
				UseRefResult2.current = nil
			end
			if UseRefResult3.current then
				UseRefResult3.current()
				UseRefResult3.current = nil
			end
			local Current = UseRefResult1.current
			
			if Current.isPressed and not Current.inputEndedConnection then
				disconnectInstanceListeners(Current)
				UseResult2()
			else
				if not Current.inputEndedConnection then
					clearPressTracking(Current)
				end
			end
		end
	end, { UseResult2 })
	
	return {
		onActivated = UseResult,
		playButtonRef = UseResult4,
		loadingCaptureRef = UseResult5
	}
end