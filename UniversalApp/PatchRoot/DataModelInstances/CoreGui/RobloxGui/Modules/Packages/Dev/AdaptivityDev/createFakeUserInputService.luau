local DeliverSignalsModule = require(script:FindFirstAncestor("AdaptivityDev").Parent.Parent.Dev.HostDev.deliverSignals)

return function(p1)
	-- upvalues: DeliverSignalsModule (copy)
	local BindableEvents = {}
	
	local function _(Key)
		-- upvalues: BindableEvents (copy)
		BindableEvents[Key] = Instance.new("BindableEvent")
		
		return BindableEvents[Key].Event
	end
	
	local t = {}
	local t1 = {}
	local v1 = p1
	local v2 = nil
	local TextBox = Instance.new("TextBox")
	local v3 = false
	local List = {}
	local t2 = {}
	BindableEvents.InputEnded = Instance.new("BindableEvent")
	local Event = BindableEvents.InputEnded.Event
	
	local function GetFocusedTextBox()
		-- upvalues: v2 (ref)
		return v2
	end
	
	local function IsKeyDown(_, p2): boolean
		-- upvalues: t (copy)
		return t[p2] == true
	end
	
	local function IsGamepadButtonDown(_, p2, p3): boolean
		-- upvalues: t1 (copy)
		local Entry = t1[p2]
		
		return Entry ~= nil and Entry[p3] == true
	end
	
	BindableEvents.LastInputTypeChanged = Instance.new("BindableEvent")
	local Event1 = BindableEvents.LastInputTypeChanged.Event
	BindableEvents.InputBegan = Instance.new("BindableEvent")
	local Event2 = BindableEvents.InputBegan.Event
	BindableEvents.TextBoxFocused = Instance.new("BindableEvent")
	local Event3 = BindableEvents.TextBoxFocused.Event
	BindableEvents.TextBoxFocusReleased = Instance.new("BindableEvent")
	local Event4 = BindableEvents.TextBoxFocusReleased.Event
	
	local function GetLastInputType()
		-- upvalues: v1 (ref)
		return v1
	end
	
	local function GetPlatform()
		return Enum.Platform.None
	end
	
	BindableEvents.GamepadConnected = Instance.new("BindableEvent")
	local Event5 = BindableEvents.GamepadConnected.Event
	
	local function GetConnectedGamepads()
		-- upvalues: t2 (copy)
		local List = {}
		
		for i in t2 do
			table.insert(List, i)
		end
		return List
	end
	
	local function GamepadSupports(_, p2, Value): boolean
		-- upvalues: t2 (copy)
		local Entry = t2[p2]
		
		return Entry ~= nil and table.find(Entry, Value) ~= nil
	end
	
	BindableEvents.TouchEnabled = Instance.new("BindableEvent")
	local Event6 = BindableEvents.TouchEnabled.Event
	BindableEvents.PreferredInput = Instance.new("BindableEvent")
	local Event7 = BindableEvents.PreferredInput.Event
	local UserInput = {
		VREnabled = false,
		TouchEnabled = false,
		InputEnded = Event,
		GetFocusedTextBox = GetFocusedTextBox,
		IsKeyDown = IsKeyDown,
		IsGamepadButtonDown = IsGamepadButtonDown,
		LastInputTypeChanged = Event1,
		InputBegan = Event2,
		TextBoxFocused = Event3,
		TextBoxFocusReleased = Event4,
		GetLastInputType = GetLastInputType,
		GetPlatform = GetPlatform,
		GamepadConnected = Event5,
		GetConnectedGamepads = GetConnectedGamepads,
		GamepadSupports = GamepadSupports,
		PreferredInput = Enum.PreferredInput.KeyboardAndMouse,
		GetPropertyChangedSignal = function(_, p2)
			-- upvalues: Event7 (copy), Event6 (copy)
			return if p2 == "PreferredInput" then Event7 else Event6
		end
	}
	BindableEvents.GamepadCursorEnabled = Instance.new("BindableEvent")
	local Event8 = BindableEvents.GamepadCursorEnabled.Event
	local GuiService = { CoreGuiNavigationEnabled = true }
	local GamepadService = {
		GamepadCursorEnabled = false,
		GetPropertyChangedSignal = function()
			-- upvalues: Event8 (copy)
			return Event8
		end
	}
	
	local _ = function(p2, p3)
		-- upvalues: BindableEvents (copy), TextBox (copy)
		BindableEvents[if p2 then "TextBoxFocused" else "TextBoxFocusReleased"]:Fire(p3 or TextBox)
	end
	
	return {
		services = {
			UserInputService = UserInput,
			GamepadService = GamepadService,
			GuiService = GuiService
		},
		userInput = UserInput,
		keyDown = function(Key, Key1)
			-- upvalues: t (copy), t2 (copy), t1 (copy)
			if Key1 == nil then
				t[Key] = true
				
				return
			else
				assert(t2[Key1] ~= nil, `keyDown: {Key1.Name} is not connected`)
				local Entry = t1[Key1] or {}
				Entry[Key] = true
				t1[Key1] = Entry
			end
		end,
		keyUp = function(KeyCode, p4)
			-- upvalues: t (copy), t1 (copy), BindableEvents (copy), DeliverSignalsModule (upval)
			if p4 == nil then
				t[KeyCode] = nil
			elseif t1[p4] ~= nil then
				t1[p4][KeyCode] = nil
			end
			BindableEvents.InputEnded:Fire({
				KeyCode = KeyCode,
				UserInputType = p4 or Enum.UserInputType.Keyboard
			})
			DeliverSignalsModule()
		end,
		lastInputType = function(p4)
			-- upvalues: v1 (ref), BindableEvents (copy), DeliverSignalsModule (upval)
			v1 = p4
			BindableEvents.LastInputTypeChanged:Fire(p4)
			DeliverSignalsModule()
		end,
		key = function(KeyCode)
			-- upvalues: BindableEvents (copy), DeliverSignalsModule (upval)
			BindableEvents.InputBegan:Fire({ KeyCode = KeyCode })
			DeliverSignalsModule()
		end,
		textBox = function(IsFocused, Box)
			-- upvalues: v3 (ref), List (ref), TextBox (copy), v2 (ref), BindableEvents (copy), DeliverSignalsModule (upval)
			if v3 then
				table.insert(List, { isFocused = IsFocused, box = Box })
				
				return
			end
			if not IsFocused and (Box or TextBox) == v2 then
				v2 = nil
			end
			BindableEvents[if IsFocused then "TextBoxFocused" else "TextBoxFocusReleased"]:Fire(Box or TextBox)
			DeliverSignalsModule()
		end,
		lateDelivery = function(p4)
			-- upvalues: v3 (ref)
			v3 = p4
		end,
		captureFocus = function(p4)
			-- upvalues: v2 (ref), BindableEvents (copy), TextBox (copy), List (ref), DeliverSignalsModule (upval)
			v2 = p4
			BindableEvents.TextBoxFocused:Fire(p4 or TextBox)
			local List1 = List
			List = {}
			
			for _, value in List1 do
				BindableEvents[if value.isFocused then "TextBoxFocused" else "TextBoxFocusReleased"]:Fire(value.box or TextBox)
			end
			DeliverSignalsModule()
		end,
		coreGuiNavigation = function(CoreGuiNavigationEnabled)
			-- upvalues: GuiService (copy)
			GuiService.CoreGuiNavigationEnabled = CoreGuiNavigationEnabled
		end,
		gamepadCursor = function(GamepadCursorEnabled)
			-- upvalues: GamepadService (copy), BindableEvents (copy), DeliverSignalsModule (upval)
			GamepadService.GamepadCursorEnabled = GamepadCursorEnabled
			BindableEvents.GamepadCursorEnabled:Fire()
			DeliverSignalsModule()
		end,
		touch = function(TouchEnabled)
			-- upvalues: UserInput (copy), BindableEvents (copy), DeliverSignalsModule (upval)
			UserInput.TouchEnabled = TouchEnabled
			BindableEvents.TouchEnabled:Fire()
			DeliverSignalsModule()
		end,
		preferredInput = function(PreferredInput)
			-- upvalues: UserInput (copy), BindableEvents (copy), DeliverSignalsModule (upval)
			UserInput.PreferredInput = PreferredInput
			BindableEvents.PreferredInput:Fire()
			DeliverSignalsModule()
		end,
		connectGamepad = function(Key, p5)
			-- upvalues: t2 (copy), BindableEvents (copy), DeliverSignalsModule (upval)
			t2[Key] = p5
			BindableEvents.GamepadConnected:Fire(Key)
			DeliverSignalsModule()
		end
	}
end