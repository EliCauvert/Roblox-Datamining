local function _(PointerPress)
	return {
		method = "Mouse",
		lastInput = "Pointer",
		group = "MouseAndKeyboard",
		pointerPress = PointerPress
	}
end

local config = {
	[Enum.UserInputType.MouseButton1] = {
		method = "Mouse",
		lastInput = "Pointer",
		group = "MouseAndKeyboard",
		pointerPress = true
	},
	[Enum.UserInputType.MouseButton2] = {
		method = "Mouse",
		lastInput = "Pointer",
		group = "MouseAndKeyboard",
		pointerPress = true
	},
	[Enum.UserInputType.MouseButton3] = {
		method = "Mouse",
		lastInput = "Pointer",
		group = "MouseAndKeyboard",
		pointerPress = true
	},
	[Enum.UserInputType.MouseWheel] = {
		method = "Mouse",
		lastInput = "Pointer",
		group = "MouseAndKeyboard",
		pointerPress = false
	},
	[Enum.UserInputType.MouseMovement] = {
		method = "Mouse",
		lastInput = "Pointer",
		group = "MouseAndKeyboard",
		pointerPress = false
	},
	[Enum.UserInputType.Touch] = {
		method = "Touch",
		lastInput = "Touch",
		group = "Touch",
		pointerPress = true
	},
	[Enum.UserInputType.Keyboard] = {
		method = "Keyboard",
		lastInput = "Pointer",
		group = "MouseAndKeyboard"
	},
	[Enum.UserInputType.TextInput] = { lastInput = "Pointer", group = "MouseAndKeyboard" },
	[Enum.UserInputType.None] = { lastInput = "Pointer", group = "None" }
}

for _, value in {
	Enum.UserInputType.Gamepad1, Enum.UserInputType.Gamepad2,
	Enum.UserInputType.Gamepad3, Enum.UserInputType.Gamepad4,
	Enum.UserInputType.Gamepad5, Enum.UserInputType.Gamepad6,
	Enum.UserInputType.Gamepad7, Enum.UserInputType.Gamepad8
} do
	config[value] = {
		method = "Gamepad",
		lastInput = "Directional",
		group = "Gamepad"
	}
end
return {
	methodOf = function(p1)
		-- upvalues: config (copy)
		local Entry = config[p1]
		
		return if Entry then Entry.method else nil
	end,
	lastInputOf = function(p1)
		-- upvalues: config (copy)
		local Entry = config[p1]
		
		return if Entry then Entry.lastInput else nil
	end,
	groupOf = function(p1)
		-- upvalues: config (copy)
		local Entry = config[p1]
		
		return if Entry then Entry.group else nil
	end,
	isPointerPress = function(p1): boolean
		-- upvalues: config (copy)
		local Entry = config[p1]
		
		return Entry ~= nil and Entry.pointerPress == true
	end
}