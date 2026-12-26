-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("Responsive").Parent
local AppCommonLibModule = require(Parent.AppCommonLib)
local Signal = AppCommonLibModule.Signal
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLuaAppResponsiveEnginePreferredInput = SharedFlagsModule.FFlagLuaAppResponsiveEnginePreferredInput
local FFlagLuaSupportMicroGamepadPreferredInput = SharedFlagsModule.FFlagLuaSupportMicroGamepadPreferredInput
local Config = {
	Pointer = "Pointer",
	Touch = "Touch",
	Directional = "Directional"
}
local Map = {
	[Enum.UserInputType.MouseButton1] = Config.Pointer,
	[Enum.UserInputType.MouseButton2] = Config.Pointer,
	[Enum.UserInputType.MouseButton3] = Config.Pointer,
	[Enum.UserInputType.MouseWheel] = Config.Pointer,
	[Enum.UserInputType.MouseMovement] = Config.Pointer,
	[Enum.UserInputType.Keyboard] = Config.Pointer,
	[Enum.UserInputType.TextInput] = Config.Pointer,
	[Enum.UserInputType.Gamepad1] = Config.Directional,
	[Enum.UserInputType.Gamepad2] = Config.Directional,
	[Enum.UserInputType.Gamepad3] = Config.Directional,
	[Enum.UserInputType.Gamepad4] = Config.Directional,
	[Enum.UserInputType.Gamepad5] = Config.Directional,
	[Enum.UserInputType.Gamepad6] = Config.Directional,
	[Enum.UserInputType.Gamepad7] = Config.Directional,
	[Enum.UserInputType.Gamepad8] = Config.Directional,
	[Enum.UserInputType.Touch] = Config.Touch,
	[Enum.UserInputType.None] = Config.Pointer
}
local NewSignal = Signal.new()
local Config1 = { preferred = nil, last = nil }
local Set = {
	[Enum.Platform.XBoxOne] = true,
	[Enum.Platform.XBox360] = true,
	[Enum.Platform.WiiU] = true,
	[Enum.Platform.PS3] = true,
	[Enum.Platform.PS4] = true,
	[Enum.Platform.PS5] = true,
	[Enum.Platform.Ouya] = true,
	[Enum.Platform.AndroidTV] = true
}
local Set1 = {
	[Enum.Platform.IOS] = true,
	[Enum.Platform.Android] = true
}
local Map1 = if FFlagLuaAppResponsiveEnginePreferredInput then {
	[Enum.PreferredInput.Gamepad] = Config.Directional,
	[Enum.PreferredInput.Touch] = Config.Touch,
	[Enum.PreferredInput.KeyboardAndMouse] = Config.Pointer
} else nil

if FFlagLuaAppResponsiveEnginePreferredInput and FFlagLuaSupportMicroGamepadPreferredInput then
	Map1[Enum.PreferredInput.MicroGamepad] = Config.Directional
end
function getPreferredInput()
	-- upvalues: FFlagLuaAppResponsiveEnginePreferredInput (copy), UserInputService (copy), Map1 (copy), Config (copy), AppCommonLibModule (copy), Set (copy), Set1 (copy)
	if FFlagLuaAppResponsiveEnginePreferredInput then
		return Map1[UserInputService.PreferredInput or Enum.PreferredInput.KeyboardAndMouse] or Config.Pointer
	else
		local Platform = UserInputService:GetPlatform()
		local Entry = Set[Platform] or false
		local Entry1 = Set1[Platform] or false
		
		return if AppCommonLibModule.isSpatial() then Config.Pointer elseif Entry then Config.Directional elseif Entry1 then Config.Touch else Config.Pointer
	end
end

function updatePreferredInput()
	-- upvalues: Config1 (copy), NewSignal (copy)
	local PreferredInput = getPreferredInput()
	
	if PreferredInput ~= Config1.preferred then
		Config1.preferred = PreferredInput
		
		if Config1.last == nil then
			Config1.last = Config1.preferred
		end
		NewSignal:fire()
	end
end

function updateLastInput()
	-- upvalues: Map (copy), UserInputService (copy), Config1 (copy), NewSignal (copy)
	local Entry = Map[UserInputService:GetLastInputType()]
	
	if Entry and Entry ~= Config1.last then
		Config1.last = Entry
		NewSignal:fire()
	end
end

function init()
	-- upvalues: FFlagLuaAppResponsiveEnginePreferredInput (copy), UserInputService (copy), AppCommonLibModule (copy)
	if FFlagLuaAppResponsiveEnginePreferredInput then
		UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updatePreferredInput)
	end
	UserInputService.GamepadConnected:Connect(updatePreferredInput)
	UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(updatePreferredInput)
	UserInputService:GetPropertyChangedSignal("MouseEnabled"):Connect(updatePreferredInput)
	UserInputService:GetPropertyChangedSignal("TouchEnabled"):Connect(updatePreferredInput)
	UserInputService:GetPropertyChangedSignal("GamepadEnabled"):Connect(updatePreferredInput)
	AppCommonLibModule.connectToIsSpatialChanged(updatePreferredInput)
	UserInputService.LastInputTypeChanged:Connect(updateLastInput)
	updateLastInput()
	updatePreferredInput()
end

init()

return {
	Enum = Config,
	preferredInputRules = {
		{
			Key = Config.Directional,
			preferredInput = Config.Directional
		},
		{ Key = Config.Pointer, preferredInput = Config.Pointer },
		{ Key = Config.Touch, preferredInput = Config.Touch }
	},
	lastInputRules = {
		{ Key = Config.Directional, lastInput = Config.Directional },
		{ Key = Config.Pointer, lastInput = Config.Pointer },
		{ Key = Config.Touch, lastInput = Config.Touch }
	},
	connect = function(p1)
		-- upvalues: NewSignal (copy)
		return NewSignal:connect(p1)
	end,
	preferred = function()
		-- upvalues: Config1 (copy)
		return Config1.preferred
	end,
	last = function()
		-- upvalues: Config1 (copy)
		return Config1.last
	end
}