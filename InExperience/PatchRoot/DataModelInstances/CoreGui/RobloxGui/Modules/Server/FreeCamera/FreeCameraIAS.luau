-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 54.1ms ]]

local ClampFunction = math.clamp
local ExpFunction = math.exp
local RadFunction = math.rad
local SqrtFunction = math.sqrt
local TanFunction = math.tan
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local StarterPlayer = game:GetService("StarterPlayer")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamIASRefactor1")
end)
local Result1 = Success and Result
local Data = {
	AttributeName = "FreecamEnabled",
	Thumbstick = { Curvature = 2 },
	DoubleTap = { Threshold = 0.25, Debounce = 0.1 },
	PlayerLock = {
		DefaultZoom = 20,
		MinZoom = 5,
		MaxZoom = 50,
		DefaultHeight = 0,
		HeightRange = 10
	},
	Movement = {
		Gain = Vector3.new(64, 64, 64),
		AdjSpeed = 0.75,
		MinSpeed = 0.01,
		MaxSpeed = 4,
		ShiftMul = 0.25,
		Stiffness = 1.5,
		AdjStiffness = 0.75,
		MinStiffness = 0.01,
		MaxStiffness = 10
	},
	Pan = {
		AdjSpeed = 0.75,
		MinSpeed = 0.01,
		MaxSpeed = 4,
		Stiffness = 1,
		AdjStiffness = 0.75,
		MinStiffness = 0.01,
		MaxStiffness = 10,
		Gain = Vector2.new(0.75, 1) * 8,
		MouseScale = Vector2.new(0.0008181230868723419, -0.0008181230868723419),
		TrackpadScale = Vector2.new(0.011453723216212788, -0.011453723216212788),
		GamepadScale = Vector2.new(0.39269908169872414, 0.39269908169872414)
	},
	Fov = {
		Gain = 300,
		WheelScale = -0.01667,
		PinchScale = -0.008,
		GamepadScale = 0.25,
		AdjSpeed = 0.75,
		MinSpeed = 0.01,
		MaxSpeed = 4,
		Stiffness = 4,
		AdjStiffness = 0.75,
		MinStiffness = 0.01,
		MaxStiffness = 10
	},
	Roll = {
		Gain = -(math.pi / 2),
		AdjSpeed = 0.75,
		MinSpeed = 0.01,
		MaxSpeed = 4,
		Stiffness = 1,
		AdjStiffness = 0.75,
		MinStiffness = 0.01,
		MaxStiffness = 10
	},
	DoF = {
		FarIntensity = { Adj = 0.1, Min = 0, Max = 1 },
		NearIntensity = { Adj = 0.1, Min = 0, Max = 1 },
		FocusDistance = { Adj = 20, Min = 0, Max = 200 },
		FocusRadius = { Adj = 5, Min = 0, Max = 50 }
	},
	Bloom = {
		Intensity = { Adj = 0.05, Min = 0, Max = 1 },
		Size = { Adj = 2, Min = 0, Max = 56 },
		Threshold = {
			Adj = 0.05,
			Min = if Result1 then 0.8 else 0,
			Max = if Result1 then 4 else 1
		}
	},
	Blur = { Size = { Adj = 2, Min = 0, Max = 56 } },
	ColorCorrection = {
		Brightness = { Adj = 0.05, Min = -1, Max = 1 },
		Contrast = { Adj = 0.05, Min = -1, Max = 1 },
		Saturation = { Adj = 0.05, Min = -1, Max = 1 }
	},
	SunRays = {
		Intensity = { Adj = 0.05, Min = 0, Max = 1 },
		Spread = { Adj = 0.05, Min = 0, Max = 1 }
	},
	Keys = {
		Toggle = {
			Keyboard = Enum.KeyCode.P,
			Modifier = Enum.KeyCode.LeftShift
		},
		Pan = {
			Mouse = Enum.KeyCode.MouseDelta,
			Trackpad = Enum.KeyCode.TrackpadPan,
			Gamepad = Enum.KeyCode.Thumbstick2
		},
		MovementMove = {
			Keyboard = {
				Up = Enum.KeyCode.W,
				Down = Enum.KeyCode.S,
				Left = Enum.KeyCode.A,
				Right = Enum.KeyCode.D
			},
			Gamepad = Enum.KeyCode.Thumbstick1
		},
		MovementElevate = {
			Keyboard = { Up = Enum.KeyCode.E, Down = Enum.KeyCode.Q },
			Gamepad = { Up = Enum.KeyCode.ButtonR2, Down = Enum.KeyCode.ButtonL2 }
		},
		ModeSelect = {
			Toggle = {
				Keyboard = Enum.KeyCode.Up,
				Gamepad = Enum.KeyCode.DPadUp
			},
			Next = {
				Keyboard = Enum.KeyCode.Down,
				Gamepad = Enum.KeyCode.DPadDown
			},
			Axis = {
				Up = {
					Keyboard = Enum.KeyCode.Right,
					Gamepad = Enum.KeyCode.DPadRight
				},
				Down = {
					Keyboard = Enum.KeyCode.Left,
					Gamepad = Enum.KeyCode.DPadLeft
				}
			}
		},
		Fov = {
			Mouse = Enum.KeyCode.MouseWheel,
			TrackpadPinch = Enum.KeyCode.TrackpadPinch,
			Gamepad = { Up = Enum.KeyCode.ButtonX, Down = Enum.KeyCode.ButtonY }
		},
		Tilt = {
			Keyboard = { Up = Enum.KeyCode.C, Down = Enum.KeyCode.Z },
			Gamepad = { Up = Enum.KeyCode.ButtonR1, Down = Enum.KeyCode.ButtonL1 }
		},
		Shift = {
			KeyboardPrimary = Enum.KeyCode.LeftShift,
			KeyboardSecondary = Enum.KeyCode.RightShift
		}
	}
}
Data.Actions = {
	Toggle = {
		name = "FreecamToggleAction",
		type = Enum.InputActionType.Bool,
		bindings = {
			{
				keyCode = Data.Keys.Toggle.Keyboard,
				primaryModifier = Data.Keys.Toggle.Modifier
			}
		}
	},
	Pan = {
		name = "PanAction",
		type = Enum.InputActionType.Direction2D,
		bindings = {
			{
				keyCode = Data.Keys.Pan.Mouse,
				vector2Scale = Data.Pan.MouseScale
			},
			{
				keyCode = Data.Keys.Pan.Trackpad,
				vector2Scale = Data.Pan.TrackpadScale
			},
			{
				keyCode = Data.Keys.Pan.Gamepad,
				responseCurve = Data.Thumbstick.Curvature,
				vector2Scale = Data.Pan.GamepadScale
			}
		}
	},
	MovementMove = {
		name = "MovementMoveAction",
		type = Enum.InputActionType.Direction2D,
		bindings = {
			{
				up = Data.Keys.MovementMove.Keyboard.Up,
				down = Data.Keys.MovementMove.Keyboard.Down,
				left = Data.Keys.MovementMove.Keyboard.Left,
				right = Data.Keys.MovementMove.Keyboard.Right
			},
			{
				keyCode = Data.Keys.MovementMove.Gamepad,
				responseCurve = Data.Thumbstick.Curvature
			}
		}
	},
	MovementElevate = {
		name = "MovementElevateAction",
		type = Enum.InputActionType.Direction1D,
		bindings = {
			{
				up = Data.Keys.MovementElevate.Keyboard.Up,
				down = Data.Keys.MovementElevate.Keyboard.Down
			},
			{
				up = Data.Keys.MovementElevate.Gamepad.Up,
				down = Data.Keys.MovementElevate.Gamepad.Down
			}
		}
	},
	Fov = {
		name = "FovAction",
		type = Enum.InputActionType.Direction1D,
		bindings = {
			{
				keyCode = Data.Keys.Fov.Mouse,
				scale = Data.Fov.WheelScale
			},
			{
				keyCode = Data.Keys.Fov.TrackpadPinch,
				scale = Data.Fov.PinchScale
			},
			{
				up = Data.Keys.Fov.Gamepad.Up,
				down = Data.Keys.Fov.Gamepad.Down,
				scale = Data.Fov.GamepadScale
			}
		}
	},
	Tilt = {
		name = "TiltAction",
		type = Enum.InputActionType.Direction1D,
		bindings = {
			{
				up = Data.Keys.Tilt.Keyboard.Up,
				down = Data.Keys.Tilt.Keyboard.Down
			},
			{
				up = Data.Keys.Tilt.Gamepad.Up,
				down = Data.Keys.Tilt.Gamepad.Down
			}
		}
	},
	Shift = {
		name = "ShiftAction",
		type = Enum.InputActionType.Bool,
		bindings = {
			{ keyCode = Data.Keys.Shift.KeyboardPrimary },
			{ keyCode = Data.Keys.Shift.KeyboardSecondary }
		}
	},
	ModeToggle = {
		name = "ModeToggleAction",
		type = Enum.InputActionType.Bool,
		bindings = {
			{ keyCode = Data.Keys.ModeSelect.Toggle.Keyboard },
			{ keyCode = Data.Keys.ModeSelect.Toggle.Gamepad }
		}
	},
	ModeNext = {
		name = "ModeNextAction",
		type = Enum.InputActionType.Bool,
		bindings = {
			{ keyCode = Data.Keys.ModeSelect.Next.Keyboard },
			{ keyCode = Data.Keys.ModeSelect.Next.Gamepad }
		}
	},
	ModeAxis = {
		name = "ModeAxisAction",
		type = Enum.InputActionType.Direction1D,
		bindings = {
			{
				up = Data.Keys.ModeSelect.Axis.Up.Keyboard,
				down = Data.Keys.ModeSelect.Axis.Down.Keyboard
			},
			{
				up = Data.Keys.ModeSelect.Axis.Up.Gamepad,
				down = Data.Keys.ModeSelect.Axis.Down.Gamepad
			}
		}
	}
}
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end
local Freecam = nil
local CurrentCamera = Workspace.CurrentCamera
Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	-- upvalues: Workspace (copy), CurrentCamera (ref)
	local CurrentCamera1 = Workspace.CurrentCamera
	
	if CurrentCamera1 then
		CurrentCamera = CurrentCamera1
	end
end)
local v1 = nil
local v2 = nil
local v3 = nil
local v4 = nil
local v5 = nil
local v6 = nil
local Data1 = {
	DepthOfField = {
		Enabled = false,
		FarIntensity = 0.75,
		NearIntensity = 0.75,
		FocusDistance = 0.05,
		InFocusRadius = 10
	},
	Bloom = {
		Enabled = false,
		Intensity = 0.4,
		Size = 24,
		Threshold = 0.95
	},
	Blur = { Enabled = false, Size = 24 },
	ColorCorrection = {
		Enabled = false,
		Brightness = 0,
		Contrast = 0,
		Saturation = 0,
		TintColor = Color3.new(1, 1, 1)
	},
	SunRays = { Enabled = false, Intensity = 0.25, Spread = 1 },
	ColorGrading = {
		Enabled = false,
		TonemapperPreset = Enum.TonemapperPreset.Default
	}
}
local v7 = nil
local Data2 = nil
local Methods = nil
local Result2_1 = nil
local Success1, Result2 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserShowGuiHideToggles")
end)
Result2_1 = Success1 and Result2
local Result3_1 = nil
local Success2, Result3 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserPlayerScriptsRefactor4")
end)
Result3_1 = Success2 and Result3
local Result4_1 = nil
local Success3, Result4 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserPlayerScriptsRefactor5")
end)
Result4_1 = Success3 and Result4
local Result5_1 = nil
local Success4, Result5 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamIASRefactor2")
end)
Result5_1 = Success4 and Result5
local Result6_1 = nil
local Success5, Result6 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamIASRefactor3")
end)
Result6_1 = Success5 and Result6
local Result7_1 = nil
local Success6, Result7 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamIASRefactor4")
end)
Result7_1 = Success6 and Result7
local Inverted = false
local function makeEffectOverride(ClassName, Callback)
	-- upvalues: CurrentCamera (ref), Lighting (copy)
	local T = {}
	local ChildAddedConnection = nil
	local ChildAddedConnection1 = nil
	
	local function trySuppress(Object) --[[ Line: 367 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: ClassName (copy), Callback (copy), T (ref)
		if Object:IsA(ClassName) and Object.Enabled and (not Callback or not Callback(Object)) then
			T[#T + 1] = Object
			Object.Enabled = false
		end
	end
	
	return function()
		-- upvalues: T (ref), CurrentCamera (upval), ClassName (copy), Callback (copy), Lighting (upval), ChildAddedConnection (ref), ChildAddedConnection1 (ref), trySuppress (copy)
		T = {}
		
		for _, Child in ipairs(CurrentCamera:GetChildren()) do
			if Child:IsA(ClassName) and Child.Enabled and (not Callback or not Callback(Child)) then
				T[#T + 1] = Child
				Child.Enabled = false
			end
		end
		for _, Child in ipairs(Lighting:GetChildren()) do
			if Child:IsA(ClassName) and Child.Enabled and (not Callback or not Callback(Child)) then
				T[#T + 1] = Child
				Child.Enabled = false
			end
		end
		ChildAddedConnection = CurrentCamera.ChildAdded:Connect(function(Child)
			-- upvalues: ClassName (upval), Callback (upval), T (upval), trySuppress (upval)
			trySuppress(Child)
		end)
		ChildAddedConnection1 = Lighting.ChildAdded:Connect(function(Child)
			-- upvalues: ClassName (upval), Callback (upval), T (upval), trySuppress (upval)
			trySuppress(Child)
		end)
	end, function()
		-- upvalues: T (ref), ChildAddedConnection (ref), ChildAddedConnection1 (ref)
		for _, Value in ipairs(T) do
			if Value.Parent then
				Value.Enabled = true
			end
		end
		if ChildAddedConnection then
			ChildAddedConnection:Disconnect()
			ChildAddedConnection = nil
		end
		if ChildAddedConnection1 then
			ChildAddedConnection1:Disconnect()
			ChildAddedConnection1 = nil
		end
		T = {}
	end
end

local PostEffect, PostEffect2 = makeEffectOverride("PostEffect", function(p1): boolean
	return p1.Name:sub(1, 7) == "Freecam"
end)
local v8 = nil

local function doToggleMasterEffects()
	-- upvalues: Inverted (ref), PostEffect (copy), PostEffect2 (copy), v8 (ref)
	Inverted = not Inverted
	
	if Inverted then
		PostEffect()
		
		return
	end
	PostEffect2()
	
	for _, Value in ipairs(v8) do
		local GetResult = Value.get()
		
		if GetResult then
			GetResult.Enabled = false
		end
	end
end

local function doToggleDoF()
	-- upvalues: Result3_1 (ref), Inverted (ref), v1 (ref)
	if Result3_1 and not Inverted then return end
	local v9 = v1
	
	if v9 then
		v9.Enabled = not v9.Enabled
	end
end

local function doToggleBloom()
	-- upvalues: Result3_1 (ref), Inverted (ref), v2 (ref)
	if Result3_1 and not Inverted then return end
	local v9 = v2
	
	if v9 then
		v9.Enabled = not v9.Enabled
	end
end

local function doToggleBlur()
	-- upvalues: Result3_1 (ref), Inverted (ref), v3 (ref)
	if Result3_1 and not Inverted then return end
	local v9 = v3
	
	if v9 then
		v9.Enabled = not v9.Enabled
	end
end

local function doToggleColorCorrection()
	-- upvalues: Result3_1 (ref), Inverted (ref), v4 (ref)
	if Result3_1 and not Inverted then return end
	local v9 = v4
	
	if v9 then
		v9.Enabled = not v9.Enabled
	end
end

local function doToggleSunRays()
	-- upvalues: Result3_1 (ref), Inverted (ref), v5 (ref)
	if Result3_1 and not Inverted then return end
	local v9 = v5
	
	if v9 then
		v9.Enabled = not v9.Enabled
	end
end

local function doToggleColorGrading()
	-- upvalues: Result3_1 (ref), Inverted (ref), v6 (ref)
	if Result3_1 and not Inverted then return end
	local v9 = v6
	
	if v9 then
		v9.Enabled = not v9.Enabled
	end
end

v8 = {
	{
		key = "DepthOfField",
		class = "DepthOfFieldEffect",
		get = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		set = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end,
		props = {
			"FarIntensity",
			"NearIntensity",
			"FocusDistance",
			"InFocusRadius"
		}
	},
	{
		key = "Bloom",
		class = "BloomEffect",
		get = function()
			-- upvalues: v2 (ref)
			return v2
		end,
		set = function(p1)
			-- upvalues: v2 (ref)
			v2 = p1
		end,
		props = { "Intensity", "Size", "Threshold" }
	},
	{
		key = "Blur",
		class = "BlurEffect",
		get = function()
			-- upvalues: v3 (ref)
			return v3
		end,
		set = function(p1)
			-- upvalues: v3 (ref)
			v3 = p1
		end,
		props = { "Size" }
	},
	{
		key = "ColorCorrection",
		class = "ColorCorrectionEffect",
		get = function()
			-- upvalues: v4 (ref)
			return v4
		end,
		set = function(p1)
			-- upvalues: v4 (ref)
			v4 = p1
		end,
		props = { "Brightness", "Contrast", "Saturation", "TintColor" }
	},
	{
		key = "SunRays",
		class = "SunRaysEffect",
		get = function()
			-- upvalues: v5 (ref)
			return v5
		end,
		set = function(p1)
			-- upvalues: v5 (ref)
			v5 = p1
		end,
		props = { "Intensity", "Spread" }
	},
	{
		key = "ColorGrading",
		class = "ColorGradingEffect",
		parent = Result4_1 and Lighting or nil,
		get = function()
			-- upvalues: v6 (ref)
			return v6
		end,
		set = function(p1)
			-- upvalues: v6 (ref)
			v6 = p1
		end,
		props = { "TonemapperPreset" }
	}
}
local ChildAddedConnection = nil
local PlayerAddedConnection = nil
local PlayerRemovingConnection = nil
local Inverted1 = false
local DefaultZoom = Data.PlayerLock.DefaultZoom
local DefaultHeight = Data.PlayerLock.DefaultHeight
local Players1 = {}
local Index = 1
local RootPart = nil
local Inverted2 = false
local Inverted3 = false
local ClockTime = -math.huge
local ClockTime1 = -math.huge
local Data3 = {
	movement = Data.Movement.Stiffness,
	pan = Data.Pan.Stiffness,
	fov = Data.Fov.Stiffness,
	roll = Data.Roll.Stiffness
}
local Humanoid = nil
local Module = {}
Module.__index = Module

function Module.new(Fov, Vector: number)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.f = Fov
	Meta.p = Vector
	Meta.v = Vector * 0
	
	return Meta
end

function Module:Update(Scale, FovResult)
	-- upvalues: ExpFunction (copy)
	local ScaledF = self.f * 2 * math.pi
	local V = self.v
	local FovResultDelta = FovResult - self.p
	local ExpResult = ExpFunction(-ScaledF * Scale)
	local NewFovResult = FovResult + (V * Scale - FovResultDelta * (ScaledF * Scale + 1)) * ExpResult
	self.p = NewFovResult
	self.v = (ScaledF * Scale * (FovResultDelta * ScaledF - V) + V) * ExpResult
	
	return NewFovResult
end

function Module:SetFreq(p1)
	self.f = p1
end

function Module:Reset(Vector: number)
	self.p = Vector
	self.v = Vector * 0
end

local _Vector3 = Vector3.new()
local _Vector3_1 = Vector3.new()
local FieldOfView = 0
local NewModule = Module.new(Data3.movement, (Vector3.new()))
local NewModule1 = Module.new(Data3.pan, Vector2.new())
local NewModule2 = Module.new(Data3.fov, 0)
local NewModule3 = Module.new(Data3.roll, 0)
local T = {}
local T1 = {}
local Config = { movement = 1, pan = 1, fov = 1, roll = 1 }
local Flag = false
local Reset = nil
local Flag1 = false
local v9 = 1
local List = {}
local Flag2 = false
local Flag3 = false

local function findPlayerLockRootPart(A: number)
	-- upvalues: Players1 (ref), Index (ref), Inverted1 (ref)
	if not Players1 or #Players1 < 1 then
		return nil
	end
	local Humanoid = nil
	for _ = 1, #Players1 do
		Index = (Index - 1 + A) % #Players1 + 1
		local Player = Players1[Index]
		local Character = Player and Player.Character
		
		if Character then
			Humanoid = Character:FindFirstChildOfClass("Humanoid")
			
			if Humanoid and Humanoid.RootPart then
				return Humanoid.RootPart
			end
		end
		if A == 0 then
			A = 1
		end
	end
	Inverted1 = false
	
	return nil
end

local List1 = {
	{ name = "Custom", color = nil },
	{ name = "White", color = Color3.new(1, 1, 1) },
	{ name = "Warm", color = Color3.fromRGB(255, 230, 200) },
	{ name = "Cool", color = Color3.fromRGB(200, 220, 255) },
	{ name = "Red", color = Color3.new(1, 0, 0) },
	{ name = "Green", color = Color3.new(0, 1, 0) },
	{ name = "Blue", color = Color3.new(0, 0, 1) },
	{ name = "Yellow", color = Color3.new(1, 1, 0) },
	{ name = "Cyan", color = Color3.new(0, 1, 1) },
	{ name = "Magenta", color = Color3.new(1, 0, 1) },
	{ name = "Orange", color = Color3.fromRGB(255, 140, 0) },
	{ name = "Purple", color = Color3.fromRGB(128, 0, 255) }
}
local Index1 = 1
local _Color3 = Color3.new(1, 1, 1)

local function makeEffectGroup(Name, Toggle, Callback, p1, p2)
	local Modes = {
		{
			type = "toggle",
			name = "Enable",
			toggle = Toggle,
			isEnabled = function()
				-- upvalues: Callback (copy)
				local CallbackResult = Callback()
				
				return CallbackResult and CallbackResult.Enabled
			end
		}
	}
	
	for _, Value in ipairs(p1 or {}) do
		Modes[#Modes + 1] = {
			type = "axis",
			name = Value.name,
			adj = Value.adjCfg.Adj,
			min = Value.adjCfg.Min,
			max = Value.adjCfg.Max,
			get = function()
				-- upvalues: Callback (copy), Value (copy)
				local CallbackResult = Callback()
				
				return CallbackResult and CallbackResult[Value.prop] or 0
			end,
			set = function(p3)
				-- upvalues: Callback (copy), Value (copy)
				local CallbackResult = Callback()
				
				if CallbackResult then
					CallbackResult[Value.prop] = p3
				end
			end
		}
	end
	for _, Value1 in ipairs(p2 or {}) do
		Modes[#Modes + 1] = Value1
	end
	return { type = "group", name = Name, modes = Modes }
end

local function makeTintChannel(Text)
	-- upvalues: Result5_1 (ref), v4 (ref), _Color3 (ref), Index1 (ref)
	return if Result5_1 then {
		type = "axis",
		adj = 64,
		min = 0,
		max = 255,
		format = "%.0f",
		name = "Tint " .. Text,
		get = function()
			-- upvalues: v4 (upval), _Color3 (upval), Text (copy)
			return (v4 and v4.TintColor or _Color3)[Text] * 255
		end,
		set = function(A: number)
			-- upvalues: v4 (upval), _Color3 (upval), Text (copy), Index1 (upval)
			local TintColor = v4 and v4.TintColor or _Color3
			local R = TintColor.R
			local G = TintColor.G
			local B = TintColor.B
			
			if Text == "R" then
				R = A / 255
			elseif Text == "G" then
				G = A / 255
			else
				B = A / 255
			end
			_Color3 = Color3.new(R, G, B)
			Index1 = 1
			
			if v4 then
				v4.TintColor = _Color3
			end
		end
	} else {
		type = "axis",
		adj = 0.02,
		min = 0,
		max = 1,
		name = "Tint " .. Text,
		get = function()
			-- upvalues: _Color3 (upval), Text (copy)
			return _Color3[Text]
		end,
		set = function(p3)
			-- upvalues: _Color3 (upval), Text (copy), Index1 (upval), v4 (upval)
			local R = _Color3.R
			local G = _Color3.G
			local B = _Color3.B
			
			if Text == "R" then
				R = p3
			elseif Text == "G" then
				G = p3
			else
				B = p3
			end
			_Color3 = Color3.new(R, G, B)
			Index1 = 1
			
			if v4 then
				v4.TintColor = _Color3
			end
		end
	}
end

local function makeSpeedStiffnessGroup(Name, Fov, Str, Str1, NewResult)
	-- upvalues: Config (copy), Data3 (copy)
	return {
		type = "group",
		name = Name,
		modes = {
			{
				type = "axis",
				name = "Speed",
				adj = Fov.AdjSpeed,
				min = Fov.MinSpeed,
				max = Fov.MaxSpeed,
				get = function()
					-- upvalues: Config (upval), Str (copy)
					return Config[Str]
				end,
				set = function(p3)
					-- upvalues: Config (upval), Str (copy)
					Config[Str] = p3
				end
			},
			{
				type = "axis",
				name = "Stiffness",
				adj = Fov.AdjStiffness,
				min = Fov.MinStiffness,
				max = Fov.MaxStiffness,
				get = function()
					-- upvalues: Data3 (upval), Str1 (copy)
					return Data3[Str1]
				end,
				set = function(p3)
					-- upvalues: Data3 (upval), Str1 (copy), NewResult (copy)
					Data3[Str1] = p3
					NewResult:SetFreq(p3)
				end
			}
		}
	}
end

local function buildCustomEffectsGroup()
	-- upvalues: doToggleMasterEffects (copy), Inverted (ref), makeEffectGroup (copy), doToggleDoF (copy), v1 (ref), Data (copy), doToggleBloom (copy), v2 (ref), doToggleBlur (copy), v3 (ref), doToggleColorCorrection (copy), v4 (ref), List1 (copy), Index1 (ref), _Color3 (ref), Result5_1 (ref), makeTintChannel (copy), doToggleSunRays (copy), v5 (ref), doToggleColorGrading (copy), v6 (ref), Result3_1 (ref)
	local GroupInfo = {
		type = "group",
		name = "Custom Post Processing",
		modes = {
			{
				type = "toggle",
				name = "Enable",
				toggle = doToggleMasterEffects,
				isEnabled = function()
					-- upvalues: Inverted (upval)
					return Inverted
				end
			},
			makeEffectGroup("Depth of Field", doToggleDoF, function()
				-- upvalues: v1 (upval)
				return v1
			end, {
				{
					name = "Far",
					prop = "FarIntensity",
					adjCfg = Data.DoF.FarIntensity
				},
				{
					name = "Near",
					prop = "NearIntensity",
					adjCfg = Data.DoF.NearIntensity
				},
				{
					name = "Focus Distance",
					prop = "FocusDistance",
					adjCfg = Data.DoF.FocusDistance
				},
				{
					name = "Focus Radius",
					prop = "InFocusRadius",
					adjCfg = Data.DoF.FocusRadius
				}
			}),
			makeEffectGroup("Bloom", doToggleBloom, function()
				-- upvalues: v2 (upval)
				return v2
			end, {
				{
					name = "Intensity",
					prop = "Intensity",
					adjCfg = Data.Bloom.Intensity
				},
				{ name = "Size", prop = "Size", adjCfg = Data.Bloom.Size },
				{
					name = "Threshold",
					prop = "Threshold",
					adjCfg = Data.Bloom.Threshold
				}
			}),
			makeEffectGroup("Blur", doToggleBlur, function()
				-- upvalues: v3 (upval)
				return v3
			end, {
				{ name = "Size", prop = "Size", adjCfg = Data.Blur.Size }
			}),
			makeEffectGroup("Color Correction", doToggleColorCorrection, function()
				-- upvalues: v4 (upval)
				return v4
			end, {
				{
					name = "Brightness",
					prop = "Brightness",
					adjCfg = Data.ColorCorrection.Brightness
				},
				{
					name = "Contrast",
					prop = "Contrast",
					adjCfg = Data.ColorCorrection.Contrast
				},
				{
					name = "Saturation",
					prop = "Saturation",
					adjCfg = Data.ColorCorrection.Saturation
				}
			}, {
				{
					type = "cycle",
					name = "Tint",
					items = function()
						-- upvalues: List1 (upval)
						return List1
					end,
					getIndex = function()
						-- upvalues: Index1 (upval)
						return Index1
					end,
					setIndex = function(Value)
						-- upvalues: Index1 (upval), v4 (upval), _Color3 (upval), List1 (upval), Result5_1 (upval)
						Index1 = Value
						
						if v4 then
							if Value == 1 then
								v4.TintColor = _Color3
								
								return
							end
							local Color = List1[Value].color
							v4.TintColor = Color
							
							if not Result5_1 then
								_Color3 = Color
							end
						end
					end,
					displayItem = function(p3)
						return p3.name
					end
				},
				makeTintChannel("R"),
				makeTintChannel("G"),
				(makeTintChannel("B"))
			}),
			makeEffectGroup("Sun Rays", doToggleSunRays, function()
				-- upvalues: v5 (upval)
				return v5
			end, {
				{
					name = "Intensity",
					prop = "Intensity",
					adjCfg = Data.SunRays.Intensity
				},
				{
					name = "Spread",
					prop = "Spread",
					adjCfg = Data.SunRays.Spread
				}
			}),
			(makeEffectGroup("Color Grading", doToggleColorGrading, function()
				-- upvalues: v6 (upval)
				return v6
			end, nil, {
				{
					type = "cycle",
					name = "Tonemap",
					items = function()
						return {
							Enum.TonemapperPreset.Default,
							Enum.TonemapperPreset.Retro
						}
					end,
					getIndex = function(): number
						-- upvalues: v6 (upval)
						return if v6 and v6.TonemapperPreset == Enum.TonemapperPreset.Retro then 2 else 1
					end,
					setIndex = function(p3)
						-- upvalues: v6 (upval)
						if v6 then
							v6.TonemapperPreset = ({
								Enum.TonemapperPreset.Default,
								Enum.TonemapperPreset.Retro
							})[p3]
						end
					end,
					displayItem = function(p3)
						return p3.Name
					end
				}
			}))
		}
	}
	
	if Result3_1 then
		for i = 2, #GroupInfo.modes do
			GroupInfo.modes[i].disabled = function(): boolean
				-- upvalues: Inverted (upval)
				return not Inverted
			end
			
		end
	end
	return GroupInfo
end

local _modes = {
	buildCustomEffectsGroup(),
	{
		type = "group",
		name = "Player Lock",
		modes = {
			{
				type = "toggle",
				name = "Enable",
				toggle = function()
					-- upvalues: Inverted1 (ref), DefaultZoom (ref), Data (copy), DefaultHeight (ref), RootPart (ref), findPlayerLockRootPart (copy)
					Inverted1 = not Inverted1
					
					if Inverted1 then
						DefaultZoom = Data.PlayerLock.DefaultZoom
						DefaultHeight = Data.PlayerLock.DefaultHeight
						RootPart = findPlayerLockRootPart(0)
					end
				end,
				isEnabled = function()
					-- upvalues: Inverted1 (ref)
					return Inverted1
				end
			},
			{
				type = "cycle",
				name = "Target",
				items = function()
					-- upvalues: Players1 (ref)
					return Players1
				end,
				getIndex = function()
					-- upvalues: Index (ref)
					return Index
				end,
				setIndex = function(Value)
					-- upvalues: Index (ref), Players1 (ref), RootPart (ref)
					Index = Value
					local Player = Players1[Value]
					local Character = Player and Player.Character
					
					if Character then
						local Humanoid = Character:FindFirstChildOfClass("Humanoid")
						RootPart = Humanoid and Humanoid.RootPart or nil
					else
						RootPart = nil
					end
				end,
				displayItem = function(p3)
					return p3.Name
				end
			}
		}
	},
	{
		type = "group",
		name = if Result6_1 then "UI Visibility" else "UI",
		modes = {
			{
				type = "toggle",
				name = "Screen GUIs",
				toggle = function()
					-- upvalues: Inverted2 (ref), Methods (ref), Freecam (ref)
					Inverted2 = not Inverted2
					
					if Methods then
						for _, Value in pairs(Methods.getScreenGuis()) do
							if Value.Parent and Value ~= Freecam then
								Value.Enabled = Inverted2
							end
						end
					end
				end,
				isEnabled = function()
					-- upvalues: Inverted2 (ref)
					return Inverted2
				end
			},
			{
				type = "toggle",
				name = "Leaderboard",
				toggle = function()
					-- upvalues: Inverted3 (ref), StarterGui (copy)
					Inverted3 = not Inverted3
					StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, Inverted3)
				end,
				isEnabled = function()
					-- upvalues: Inverted3 (ref)
					return Inverted3
				end
			}
		}
	},
	makeSpeedStiffnessGroup("Movement", Data.Movement, "movement", "movement", NewModule),
	makeSpeedStiffnessGroup("Field of View", Data.Fov, "fov", "fov", NewModule2),
	makeSpeedStiffnessGroup(if Result6_1 then "Roll" else "Tilt", Data.Roll, "roll", "roll", NewModule3),
	(makeSpeedStiffnessGroup(if Result6_1 then "Rotation" else "Pan", Data.Pan, "pan", "pan", NewModule1))
}

if Result6_1 then
	_modes = {
		_modes[4], _modes[7], _modes[6], _modes[5], _modes[1], _modes[2], _modes[3]
	}
end
local isDisabled: ((any) -> any)? = nil
local nextEnabledIndex: ((any, number, any) -> number)? = nil

if Result3_1 then
	isDisabled = function(p3)
		return p3.disabled and p3.disabled()
	end
	
	nextEnabledIndex = function(Modes, Index: number, p3): number
		-- upvalues: isDisabled (ref)
		local CountModes = #Modes
		
		for _ = 1, CountModes do
			Index = (Index - 1 + p3) % CountModes + 1
			
			if not isDisabled(Modes[Index]) then
				return Index
			end
		end
		return Index
	end
end
local function currentMode() --[[ Line: 805 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: List (ref), _modes (ref), v9 (ref)
	if #List > 0 then
		local Item = List[#List]
		
		return Item.modes[Item.index]
	else
		return _modes[v9]
	end
end

local function createBinding(Parent, p3)
	local InputBinding = Instance.new("InputBinding")
	
	if p3.keyCode then
		InputBinding.KeyCode = p3.keyCode
	end
	if p3.up then
		InputBinding.Up = p3.up
	end
	if p3.down then
		InputBinding.Down = p3.down
	end
	if p3.left then
		InputBinding.Left = p3.left
	end
	if p3.right then
		InputBinding.Right = p3.right
	end
	if p3.scale then
		InputBinding.Scale = p3.scale
	end
	if p3.vector2Scale then
		InputBinding.Vector2Scale = p3.vector2Scale
	end
	if p3.responseCurve then
		InputBinding.ResponseCurve = p3.responseCurve
	end
	if p3.primaryModifier then
		InputBinding.PrimaryModifier = p3.primaryModifier
	end
	InputBinding.Parent = Parent
	
	return InputBinding
end

local function createAction(InputContext, Fov)
	-- upvalues: createBinding (copy)
	local InputAction = Instance.new("InputAction")
	InputAction.Name = Fov.name
	InputAction.Type = Fov.type
	InputAction.Parent = InputContext
	
	for _, Binding in ipairs(Fov.bindings) do
		createBinding(InputAction, Binding)
	end
	return InputAction
end

local function makeDoubleTapHandler(p3, p4, p5)
	local v10 = nil
	local A = 0
	
	return function(Value: number)
		-- upvalues: v10 (ref), p3 (copy), A (ref), p4 (copy), p5 (copy)
		if math.abs(Value) > 0.01 then
			local ClockTime = os.clock()
			
			if v10 == nil or not (ClockTime - v10 <= p3) then
				v10 = ClockTime
			else
				if p4 <= ClockTime - A then
					p5()
					A = ClockTime
				end
				v10 = nil
			end
		end
	end, function()
		-- upvalues: v10 (ref)
		v10 = nil
	end
end

local function createIASContexts()
	-- upvalues: Data (copy), Result7_1 (ref), StarterPlayer (copy), Humanoid (ref), createAction (copy), T (copy), T1 (copy), Reset (ref), _Vector3_1 (ref), NewModule3 (copy), Flag (ref), Result3_1 (ref), Flag1 (ref), Flag3 (ref), List (ref), nextEnabledIndex (ref), _modes (ref), v9 (ref), Flag2 (ref), isDisabled (ref), currentMode (copy)
	local Actions = Data.Actions
	local Folder = nil
	
	if Result7_1 then
		local FreecamInput = Instance.new("Folder")
		FreecamInput.Name = "FreecamInput"
		FreecamInput.Parent = StarterPlayer
		script.Destroying:Connect(function()
			-- upvalues: FreecamInput (copy)
			FreecamInput:Destroy()
		end)
		Folder = FreecamInput
	else
		Folder = script
	end
	local FreecamToggleContext = Instance.new("InputContext")
	FreecamToggleContext.Name = "FreecamToggleContext"
	FreecamToggleContext.Priority = 3000
	FreecamToggleContext.Sink = false
	FreecamToggleContext.Enabled = true
	FreecamToggleContext.Parent = Folder
	Humanoid = createAction(FreecamToggleContext, Actions.Toggle)
	local FreecamInputContext = Instance.new("InputContext")
	FreecamInputContext.Name = "FreecamInputContext"
	FreecamInputContext.Priority = 2000
	FreecamInputContext.Sink = true
	FreecamInputContext.Enabled = false
	FreecamInputContext.Parent = Folder
	T._sinkContext = FreecamInputContext
	T1.Pan = createAction(FreecamInputContext, Actions.Pan)
	T1.MovementMove = createAction(FreecamInputContext, Actions.MovementMove)
	T1.MovementElevate = createAction(FreecamInputContext, Actions.MovementElevate)
	T1.Fov = createAction(FreecamInputContext, Actions.Fov)
	T1.Shift = createAction(FreecamInputContext, Actions.Shift)
	local Action = createAction(FreecamInputContext, Actions.Tilt)
	T1.Tilt = Action
	local detect = nil
	local Threshold = Data.DoubleTap.Threshold
	local Debounce = Data.DoubleTap.Debounce
	
	local function v185()
		-- upvalues: _Vector3_1 (upval), NewModule3 (upval), Flag (upval)
		_Vector3_1 = Vector3.new(_Vector3_1.x, _Vector3_1.y, 0)
		NewModule3:Reset(0)
		Flag = true
	end
	
	local v10 = nil
	local A = 0
	
	Reset = function()
		-- upvalues: v10 (ref)
		v10 = nil
	end
	
	detect = function(Value: number)
		-- upvalues: v10 (ref), Threshold (copy), A (ref), Debounce (copy), v185 (copy)
		if math.abs(Value) > 0.01 then
			local ClockTime = os.clock()
			
			if v10 == nil or not (ClockTime - v10 <= Threshold) then
				v10 = ClockTime
			else
				if Debounce <= ClockTime - A then
					v185()
					A = ClockTime
				end
				v10 = nil
			end
		end
	end
	
	Action.StateChanged:Connect(function(Value: number)
		-- upvalues: Flag (upval), detect (ref)
		if not Flag then
			detect(Value)
			
			return
		end
		if math.abs(Value) < 0.01 then
			Flag = false
		end
	end)
	createAction(FreecamInputContext, Actions.ModeToggle).StateChanged:Connect(function(OldState)
		-- upvalues: Result3_1 (upval), Flag1 (upval), Flag3 (upval), List (upval), nextEnabledIndex (upval), _modes (upval), v9 (upval), Flag2 (upval)
		if not OldState then return end
		if Result3_1 then
			if not Flag1 then
				Flag1 = true
				
				return
			end
			if Flag3 then
				Flag3 = false
				
				return
			end
			if #List > 0 then
				local Item = List[#List]
				local NextEnabledIndexResult = nextEnabledIndex(Item.modes, Item.index, -1)
				
				if NextEnabledIndexResult < Item.index then
					Item.index = NextEnabledIndexResult
				else
					List[#List] = nil
				end
			else
				local NextEnabledIndexResult1 = nextEnabledIndex(_modes, v9, -1)
				
				if NextEnabledIndexResult1 < v9 then
					v9 = NextEnabledIndexResult1
				else
					Flag1 = false
				end
			end
		elseif not Flag1 then
			Flag1 = true
		else
			if Flag2 then
				Flag2 = false
				
				return
			end
			if #List > 0 then
				List[#List] = nil
			else
				Flag1 = false
			end
		end
	end)
	createAction(FreecamInputContext, Actions.ModeNext).StateChanged:Connect(function(OldState)
		-- upvalues: Result3_1 (upval), Flag1 (upval), Flag3 (upval), List (upval), nextEnabledIndex (upval), v9 (upval), _modes (upval), Flag2 (upval)
		if not OldState then return end
		if Result3_1 then
			if not Flag1 then
				Flag1 = true
				
				return
			end
			if Flag3 then
				Flag3 = false
				
				return
			end
			if #List > 0 then
				local Item = List[#List]
				Item.index = nextEnabledIndex(Item.modes, Item.index, 1)
				
				return
			else
				v9 = nextEnabledIndex(_modes, v9, 1)
				
				return
			end
		elseif not Flag1 then
			return
		end
		if Flag2 then return end
		if #List > 0 then
			local Item = List[#List]
			Item.index = Item.index % #Item.modes + 1
			
			return
		end
		local Mode = _modes[v9]
		
		if Mode.type == "group" then
			table.insert(List, { index = 1, modes = Mode.modes, groupName = Mode.name })
			
			return
		end
		if Mode.type == "toggle" then
			Mode.toggle()
			
			return
		end
		if Mode.type == "cycle" then
			local ItemsResult = Mode.items()
			
			if #ItemsResult > 0 then
				Mode.setIndex(Mode.getIndex() % #ItemsResult + 1)
			end
		elseif Mode.type == "action" then
			Mode.action()
		else
			if Mode.type == "axis" then
				Flag2 = true
			end
		end
	end)
	local Action1 = createAction(FreecamInputContext, Actions.ModeAxis)
	Action1.StateChanged:Connect(function(OldState: number)
		-- upvalues: Flag1 (upval), Result3_1 (upval), List (upval), _modes (upval), v9 (upval), Flag3 (upval), isDisabled (upval), Flag2 (upval), currentMode (upval)
		if not Flag1 or OldState == 0 then return end
		if Result3_1 then
			local CurrentModeResult = currentMode()
			if Flag3 then
				if CurrentModeResult.type == "toggle" then
					CurrentModeResult.toggle()
					
					return
				end
				if CurrentModeResult.type == "cycle" then
					local ItemsResult = CurrentModeResult.items()
					
					if #ItemsResult > 0 then
						if OldState > 0 then
							CurrentModeResult.setIndex(CurrentModeResult.getIndex() % #ItemsResult + 1)
						else
							CurrentModeResult.setIndex((CurrentModeResult.getIndex() - 2) % #ItemsResult + 1)
						end
					end
				elseif CurrentModeResult.type == "action" then
					CurrentModeResult.action()
				else
					if CurrentModeResult.type == "axis" then return end
				end
			elseif OldState > 0 then
				if isDisabled(CurrentModeResult) then return end
				if CurrentModeResult.type == "group" then
					table.insert(List, {
						index = 1,
						modes = CurrentModeResult.modes,
						groupName = CurrentModeResult.name
					})
					
					return
				end
				if CurrentModeResult.type == "action" then
					CurrentModeResult.action()
				else
					Flag3 = true
				end
			elseif OldState < 0 then
				Flag3 = false
				
				if #List > 0 then
					List[#List] = nil
				else
					Flag1 = false
				end
			end
		else
			if Flag2 then return end
			if #List > 0 then
				local CurrentModeResult = currentMode()
				if CurrentModeResult.type == "group" then
					table.insert(List, {
						index = 1,
						modes = CurrentModeResult.modes,
						groupName = CurrentModeResult.name
					})
					
					return
				end
				if CurrentModeResult.type == "toggle" then
					CurrentModeResult.toggle()
					
					return
				end
				if CurrentModeResult.type == "cycle" then
					local ItemsResult = CurrentModeResult.items()
					
					if #ItemsResult == 0 then return end
					if OldState > 0 then
						CurrentModeResult.setIndex(CurrentModeResult.getIndex() % #ItemsResult + 1)
						
						return
					end
					if OldState < 0 then
						CurrentModeResult.setIndex((CurrentModeResult.getIndex() - 2) % #ItemsResult + 1)
					end
				elseif CurrentModeResult.type == "action" then
					CurrentModeResult.action()
				end
			elseif OldState > 0 then
				v9 = v9 % #_modes + 1
			else
				if OldState < 0 then
					v9 = (v9 - 2) % #_modes + 1
				end
			end
		end
	end)
	T1.ModeAxis = Action1
end

createIASContexts()

function T.Movement(): Vector3
	-- upvalues: T1 (copy), Config (copy), Data (copy)
	local State = T1.MovementMove:GetState()
	
	return Vector3.new(State.X, T1.MovementElevate:GetState(), State.Y) * (Config.movement * (T1.Shift:GetState() and Data.Movement.ShiftMul or 1))
end

function T.Pan(): Vector2
	-- upvalues: T1 (copy), Config (copy)
	local State = T1.Pan:GetState()
	
	return Vector2.new(State.Y, -State.X) * Config.pan
end

function T.Fov()
	-- upvalues: T1 (copy), Config (copy)
	return T1.Fov:GetState() * Config.fov
end

function T.Roll()
	-- upvalues: Flag (ref), T1 (copy), Config (copy)
	return (if Flag then 0 else T1.Tilt:GetState()) * Config.roll
end

function T.ModeControl(Scale)
	-- upvalues: Flag1 (ref), Result3_1 (ref), Flag3 (ref), List (ref), Flag2 (ref), _modes (ref), v9 (ref), T1 (copy), ClampFunction (copy), currentMode (copy)
	if not Flag1 then return end
	if Result3_1 then
		if not Flag3 then return end
	elseif #List == 0 and not Flag2 then
		return
	end
	local CurrentModeResult = currentMode()
	if CurrentModeResult.type ~= "axis" then return end
	local ScaledState = T1.ModeAxis:GetState() * CurrentModeResult.adj * Scale
	
	if ScaledState ~= 0 then
		CurrentModeResult.set((ClampFunction(CurrentModeResult.get() + ScaledState, CurrentModeResult.min, CurrentModeResult.max)))
	end
end

function T.StartCapture()
	-- upvalues: T (copy)
	T._sinkContext.Enabled = true
end

function T.StopCapture()
	-- upvalues: T (copy), Flag (ref), Reset (ref), Flag1 (ref), Result3_1 (ref), List (ref), Flag3 (ref), Flag2 (ref)
	T._sinkContext.Enabled = false
	Flag = false
	
	if Reset then
		Reset()
	end
	Flag1 = false
	
	if Result3_1 then
		table.clear(List)
		Flag3 = false
	else
		List = {}
	end
	Flag2 = false
end

function T.getModeActive()
	-- upvalues: Flag1 (ref)
	return Flag1
end

function T.getModeName()
	-- upvalues: List (ref), _modes (ref), v9 (ref), currentMode (copy)
	local CurrentModeResult = currentMode()
	return CurrentModeResult.name
end

function T.getModeBreadcrumb(): string
	-- upvalues: List (ref)
	if #List == 0 then
		return ""
	end
	local List1 = {}
	
	for _, Value in ipairs(List) do
		table.insert(List1, Value.groupName)
	end
	return table.concat(List1, " › ")
end

function T.getModeDisplay()
	-- upvalues: List (ref), _modes (ref), v9 (ref), Result5_1 (ref), currentMode (copy)
	local CurrentModeResult = currentMode()
	if CurrentModeResult.type == "group" then
		return ""
	elseif CurrentModeResult.type == "axis" then
		return string.format(Result5_1 and CurrentModeResult.format or "%.2f", CurrentModeResult.get())
	elseif CurrentModeResult.type == "toggle" then
		return if CurrentModeResult.isEnabled() then "ON" else "OFF"
	elseif CurrentModeResult.type ~= "cycle" then
		return if CurrentModeResult.type == "action" then "(fire)" else ""
	else
		local ItemsResult = CurrentModeResult.items()
		
		if #ItemsResult == 0 then
			return "None"
		else
			local ItemsResultEntry = ItemsResult[CurrentModeResult.getIndex()]
			
			return ItemsResultEntry and CurrentModeResult.displayItem(ItemsResultEntry) or "None"
		end
	end
end

function T.getModeHint()
	-- upvalues: _modes (ref), v9 (ref), List (ref), Flag2 (ref), currentMode (copy)
	local Mode = _modes[v9]
	
	local function lrVerb(Type) --[[ Line: 1167 | Recovered 2 calls inlined by the compiler ]]
		return if Type == "axis" then "Hold to adjust" elseif Type == "toggle" then "Tap to flip" elseif Type == "cycle" then "Tap to cycle" elseif Type == "action" then "Tap to fire" elseif Type == "group" then "Enter" else nil
	end
	
	if #List > 0 then
		local Item = List[#List]
		local Text = "[↑] Back  [↓] " .. Item.modes[Item.index % #Item.modes + 1].name
		local CurrentModeResult = currentMode()
		local Type = CurrentModeResult.type
		local LrVerbResult = lrVerb(Type)
		
		return {
			nav = Text,
			action = LrVerbResult and "[←][→] " .. LrVerbResult or ""
		}
	elseif Flag2 then
		local Type = Mode.type
		local LrVerbResult = lrVerb(Type)
		
		return {
			nav = "[↑] Back",
			action = LrVerbResult and "[←][→] " .. LrVerbResult or ""
		}
	else
		local Type = Mode.type
		
		return {
			nav = "[↑] Close  [↓] " .. (if Type == "group" then "Enter" elseif Type == "toggle" then "Flip" elseif Type == "cycle" then "Cycle" elseif Type == "action" then "Fire" elseif Type == "axis" then "Adjust" else "Select"),
			action = "[←] " .. _modes[(v9 - 2) % #_modes + 1].name .. "  [→] " .. _modes[v9 % #_modes + 1].name
		}
	end
end

function T.getTintColorName()
	-- upvalues: Index1 (ref), List1 (copy)
	return if Index1 >= 1 and Index1 <= #List1 then List1[Index1].name else "Custom"
end

function T.getActiveGroupName()
	-- upvalues: Flag1 (ref), List (ref)
	return if Flag1 and #List ~= 0 then List[1].groupName else nil
end

if Result3_1 then
	T._navigationStack = List
	T._modes = _modes
	
	function T._getModeIndex()
		-- upvalues: v9 (ref)
		return v9
	end
	
	function T._isMonitorItemSelected()
		-- upvalues: Flag3 (ref)
		return Flag3
	end
end
local List2 = {
	{
		key = "bloom",
		group = "Custom Post Processing",
		get = function()
			-- upvalues: v2 (ref)
			return v2
		end,
		fmt = function(p3): string
			return string.format("Intensity: %.2f  Size: %.1f\nThreshold: %.2f", p3.Intensity, p3.Size, p3.Threshold)
		end
	},
	{
		key = "blur",
		group = "Custom Post Processing",
		get = function()
			-- upvalues: v3 (ref)
			return v3
		end,
		fmt = function(p3): string
			return string.format("Size: %.1f", p3.Size)
		end
	},
	{
		key = "cc",
		group = "Custom Post Processing",
		get = function()
			-- upvalues: v4 (ref)
			return v4
		end,
		fmt = function(ColorCorrectionEffect): string
			-- upvalues: T (copy)
			return string.format("Brightness: %.2f  Contrast: %.2f\nSaturation: %.2f  Tint: %s", ColorCorrectionEffect.Brightness, ColorCorrectionEffect.Contrast, ColorCorrectionEffect.Saturation, T.getTintColorName())
		end
	},
	{
		key = "sunrays",
		group = "Custom Post Processing",
		get = function()
			-- upvalues: v5 (ref)
			return v5
		end,
		fmt = function(p3): string
			return string.format("Intensity: %.2f  Spread: %.2f", p3.Intensity, p3.Spread)
		end
	},
	{
		key = "colorgrading",
		group = "Custom Post Processing",
		get = function()
			-- upvalues: v6 (ref)
			return v6
		end,
		fmt = function(p3): string
			return string.format("Color Grading: %s", p3.TonemapperPreset.Name)
		end
	},
	{
		key = "dof",
		group = "Custom Post Processing",
		get = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		fmt = function(DepthOfFieldEffect): string
			return string.format("Far: %.2f  Near: %.2f\nDistance: %.1f  Radius: %.1f", DepthOfFieldEffect.FarIntensity, DepthOfFieldEffect.NearIntensity, DepthOfFieldEffect.FocusDistance, DepthOfFieldEffect.InFocusRadius)
		end
	}
}

local function setBubble(Lock, Text) --[[ Line: 1246 | Recovered 3 calls inlined by the compiler ]]
	Lock.bubble.Visible = Text ~= ""
	
	if Text ~= "" then
		Lock.label.Text = Text
	end
end

local Data4 = nil
local T2 = nil
local A = nil
local v10: ((any) -> ())? = nil
local v11 = nil
local v12 = nil
local v13: (() -> ())? = nil

if Result3_1 then
	T2 = {}
	A = 12
	
	v10 = function(Parent)
		-- upvalues: T2 (ref), A (ref), Data4 (ref)
		local FreecamMonitorPanel = Instance.new("Frame")
		FreecamMonitorPanel.Name = "FreecamMonitorPanel"
		FreecamMonitorPanel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		FreecamMonitorPanel.BackgroundTransparency = 0.2
		FreecamMonitorPanel.BorderSizePixel = 0
		FreecamMonitorPanel.Size = UDim2.new(0, 240, 0, 0)
		FreecamMonitorPanel.AutomaticSize = Enum.AutomaticSize.Y
		FreecamMonitorPanel.AnchorPoint = Vector2.new(1, 1)
		FreecamMonitorPanel.Position = UDim2.new(1, -16, 1, -16)
		FreecamMonitorPanel.Visible = false
		local Corner = Instance.new("UICorner")
		Corner.CornerRadius = UDim.new(0, 8)
		Corner.Parent = FreecamMonitorPanel
		local Padding = Instance.new("UIPadding")
		Padding.PaddingTop = UDim.new(0, 8)
		Padding.PaddingBottom = UDim.new(0, 8)
		Padding.PaddingLeft = UDim.new(0, 12)
		Padding.PaddingRight = UDim.new(0, 12)
		Padding.Parent = FreecamMonitorPanel
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.FillDirection = Enum.FillDirection.Vertical
		ListLayout.Padding = UDim.new(0, 1)
		ListLayout.Parent = FreecamMonitorPanel
		local Breadcrumb = Instance.new("TextLabel")
		Breadcrumb.Name = "Breadcrumb"
		Breadcrumb.BackgroundTransparency = 1
		Breadcrumb.TextColor3 = Color3.fromRGB(150, 150, 150)
		Breadcrumb.Font = Enum.Font.GothamMedium
		Breadcrumb.TextSize = 11
		Breadcrumb.TextXAlignment = Enum.TextXAlignment.Left
		Breadcrumb.Size = UDim2.new(1, 0, 0, 16)
		Breadcrumb.LayoutOrder = 0
		Breadcrumb.Visible = false
		Breadcrumb.Parent = FreecamMonitorPanel
		T2 = {}
		
		for i = 1, A do
			local Frame = Instance.new("Frame")
			Frame.Name = "Row" .. i
			Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Frame.BackgroundTransparency = 1
			Frame.BorderSizePixel = 0
			Frame.Size = UDim2.new(1, 0, 0, 22)
			Frame.LayoutOrder = i
			Frame.Visible = false
			local Corner1 = Instance.new("UICorner")
			Corner1.CornerRadius = UDim.new(0, 4)
			Corner1.Parent = Frame
			local Padding1 = Instance.new("UIPadding")
			Padding1.PaddingLeft = UDim.new(0, 6)
			Padding1.PaddingRight = UDim.new(0, 6)
			Padding1.Parent = Frame
			local Name = Instance.new("TextLabel")
			Name.Name = "Name"
			Name.BackgroundTransparency = 1
			Name.TextColor3 = Color3.new(1, 1, 1)
			Name.Font = Enum.Font.GothamMedium
			Name.TextSize = 14
			Name.TextXAlignment = Enum.TextXAlignment.Left
			Name.Size = UDim2.new(0.55, 0, 1, 0)
			Name.Position = UDim2.new(0, 0, 0, 0)
			Name.Parent = Frame
			local Value = Instance.new("TextLabel")
			Value.Name = "Value"
			Value.BackgroundTransparency = 1
			Value.TextColor3 = Color3.fromRGB(180, 180, 180)
			Value.Font = Enum.Font.GothamMedium
			Value.TextSize = 14
			Value.TextXAlignment = Enum.TextXAlignment.Right
			Value.Size = UDim2.new(0.45, 0, 1, 0)
			Value.Position = UDim2.new(0.55, 0, 0, 0)
			Value.Parent = Frame
			Frame.Parent = FreecamMonitorPanel
			T2[i] = { frame = Frame, nameLabel = Name, valueLabel = Value }
		end
		local Hint = Instance.new("TextLabel")
		Hint.Name = "Hint"
		Hint.BackgroundTransparency = 1
		Hint.TextColor3 = Color3.fromRGB(120, 120, 120)
		Hint.Font = Enum.Font.Gotham
		Hint.TextSize = 12
		Hint.TextXAlignment = Enum.TextXAlignment.Left
		Hint.Size = UDim2.new(1, 0, 0, 20)
		Hint.LayoutOrder = A + 1
		Hint.Parent = FreecamMonitorPanel
		FreecamMonitorPanel.Parent = Parent
		Data4 = {
			panel = FreecamMonitorPanel,
			breadcrumb = Breadcrumb,
			hint = Hint
		}
	end
	
	v11 = function(p3)
		-- upvalues: Result5_1 (ref)
		if p3.type == "group" then
			return "›"
		elseif p3.type == "toggle" then
			return if p3.isEnabled() then "On" else "Off"
		elseif p3.type == "axis" then
			return string.format(Result5_1 and p3.format or "%.2f", p3.get())
		elseif p3.type ~= "cycle" then
			return if p3.type == "action" then "" else ""
		else
			local ItemsResult = p3.items()
			
			if #ItemsResult == 0 then
				return "--"
			else
				local ItemsResultEntry = ItemsResult[p3.getIndex()]
				
				return ItemsResultEntry and p3.displayItem(ItemsResultEntry) or "--"
			end
		end
	end
	
	v12 = function(p3, p4, IsMonitorItemSelected): Color3
		if p3.type == "toggle" then
			if p3.isEnabled() then
				return Color3.fromRGB(0, 176, 111)
			else
				return Color3.fromRGB(150, 150, 150)
			end
		elseif p4 and IsMonitorItemSelected then
			return Color3.new(1, 1, 1)
		else
			return Color3.fromRGB(180, 180, 180)
		end
	end
	
	v13 = function()
		-- upvalues: Data4 (ref), T (copy), A (ref), T2 (ref), v11 (ref), v12 (ref), Result6_1 (ref)
		if not Data4 then return end
		local Panel = Data4.panel
		
		if not T.getModeActive() then
			Panel.Visible = false
			
			return
		end
		Panel.Visible = true
		local Modes = nil
		local Index = nil
		
		if #T._navigationStack > 0 then
			local NavigationStackEntry = T._navigationStack[#T._navigationStack]
			Modes = NavigationStackEntry.modes
			Index = NavigationStackEntry.index
		else
			Modes = T._modes
			Index = T._getModeIndex()
		end
		local ModeBreadcrumb = T.getModeBreadcrumb()
		Data4.breadcrumb.Text = ModeBreadcrumb
		Data4.breadcrumb.Visible = ModeBreadcrumb ~= ""
		local IsMonitorItemSelected = T._isMonitorItemSelected()
		local Smallest = math.min(#Modes, A)
		
		for i = 1, A do
			local Entry = T2[i]
			
			if i <= Smallest then
				local Mode = Modes[i]
				local IsIMatch = i == Index
				local DisabledResult = Mode.disabled and Mode.disabled()
				Entry.frame.Visible = true
				
				if IsIMatch and not DisabledResult then
					Entry.nameLabel.Text = "> " .. Mode.name
					Entry.nameLabel.TextColor3 = Color3.new(1, 1, 1)
					Entry.nameLabel.Font = Enum.Font.GothamMedium
					Entry.frame.BackgroundTransparency = if IsMonitorItemSelected then 0.88 else 1
				elseif DisabledResult then
					Entry.nameLabel.Text = "  " .. Mode.name
					Entry.nameLabel.TextColor3 = Color3.fromRGB(80, 80, 80)
					Entry.nameLabel.Font = Enum.Font.GothamMedium
					Entry.frame.BackgroundTransparency = 1
				else
					Entry.nameLabel.Text = "  " .. Mode.name
					Entry.nameLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
					Entry.nameLabel.Font = Enum.Font.GothamMedium
					Entry.frame.BackgroundTransparency = 1
				end
				Entry.valueLabel.Text = v11(Mode)
				Entry.valueLabel.TextColor3 = DisabledResult and Color3.fromRGB(60, 60, 60) or v12(Mode, IsIMatch, IsMonitorItemSelected)
			else
				Entry.frame.Visible = false
			end
		end
		if not IsMonitorItemSelected then
			Data4.hint.Text = "↑↓ Navigate   → Select   ← Back"
			
			return
		end
		if Result6_1 then
			Data4.hint.Text = "↑↓ Exit selection   ←→ Adjust"
		else
			Data4.hint.Text = "←→ Adjust   ↑↓ Exit selection"
		end
	end
end
local function StepFreecam(DeltaTime: number)
	-- upvalues: T (copy), NewModule (copy), NewModule1 (copy), NewModule2 (copy), NewModule3 (copy), FieldOfView (ref), RadFunction (copy), TanFunction (copy), SqrtFunction (copy), Data (copy), ClampFunction (copy), ClockTime (ref), ClockTime1 (ref), _Vector3_1 (ref), _Vector3 (ref), Inverted1 (ref), RootPart (ref), DefaultZoom (ref), DefaultHeight (ref), Result3_1 (ref), v13 (ref), v7 (ref), Data2 (ref), Freecam (ref), Players1 (ref), Index (ref), List2 (copy), CurrentCamera (ref), setBubble (copy)
	T.ModeControl(DeltaTime)
	local UpdateResult = NewModule:Update(DeltaTime, T.Movement())
	local UpdateResult1 = NewModule1:Update(DeltaTime, T.Pan())
	local UpdateResult2: number = NewModule2:Update(DeltaTime, T.Fov())
	local UpdateResult3: number = NewModule3:Update(DeltaTime, T.Roll())
	local SqrtResult = SqrtFunction(0.7002075382097097 / TanFunction((RadFunction(FieldOfView / 2))))
	local FieldOfView1: number = FieldOfView
	FieldOfView = ClampFunction(FieldOfView + UpdateResult2 * Data.Fov.Gain * (DeltaTime / SqrtResult), 1, 120)
	
	if math.abs(FieldOfView - FieldOfView1) > 0.01 then
		ClockTime = os.clock()
	end
	if UpdateResult.Magnitude > 0.05 or UpdateResult1.Magnitude > 0.0005 or math.abs(UpdateResult3) > 0.0005 or math.abs(UpdateResult2) > 0.0005 then
		ClockTime1 = os.clock()
	end
	local ScaledUpdateResult = UpdateResult1 * Data.Pan.Gain * (DeltaTime / SqrtResult)
	_Vector3_1 += Vector3.new(ScaledUpdateResult.X, ScaledUpdateResult.Y, UpdateResult3 * Data.Roll.Gain * (DeltaTime / SqrtResult))
	
	local function wrapAngle(Y: number): number --[[ Line: 1489 | Recovered 2 calls inlined by the compiler ]]
		local YRemainder = Y % math.tau
		
		return YRemainder > math.pi and YRemainder - math.tau or YRemainder
	end
	
	local XRemainder = _Vector3_1.x % math.tau
	_Vector3_1 = Vector3.new(XRemainder > math.pi and XRemainder - math.tau or XRemainder, wrapAngle(_Vector3_1.y), wrapAngle(_Vector3_1.z))
	local _Vector3_2 = Vector3.new(UpdateResult.X, UpdateResult.Y, -UpdateResult.Z)
	local Focus = CFrame.new(_Vector3) * CFrame.fromOrientation(_Vector3_1.x, _Vector3_1.y, _Vector3_1.z) * CFrame.new(_Vector3_2 * Data.Movement.Gain * DeltaTime)
	
	if Inverted1 and RootPart and RootPart.Parent then
		local PlayerLock = Data.PlayerLock
		local ScaledY = UpdateResult.Y * Data.Movement.Gain.Y * DeltaTime
		DefaultZoom = ClampFunction(DefaultZoom + -UpdateResult.Z * Data.Movement.Gain.Z * DeltaTime, PlayerLock.MinZoom, PlayerLock.MaxZoom)
		DefaultHeight = ClampFunction(DefaultHeight + ScaledY, -PlayerLock.HeightRange, PlayerLock.HeightRange)
		Focus = CFrame.new(RootPart.Position + Vector3.new(0, DefaultHeight, 0)) * CFrame.fromOrientation(_Vector3_1.x, _Vector3_1.y, _Vector3_1.z) * CFrame.new(0, 0, DefaultZoom)
	end
	if Result3_1 then
		v13()
	elseif v7 and v7.Parent and Data2 and Freecam and Freecam.Parent then
		local Mode = Data2.mode
		
		if T.getModeActive() then
			if os.clock() - ClockTime1 < 2 then
				local List = {}
				List[#List + 1] = string.format("X: %.0f  Y: %.0f  Z: %.0f", _Vector3.X, _Vector3.Y, _Vector3.Z)
				List[#List + 1] = string.format("Pitch: %.1f°  Yaw: %.1f°  Roll: %.1f°", math.deg(_Vector3_1.X), math.deg(_Vector3_1.Y), (math.deg(_Vector3_1.Z)))
				
				if os.clock() - ClockTime < 2 then
					List[#List + 1] = string.format("Field of View: %.1f", FieldOfView)
				end
				if DeltaTime > 0 then
					local MagnitudeRatio = (Focus.p - _Vector3).Magnitude / DeltaTime
					
					if MagnitudeRatio > 0.5 then
						List[#List + 1] = string.format("Speed: %.1f", MagnitudeRatio)
					end
				end
				local Status = Data2.status
				local Joined = table.concat(List, "\n")
				setBubble(Status, Joined)
			else
				Data2.status.bubble.Visible = false
			end
			if Inverted1 and #Players1 > 0 and T.getActiveGroupName() ~= "Player Lock" then
				local Lock = Data2.lock
				local Formatted = string.format("Lock: %s", Players1[Index].Name)
				setBubble(Lock, Formatted)
			else
				Data2.lock.bubble.Visible = false
			end
			local ActiveGroupName = T.getActiveGroupName()
			
			for _, Value in ipairs(List2) do
				local GetResult = Value.get()
				
				if GetResult and GetResult.Enabled and ActiveGroupName ~= Value.group then
					local Entry = Data2[Value.key]
					local FmtResult = Value.fmt(GetResult)
					setBubble(Entry, FmtResult)
				else
					Data2[Value.key].bubble.Visible = false
				end
			end
			Mode.bubble.Visible = true
			local ModeBreadcrumb = T.getModeBreadcrumb()
			Mode.breadcrumb.Text = ModeBreadcrumb
			Mode.breadcrumb.Visible = ModeBreadcrumb ~= ""
			local ModeName = T.getModeName()
			local ModeDisplay = T.getModeDisplay()
			Mode.title.Text = if ModeDisplay == "" then ModeName else ModeName .. ": " .. ModeDisplay or ModeName
			local ModeHint = T.getModeHint()
			Mode.nav.Text = ModeHint.nav
			Mode.nav.Visible = ModeHint.nav ~= ""
			Mode.action.Text = ModeHint.action
			Mode.action.Visible = ModeHint.action ~= ""
			v7.Visible = true
		else
			v7.Visible = false
		end
	end
	_Vector3 = Focus.p
	CurrentCamera.CFrame = Focus
	CurrentCamera.Focus = Focus
	CurrentCamera.FieldOfView = FieldOfView
end

local Default = nil
local MouseIconEnabled = nil
local CameraType = nil
local Focus = nil
local _CFrame = nil
local FieldOfView1 = nil
local ScreenGuis = {}
local Set = {
	Backpack = true,
	Chat = true,
	Health = true,
	PlayerList = true
}
local Set1 = {
	BadgesNotificationsActive = true,
	PointsNotificationsActive = true
}
Methods = {
	Push = function()
		-- upvalues: Set (copy), StarterGui (copy), Set1 (copy), LocalPlayer (ref), ScreenGuis (ref), ChildAddedConnection (ref), Inverted2 (ref), FieldOfView1 (ref), CurrentCamera (ref), CameraType (ref), _CFrame (ref), Focus (ref), MouseIconEnabled (ref), UserInputService (copy), Default (ref)
		for i in pairs(Set) do
			Set[i] = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType[i])
			StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[i], false)
		end
		for CoreName in pairs(Set1) do
			Set1[CoreName] = StarterGui:GetCore(CoreName)
			StarterGui:SetCore(CoreName, false)
		end
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		
		if PlayerGui then
			for _, ScreenGui in pairs(PlayerGui:GetChildren()) do
				if ScreenGui:IsA("ScreenGui") and ScreenGui.Enabled then
					ScreenGuis[#ScreenGuis + 1] = ScreenGui
					ScreenGui.Enabled = false
				end
			end
			ChildAddedConnection = PlayerGui.ChildAdded:Connect(function(Child)
				-- upvalues: ScreenGuis (upval), Inverted2 (upval)
				if Child:IsA("ScreenGui") and Child.Enabled then
					ScreenGuis[#ScreenGuis + 1] = Child
					Child.Enabled = Inverted2
				end
			end)
		end
		FieldOfView1 = CurrentCamera.FieldOfView
		CurrentCamera.FieldOfView = 70
		CameraType = CurrentCamera.CameraType
		CurrentCamera.CameraType = Enum.CameraType.Custom
		_CFrame = CurrentCamera.CFrame
		Focus = CurrentCamera.Focus
		MouseIconEnabled = UserInputService.MouseIconEnabled
		UserInputService.MouseIconEnabled = false
		Default = Enum.MouseBehavior.Default
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	end,
	Pop = function()
		-- upvalues: Set (copy), StarterGui (copy), Set1 (copy), ScreenGuis (ref), Freecam (ref), ChildAddedConnection (ref), CurrentCamera (ref), FieldOfView1 (ref), CameraType (ref), _CFrame (ref), Focus (ref), UserInputService (copy), MouseIconEnabled (ref), Default (ref)
		for i, Value in pairs(Set) do
			StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[i], Value)
		end
		for CoreName, Value1 in pairs(Set1) do
			StarterGui:SetCore(CoreName, Value1)
		end
		for _, ScreenGui in pairs(ScreenGuis) do
			if ScreenGui.Parent and ScreenGui ~= Freecam then
				ScreenGui.Enabled = true
			end
		end
		if ChildAddedConnection then
			ChildAddedConnection:Disconnect()
			ChildAddedConnection = nil
		end
		ScreenGuis = {}
		CurrentCamera.FieldOfView = FieldOfView1
		FieldOfView1 = nil
		CurrentCamera.CameraType = CameraType
		CameraType = nil
		CurrentCamera.CFrame = _CFrame
		_CFrame = nil
		CurrentCamera.Focus = Focus
		Focus = nil
		UserInputService.MouseIconEnabled = MouseIconEnabled
		MouseIconEnabled = nil
		UserInputService.MouseBehavior = Default
		Default = nil
	end,
	getScreenGuis = function()
		-- upvalues: ScreenGuis (ref)
		return ScreenGuis
	end
}

local function removePlayerFromList(Player)
	-- upvalues: Players1 (ref), Index (ref), Inverted1 (ref)
	for Index1, Value in ipairs(Players1) do
		if Value == Player then
			table.remove(Players1, Index1)
			
			if Index == Index1 and Inverted1 then
				Inverted1 = false
				Index = 1
			end
			if Index1 < Index then
				Index -= 1
			end
			if not (#Players1 < Index or Index < 1) then break end
			Index = 1
			break
		end
	end
end

local function initializePlayerList()
	-- upvalues: Players1 (ref), Players (copy), LocalPlayer (ref), Index (ref), PlayerAddedConnection (ref), PlayerRemovingConnection (ref), removePlayerFromList (copy)
	Players1 = Players:GetPlayers()
	
	for i, Value in ipairs(Players1) do
		if Value == LocalPlayer then
			Index = i
			break
		end
	end
	PlayerAddedConnection = Players.PlayerAdded:Connect(function(Player)
		-- upvalues: Players1 (upval)
		table.insert(Players1, Player)
	end)
	PlayerRemovingConnection = Players.PlayerRemoving:Connect(removePlayerFromList)
end

local function StartFreecam()
	-- upvalues: initializePlayerList (copy), CurrentCamera (ref), _Vector3_1 (ref), _Vector3 (ref), FieldOfView (ref), NewModule (copy), NewModule1 (copy), NewModule2 (copy), NewModule3 (copy), Freecam (ref), LocalPlayer (ref), Result3_1 (ref), Data4 (ref), v10 (ref), v7 (ref), Data2 (ref), Methods (ref), v8 (ref), Data1 (copy), Result4_1 (ref), RunService (copy), StepFreecam (copy), T (copy)
	initializePlayerList()
	local CurrentCameraCFrame = CurrentCamera.CFrame
	_Vector3_1 = Vector3.new(CurrentCameraCFrame:toEulerAnglesYXZ())
	_Vector3 = CurrentCameraCFrame.p
	FieldOfView = CurrentCamera.FieldOfView
	NewModule:Reset((Vector3.new()))
	NewModule1:Reset(Vector2.new())
	NewModule2:Reset(0)
	NewModule3:Reset(0)
	Freecam = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Freecam")
	
	if Result3_1 then
		if not Data4 then
			v10(Freecam)
		end
	elseif not v7 or not v7.Parent then
		local FreecamCustomGui = Instance.new("Frame")
		FreecamCustomGui.Name = "FreecamCustomGui"
		FreecamCustomGui.BackgroundTransparency = 1
		FreecamCustomGui.AutomaticSize = Enum.AutomaticSize.XY
		FreecamCustomGui.AnchorPoint = Vector2.new(1, 1)
		FreecamCustomGui.Position = UDim2.new(1, -16, 1, -16)
		FreecamCustomGui.Size = UDim2.new(0, 0, 0, 0)
		FreecamCustomGui.Visible = false
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.FillDirection = Enum.FillDirection.Vertical
		ListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
		ListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
		ListLayout.Padding = UDim.new(0, 6)
		ListLayout.Parent = FreecamCustomGui
		
		local function makeBubble(Name, LayoutOrder)
			-- upvalues: FreecamCustomGui (copy)
			local Frame = Instance.new("Frame")
			Frame.Name = Name
			Frame.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
			Frame.BackgroundTransparency = 0.4
			Frame.BorderSizePixel = 0
			Frame.AutomaticSize = Enum.AutomaticSize.XY
			Frame.Size = UDim2.new(0, 0, 0, 0)
			Frame.LayoutOrder = LayoutOrder
			Frame.Visible = false
			local Corner = Instance.new("UICorner")
			Corner.CornerRadius = UDim.new(0, 8)
			Corner.Parent = Frame
			local Padding = Instance.new("UIPadding")
			Padding.PaddingTop = UDim.new(0, 8)
			Padding.PaddingBottom = UDim.new(0, 8)
			Padding.PaddingLeft = UDim.new(0, 12)
			Padding.PaddingRight = UDim.new(0, 12)
			Padding.Parent = Frame
			local Label = Instance.new("TextLabel")
			Label.Name = "Label"
			Label.BackgroundTransparency = 1
			Label.TextColor3 = Color3.new(1, 1, 1)
			Label.Font = Enum.Font.GothamMedium
			Label.TextSize = 14
			Label.TextXAlignment = Enum.TextXAlignment.Left
			Label.AutomaticSize = Enum.AutomaticSize.XY
			Label.Size = UDim2.new(0, 0, 0, 0)
			Label.Parent = Frame
			Frame.Parent = FreecamCustomGui
			
			return Frame, Label
		end
		
		local BloomBubble, BloomBubble2 = makeBubble("BloomBubble", 1)
		local BlurBubble, BlurBubble2 = makeBubble("BlurBubble", 2)
		local CCBubble, CCBubble2 = makeBubble("CCBubble", 3)
		local SunRaysBubble, SunRaysBubble2 = makeBubble("SunRaysBubble", 4)
		local ColorGradingBubble, ColorGradingBubble2 = makeBubble("ColorGradingBubble", 5)
		local DofBubble, DofBubble2 = makeBubble("DofBubble", 6)
		local LockBubble, LockBubble2 = makeBubble("LockBubble", 7)
		local StatusBubble, StatusBubble2 = makeBubble("StatusBubble", 8)
		local ModeBubble = Instance.new("Frame")
		ModeBubble.Name = "ModeBubble"
		ModeBubble.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
		ModeBubble.BackgroundTransparency = 0.4
		ModeBubble.BorderSizePixel = 0
		ModeBubble.AutomaticSize = Enum.AutomaticSize.XY
		ModeBubble.Size = UDim2.new(0, 0, 0, 0)
		ModeBubble.LayoutOrder = 9
		ModeBubble.Visible = false
		local Corner = Instance.new("UICorner")
		Corner.CornerRadius = UDim.new(0, 8)
		Corner.Parent = ModeBubble
		local Padding = Instance.new("UIPadding")
		Padding.PaddingTop = UDim.new(0, 8)
		Padding.PaddingBottom = UDim.new(0, 8)
		Padding.PaddingLeft = UDim.new(0, 12)
		Padding.PaddingRight = UDim.new(0, 12)
		Padding.Parent = ModeBubble
		local ListLayout1 = Instance.new("UIListLayout")
		ListLayout1.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout1.FillDirection = Enum.FillDirection.Vertical
		ListLayout1.Padding = UDim.new(0, 2)
		ListLayout1.Parent = ModeBubble
		
		local function makeModeLabel(Name, LayoutOrder, Gotham, TextSize, Color)
			-- upvalues: ModeBubble (copy)
			local Label = Instance.new("TextLabel")
			Label.Name = Name
			Label.BackgroundTransparency = 1
			Label.TextColor3 = Color
			Label.Font = Gotham
			Label.TextSize = TextSize
			Label.TextXAlignment = Enum.TextXAlignment.Left
			Label.AutomaticSize = Enum.AutomaticSize.XY
			Label.Size = UDim2.new(0, 0, 0, 0)
			Label.LayoutOrder = LayoutOrder
			Label.Parent = ModeBubble
			
			return Label
		end
		
		local Breadcrumb = makeModeLabel("Breadcrumb", 1, Enum.Font.Gotham, 11, Color3.fromRGB(100, 100, 100))
		local Title = makeModeLabel("Title", 2, Enum.Font.GothamBold, 14, Color3.new(1, 1, 1))
		local NavHint = makeModeLabel("NavHint", 3, Enum.Font.Gotham, 12, Color3.fromRGB(120, 120, 120))
		local ActionHint = makeModeLabel("ActionHint", 4, Enum.Font.GothamMedium, 12, Color3.fromRGB(200, 200, 200))
		ModeBubble.Parent = FreecamCustomGui
		v7 = FreecamCustomGui
		Data2 = {
			bloom = { bubble = BloomBubble, label = BloomBubble2 },
			blur = { bubble = BlurBubble, label = BlurBubble2 },
			cc = { bubble = CCBubble, label = CCBubble2 },
			sunrays = { bubble = SunRaysBubble, label = SunRaysBubble2 },
			colorgrading = { bubble = ColorGradingBubble, label = ColorGradingBubble2 },
			dof = { bubble = DofBubble, label = DofBubble2 },
			lock = { bubble = LockBubble, label = LockBubble2 },
			status = { bubble = StatusBubble, label = StatusBubble2 },
			mode = {
				bubble = ModeBubble,
				breadcrumb = Breadcrumb,
				title = Title,
				nav = NavHint,
				action = ActionHint
			}
		}
		FreecamCustomGui.Parent = Freecam
	end
	Methods.Push()
	Freecam.Enabled = true
	
	local function makeEffect(Class, Name) --[[ Line: 1833 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: CurrentCamera (upval)
		local NewInstance = Instance.new(Class)
		NewInstance.Name = Name
		NewInstance.Parent = CurrentCamera
		
		return NewInstance
	end
	
	for _, Value in ipairs(v8) do
		local Entry = Data1[Value.key]
		local Effect = makeEffect(Value.class, "Freecam" .. Value.key)
		
		if Result4_1 and Value.parent then
			Effect.Parent = Value.parent
		end
		for _, Prop in ipairs(Value.props) do
			Effect[Prop] = Entry[Prop]
		end
		Effect.Enabled = Entry.Enabled
		Value.set(Effect)
	end
	RunService:BindToRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam)
	T.StartCapture()
end

local function StopFreecam()
	-- upvalues: PlayerAddedConnection (ref), PlayerRemovingConnection (ref), Inverted1 (ref), Index (ref), Players1 (ref), PostEffect2 (copy), Inverted (ref), v8 (ref), Data1 (copy), Result3_1 (ref), Data4 (ref), Freecam (ref), Inverted2 (ref), Inverted3 (ref), T (copy), RunService (copy), Methods (ref)
	if PlayerAddedConnection then
		PlayerAddedConnection:Disconnect()
		PlayerAddedConnection = nil
	end
	if PlayerRemovingConnection then
		PlayerRemovingConnection:Disconnect()
		PlayerRemovingConnection = nil
	end
	Inverted1 = false
	Index = 1
	Players1 = {}
	PostEffect2()
	Inverted = false
	
	for _, Value in ipairs(v8) do
		local GetResult = Value.get()
		
		if GetResult then
			local Entry = Data1[Value.key]
			Entry.Enabled = GetResult.Enabled
			
			for _, Prop in ipairs(Value.props) do
				Entry[Prop] = GetResult[Prop]
			end
			GetResult:Destroy()
			Value.set(nil)
		end
	end
	if Result3_1 and Data4 then
		Data4.panel.Visible = false
	end
	if Freecam and Freecam.Parent then
		Freecam.Enabled = false
	end
	Inverted2 = false
	Inverted3 = false
	T.StopCapture()
	RunService:UnbindFromRenderStep("Freecam")
	Methods.Pop()
end

local Inverted4 = false

local function ToggleFreecam() --[[ Line: 1889 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Inverted4 (ref), StopFreecam (copy), StartFreecam (copy), Result2_1 (ref), Data (copy)
	if Inverted4 then
		StopFreecam()
	else
		StartFreecam()
	end
	Inverted4 = not Inverted4
	
	if Result2_1 then
		script:SetAttribute(Data.AttributeName, Inverted4)
	end
end

Humanoid.StateChanged:Connect(function(OldState)
	-- upvalues: Inverted4 (ref), StopFreecam (copy), StartFreecam (copy), Result2_1 (ref), Data (copy), ToggleFreecam (copy)
	if OldState then
		ToggleFreecam()
	end
end)

if Result2_1 then
	script:SetAttribute(Data.AttributeName, Inverted4)
	script:GetAttributeChangedSignal(Data.AttributeName):Connect(function()
		-- upvalues: Data (copy), Inverted4 (ref), StartFreecam (copy), StopFreecam (copy)
		local Attribute = script:GetAttribute(Data.AttributeName)
		
		if typeof(Attribute) ~= "boolean" then
			script:SetAttribute(Data.AttributeName, Inverted4)
			
			return
		end
		if Attribute ~= Inverted4 then
			if Attribute then
				StartFreecam()
				Inverted4 = true
				
				return
			end
			StopFreecam()
			Inverted4 = false
		end
	end)
end
return {}