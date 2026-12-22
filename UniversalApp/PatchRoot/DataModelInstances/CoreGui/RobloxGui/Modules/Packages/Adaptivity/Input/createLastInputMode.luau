local Parent = script:FindFirstAncestor("Adaptivity").Parent
local ActionMapModule = require(script.Parent.actionMap)
local InputTypesModule = require(script.Parent.inputTypes)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local config = {
	Keyboard = "Focus",
	Gamepad = "Focus",
	Mouse = "Cursor",
	Touch = "Cursor",
	None = "None"
}

return function(Callback)
	-- upvalues: InputTypesModule (copy), config (copy), SignalsModule (copy), SignalsExperimentalModule (copy), ActionMapModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local GamepadService = game:GetService("GamepadService")
	local GuiService = game:GetService("GuiService")
	local MethodOfResult = InputTypesModule.methodOf(UserInputService:GetLastInputType()) or "None"
	local GamepadCursorEnabled = GamepadService.GamepadCursorEnabled
	local v1 = false
	local KeyCode = nil
	local Cursor = if MethodOfResult == "Keyboard" then "Cursor" else config[MethodOfResult]
	
	local function _()
		-- upvalues: config (upval), MethodOfResult (ref), UserInputService (copy), v1 (ref), Cursor (ref), GamepadCursorEnabled (ref)
		local Cursor1 = if UserInputService.VREnabled then "Cursor" elseif MethodOfResult == "Keyboard" then if v1 or Cursor == "Focus" then "Focus" else "Cursor" elseif MethodOfResult == "Gamepad" then if GamepadCursorEnabled then "Cursor" else "Focus" else config[MethodOfResult]
		Cursor = Cursor1
		
		return Cursor1
	end
	
	local Cursor1 = if UserInputService.VREnabled then "Cursor" elseif MethodOfResult == "Keyboard" then if v1 or Cursor == "Focus" then "Focus" else "Cursor" elseif MethodOfResult == "Gamepad" then if GamepadCursorEnabled then "Cursor" else "Focus" else config[MethodOfResult]
	Cursor = Cursor1
	local Signal, Signal2 = SignalsModule.createSignal(Cursor1)
	local Signal1, Signal2_1 = SignalsModule.createSignal(MethodOfResult)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Signal4, Signal2_3 = SignalsModule.createSignal(InputTypesModule.groupOf(UserInputService:GetLastInputType()) or "None")
	
	local _ = function()
		-- upvalues: config (upval), MethodOfResult (ref), UserInputService (copy), v1 (ref), Cursor (ref), GamepadCursorEnabled (ref), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), KeyCode (ref)
		local Cursor1 = if UserInputService.VREnabled then "Cursor" elseif MethodOfResult == "Keyboard" then if v1 or Cursor == "Focus" then "Focus" else "Cursor" elseif MethodOfResult == "Gamepad" then if GamepadCursorEnabled then "Cursor" else "Focus" else config[MethodOfResult]
		Cursor = Cursor1
		SignalsExperimentalModule.batch(function()
			-- upvalues: Signal2 (upval), Cursor1 (copy), Signal2_1 (upval), MethodOfResult (upval), Signal2_2 (upval), KeyCode (upval)
			Signal2(Cursor1)
			Signal2_1(MethodOfResult)
			Signal2_2(if Cursor1 == "Focus" and MethodOfResult == "Keyboard" then KeyCode else nil)
		end)
	end
	
	local Connections = {
		UserInputService.LastInputTypeChanged:Connect(function(LastInputType)
			-- upvalues: Signal2_3 (copy), InputTypesModule (upval), MethodOfResult (ref), config (upval), UserInputService (copy), v1 (ref), Cursor (ref), GamepadCursorEnabled (ref), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), KeyCode (ref)
			Signal2_3(InputTypesModule.groupOf(LastInputType) or "None")
			local MethodOfResult1 = InputTypesModule.methodOf(LastInputType)
			
			if MethodOfResult1 ~= nil then
				MethodOfResult = MethodOfResult1
				local Cursor1 = if UserInputService.VREnabled then "Cursor" elseif MethodOfResult == "Keyboard" then if v1 or Cursor == "Focus" then "Focus" else "Cursor" elseif MethodOfResult == "Gamepad" then if GamepadCursorEnabled then "Cursor" else "Focus" else config[MethodOfResult]
				Cursor = Cursor1
				SignalsExperimentalModule.batch(function()
					-- upvalues: Signal2 (upval), Cursor1 (copy), Signal2_1 (upval), MethodOfResult (upval), Signal2_2 (upval), KeyCode (upval)
					Signal2(Cursor1)
					Signal2_1(MethodOfResult)
					Signal2_2(if Cursor1 == "Focus" and MethodOfResult == "Keyboard" then KeyCode else nil)
				end)
			end
		end),
		UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: GuiService (copy), v1 (ref), ActionMapModule (upval), Callback (copy), KeyCode (ref), config (upval), MethodOfResult (ref), UserInputService (copy), Cursor (ref), GamepadCursorEnabled (ref), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			local CoreGuiNavigationEnabled = GuiService.CoreGuiNavigationEnabled
			v1 = ActionMapModule.focusModeKeys[Input.KeyCode] == true and (not Callback(false) and CoreGuiNavigationEnabled)
			
			if v1 then
				KeyCode = Input.KeyCode
			end
			local Cursor1 = if UserInputService.VREnabled then "Cursor" elseif MethodOfResult == "Keyboard" then if v1 or Cursor == "Focus" then "Focus" else "Cursor" elseif MethodOfResult == "Gamepad" then if GamepadCursorEnabled then "Cursor" else "Focus" else config[MethodOfResult]
			Cursor = Cursor1
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), Cursor1 (copy), Signal2_1 (upval), MethodOfResult (upval), Signal2_2 (upval), KeyCode (upval)
				Signal2(Cursor1)
				Signal2_1(MethodOfResult)
				Signal2_2(if Cursor1 == "Focus" and MethodOfResult == "Keyboard" then KeyCode else nil)
			end)
		end),
		GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function()
			-- upvalues: GamepadCursorEnabled (ref), GamepadService (copy), config (upval), MethodOfResult (ref), UserInputService (copy), v1 (ref), Cursor (ref), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), KeyCode (ref)
			GamepadCursorEnabled = GamepadService.GamepadCursorEnabled
			local Cursor1 = if UserInputService.VREnabled then "Cursor" elseif MethodOfResult == "Keyboard" then if v1 or Cursor == "Focus" then "Focus" else "Cursor" elseif MethodOfResult == "Gamepad" then if GamepadCursorEnabled then "Cursor" else "Focus" else config[MethodOfResult]
			Cursor = Cursor1
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), Cursor1 (copy), Signal2_1 (upval), MethodOfResult (upval), Signal2_2 (upval), KeyCode (upval)
				Signal2(Cursor1)
				Signal2_1(MethodOfResult)
				Signal2_2(if Cursor1 == "Focus" and MethodOfResult == "Keyboard" then KeyCode else nil)
			end)
		end)
	}
	
	return {
		get = Signal,
		method = Signal1,
		group = Signal4,
		triggerKey = Signal3,
		destroy = function()
			-- upvalues: Connections (copy)
			for _, connection in Connections do
				connection:Disconnect()
			end
		end
	}
end