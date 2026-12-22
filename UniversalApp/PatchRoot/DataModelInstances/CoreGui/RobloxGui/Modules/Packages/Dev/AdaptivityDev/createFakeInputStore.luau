local Parent = script:FindFirstAncestor("AdaptivityDev").Parent.Parent
local ActionMapModule = require(Parent.Adaptivity.Input.actionMap)
local SignalsModule = require(Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy), ActionMapModule (copy)
	local Cursor, Cursor2 = SignalsModule.createSignal("Cursor")
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local None, None2 = SignalsModule.createSignal("None")
	local None1, None2_1 = SignalsModule.createSignal("None")
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Pointer, Pointer2 = SignalsModule.createSignal("Pointer")
	local Pointer1, Pointer2_1 = SignalsModule.createSignal("Pointer")
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Signal4, Signal2_3 = SignalsModule.createSignal(false)
	local Signal5, Signal2_4 = SignalsModule.createSignal(false)
	local Signal6, Signal2_5 = SignalsModule.createSignal(false)
	local Signal7, Signal2_6 = SignalsModule.createSignal(true)
	local Signal8, Signal2_7 = SignalsModule.createSignal(false)
	local v1 = nil
	local Tbl = {}
	local GamepadGlyphs = "Xbox"
	local Tbl1 = {}
	local Tbl2 = {}
	local Tbl3 = {}
	local t = {}
	
	local function isActionHeld(Action): boolean
		-- upvalues: ActionMapModule (upval), t (copy)
		for _, value in ActionMapModule.bindings(Action) do
			local Entry = t[value]
			
			if Entry ~= nil and next(Entry) ~= nil then
				return true
			end
		end
		return false
	end
	
	local function fireFocus(p1, TextBox)
		-- upvalues: Tbl2 (copy)
		for i in table.clone(Tbl2) do
			if Tbl2[i] then
				i(p1, TextBox)
			end
		end
	end
	
	return {
		getLastInputMode = Cursor,
		getFocusTriggerKey = Signal,
		getLastInputMethod = None,
		getLastInputGroup = None1,
		getTouchEnabled = Signal1,
		getPreferredInput = Pointer,
		getIsDirectional = function(p2): boolean
			-- upvalues: Pointer (copy)
			return Pointer(p2) == "Directional"
		end,
		getLastInput = Pointer1,
		getGamepadCursorEnabled = Signal3,
		getIsTvRemote = Signal4,
		onIsTvRemoteChecked = function(Key)
			-- upvalues: Tbl1 (copy)
			Tbl1[Key] = true
			
			return function()
				-- upvalues: Tbl1 (upval), Key (copy)
				Tbl1[Key] = nil
			end
		end,
		getIsMicroGamepadPreferred = Signal5,
		getTextBoxFocused = Signal6,
		getFocusedTextBox = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		onTextBoxFocusEvent = function(Key)
			-- upvalues: Tbl2 (copy)
			Tbl2[Key] = true
			
			return function()
				-- upvalues: Tbl2 (upval), Key (copy)
				Tbl2[Key] = nil
			end
		end,
		isActionHeld = isActionHeld,
		onActionReleased = function(Action, Listener)
			-- upvalues: Tbl3 (copy)
			local config = { action = Action, listener = Listener }
			Tbl3[config] = true
			
			return function()
				-- upvalues: Tbl3 (upval), config (copy)
				Tbl3[config] = nil
			end
		end,
		getConnectedGamepadKinds = function()
			-- upvalues: Tbl (ref)
			return table.clone(Tbl)
		end,
		getIsGamepadConnected = function(): boolean
			-- upvalues: Tbl (ref)
			return #Tbl > 0
		end,
		getGamepadGlyphs = function()
			-- upvalues: GamepadGlyphs (ref)
			return GamepadGlyphs
		end,
		getShowsHoverControls = Signal7,
		getUsesSpatialLayout = Signal8,
		destroy = function() end,
		setLastInputMode = function(p2)
			-- upvalues: Cursor2 (copy)
			Cursor2(p2)
		end,
		setFocusTriggerKey = function(p2)
			-- upvalues: Signal2 (copy)
			Signal2(p2)
		end,
		setLastInputMethod = function(p2)
			-- upvalues: None2 (copy)
			None2(p2)
		end,
		setLastInputGroup = function(p2)
			-- upvalues: None2_1 (copy)
			None2_1(p2)
		end,
		setTouchEnabled = function(p2)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p2)
		end,
		setPreferredInput = function(p2)
			-- upvalues: Pointer2 (copy)
			Pointer2(p2)
		end,
		setLastInput = function(p2)
			-- upvalues: Pointer2_1 (copy)
			Pointer2_1(p2)
		end,
		setGamepadCursorEnabled = function(p2)
			-- upvalues: Signal2_2 (copy)
			Signal2_2(p2)
		end,
		setIsTvRemote = function(p2)
			-- upvalues: Signal2_3 (copy)
			Signal2_3(p2)
		end,
		recheckIsTvRemote = function(p2)
			-- upvalues: Signal2_3 (copy), Tbl1 (copy)
			Signal2_3(p2)
			
			for i in table.clone(Tbl1) do
				if Tbl1[i] then
					i()
				end
			end
		end,
		setIsMicroGamepadPreferred = function(p3)
			-- upvalues: Signal2_4 (copy)
			Signal2_4(p3)
		end,
		focusTextBox = function(p3)
			-- upvalues: v1 (ref), Signal2_5 (copy), fireFocus (copy)
			v1 = p3
			Signal2_5(true)
			fireFocus("focused", p3)
		end,
		releaseTextBox = function(p3)
			-- upvalues: v1 (ref), Signal2_5 (copy), fireFocus (copy)
			if v1 == p3 then
				v1 = nil
				Signal2_5(false)
			end
			fireFocus("released", p3)
		end,
		setTextBoxFocused = function(p3)
			-- upvalues: v1 (ref), Signal2_5 (copy), fireFocus (copy)
			if p3 then
				local TextBox = Instance.new("TextBox")
				v1 = TextBox
				Signal2_5(true)
				fireFocus("focused", TextBox)
				
				return
			end
			if v1 ~= nil then
				local v2 = v1
				
				if v1 == v2 then
					v1 = nil
					Signal2_5(false)
				end
				fireFocus("released", v2)
			end
		end,
		holdKey = function(Key, p3)
			-- upvalues: t (copy)
			local Entry = t[Key] or {}
			Entry[p3 or Enum.UserInputType.Keyboard] = true
			t[Key] = Entry
		end,
		releaseKey = function(Value, p3)
			-- upvalues: t (copy), Tbl3 (copy), ActionMapModule (upval), isActionHeld (copy)
			local Entry = t[Value]
			
			if Entry ~= nil then
				Entry[p3 or Enum.UserInputType.Keyboard] = nil
			end
			for i in table.clone(Tbl3) do
				if Tbl3[i] and table.find(ActionMapModule.bindings(i.action), Value) ~= nil and not isActionHeld(i.action) then
					i.listener()
				end
			end
		end,
		setConnectedGamepadKinds = function(Tbl1)
			-- upvalues: Tbl (ref)
			Tbl = table.clone(Tbl1)
		end,
		setGamepadGlyphs = function(Value)
			-- upvalues: GamepadGlyphs (ref)
			GamepadGlyphs = Value
		end,
		setShowsHoverControls = function(p4)
			-- upvalues: Signal2_6 (copy)
			Signal2_6(p4)
		end,
		setUsesSpatialLayout = function(p4)
			-- upvalues: Signal2_7 (copy)
			Signal2_7(p4)
		end
	}
end