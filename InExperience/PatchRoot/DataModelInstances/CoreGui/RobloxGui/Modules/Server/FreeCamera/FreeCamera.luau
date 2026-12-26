-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 30.8ms ]]

local AbsFunction = math.abs
local ClampFunction = math.clamp
local ExpFunction = math.exp
local RadFunction = math.rad
local SignFunction = math.sign
local SqrtFunction = math.sqrt
local TanFunction = math.tan
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local GameSettings = UserSettings().GameSettings
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end
local PlayerGui = nil
local Freecam = nil
local CurrentCamera = Workspace.CurrentCamera
Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	-- upvalues: Workspace (copy), CurrentCamera (ref)
	local CurrentCamera1 = Workspace.CurrentCamera
	
	if CurrentCamera1 then
		CurrentCamera = CurrentCamera1
	end
end)
local DepthOfField = nil
local Label = nil
local v1 = nil
local Result1 = nil
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserExitFreecamBreaksWithShiftlock")
end)
Result1 = Success and Result
local Result2_1 = nil
local Success1, Result2 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserShowGuiHideToggles")
end)
Result2_1 = Success1 and Result2
local Result3_1 = nil
local Success2, Result3 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFixFreecamDeltaTimeCalculation")
end)
Result3_1 = Success2 and Result3
local Result4_1 = nil
local Success3, Result4 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFixFreecamGuiChangeVisibility2")
end)
Result4_1 = Success3 and Result4
local Result5_1 = nil
local Success4, Result5 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamControlSpeed")
end)
Result5_1 = Success4 and Result5
local Result6_1 = nil
local Success5, Result6 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamTiltControl")
end)
Result6_1 = Success5 and Result6
local Result7_1 = nil
local Success6, Result7 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamSmoothnessControl")
end)
Result7_1 = Success6 and Result7
local Result8_1 = nil
local Success7, Result8 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamGuiDestabilization")
end)
Result8_1 = Success7 and Result8
local Result9_1 = nil
local Success8, Result9 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamDepthOfFieldEffect3")
end)
Result9_1 = Success8 and Result9
local Result10_1 = nil
local Success9, Result10 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamPlayerLock2")
end)
Result10_1 = Success9 and Result10
local Result11_1 = nil
local Success10, Result11 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamPlayerLockResetHeight")
end)
Result11_1 = Success10 and Result11
local Result12_1 = nil
local Success11, Result12 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFreecamCustomGui")
end)
Result12_1 = Success11 and Result12
local Value = Enum.ContextActionPriority.Low.Value
local Value1 = Enum.ContextActionPriority.High.Value
local List = { Enum.KeyCode.LeftShift, Enum.KeyCode.P }
local Set = { [Enum.KeyCode.Z] = true, [Enum.KeyCode.C] = true }
local Set1 = {
	[Enum.KeyCode.ButtonL1] = true,
	[Enum.KeyCode.ButtonR1] = true
}
local Map = { [Enum.KeyCode.BackSlash] = true }
local Map1 = { [Enum.KeyCode.Slash] = true }
local Set2 = { [Enum.KeyCode.R] = true, [Enum.KeyCode.T] = true }
local Map2 = { [Enum.KeyCode.G] = true }
local Map3 = { [Enum.KeyCode.X] = true }
local Map4 = { [Enum.KeyCode.L] = true }
local ScaledVector = Vector2.new(0.75, 1) * 8
local v2 = 1.5
local v3 = 1
local v4 = 4
local v5 = 1
local ClockTimes = {}
local A = 0
local DepthOfFieldEffects = {}
local ChildAddedConnection = nil
local ChildAddedConnection1 = nil
local ChildAddedConnection2 = nil
local PlayerAddedConnection = nil
local PlayerRemovingConnection = nil
local Inverted = false
local Z = 20
local Y = 0
local Players1 = {}
local Index = 1
local v6 = nil
local Inverted1 = false
local Inverted2 = false
local Module = {}
Module.__index = Module

function Module.new(p1, Vector: number)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.f = p1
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
local _Vector3_1 = nil
_Vector3_1 = if Result6_1 then Vector3.new() else Vector2.new()
local FieldOfView = 0
local NewModule = Module.new(v2, (Vector3.new()))
local NewModule1 = Module.new(v3, Vector2.new())
local NewModule2 = Module.new(v4, 0)
local NewModule3 = Module.new(v5, 0)
local thumbstickCurve = nil

local function fCurve(Scale: number): number --[[ Line: 325 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ExpFunction (copy)
	return (ExpFunction(2 * Scale) - 1) / 6.38905609893065
end

local function fDeadzone(p1: number): number --[[ Line: 329 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ExpFunction (copy), fCurve (copy)
	return fCurve((p1 - 0.15) / 0.85)
end

thumbstickCurve = function(ButtonL)
	-- upvalues: SignFunction (copy), AbsFunction (copy), ExpFunction (copy), ClampFunction (copy), fCurve (copy), fDeadzone (copy)
	return SignFunction(ButtonL) * ClampFunction(fDeadzone(AbsFunction(ButtonL)), 0, 1)
end

local Config = {
	ButtonX = 0,
	ButtonY = 0,
	DPadDown = 0,
	DPadUp = 0,
	DPadLeft = 0,
	DPadRight = 0,
	ButtonL2 = 0,
	ButtonR2 = 0,
	ButtonL1 = 0,
	ButtonR1 = 0,
	Thumbstick1 = Vector2.new(),
	Thumbstick2 = Vector2.new()
}
local Config1 = {
	W = 0,
	A = 0,
	S = 0,
	D = 0,
	E = 0,
	Q = 0,
	U = 0,
	H = 0,
	J = 0,
	K = 0,
	I = 0,
	Y = 0,
	Up = 0,
	Down = 0,
	Left = 0,
	Right = 0,
	LeftShift = 0,
	RightShift = 0,
	Z = 0,
	C = 0,
	Comma = 0,
	Period = 0,
	LeftBracket = 0,
	RightBracket = 0,
	Semicolon = 0,
	Quote = 0,
	V = 0,
	B = 0,
	N = 0,
	M = 0,
	BackSlash = 0,
	Minus = 0,
	Equals = 0,
	Slash = 0,
	R = 0,
	T = 0,
	G = 0,
	X = 0,
	L = 0
}
local Config2 = { MouseWheel = 0, Delta = Vector2.new() }
local ScaledVector1 = Vector2.new(1, 1) * 0.04908738521234052
local ScaledVectorRatio = ScaledVector1 / 60
local ScaledVector2 = Vector2.new(1, 1) * 0.39269908169872414
local Config3 = {
	FarIntensity = { ADJ = 0.1, MIN = 0, MAX = 1 },
	NearIntensity = { ADJ = 0.1, MIN = 0, MAX = 1 },
	FocusDistance = { ADJ = 20, MIN = 0, MAX = 200 },
	FocusRadius = { ADJ = 5, MIN = 0, MAX = 50 }
}
local v7 = 1
local v8 = 1
local v9 = 1

local function resetKeys(List, Vector) --[[ Line: 568 | Recovered 8 calls inlined by the compiler ]]
	for i, _ in pairs(List) do
		if Vector[i.Name] then
			Vector[i.Name] = 0
		end
	end
end

local function handleDoubleTapReset(KeyCode)
	-- upvalues: ClockTimes (copy), A (ref), _Vector3_1 (ref), NewModule3 (copy), Result9_1 (ref), Set1 (copy), Config (copy), Set (copy), Config1 (copy), resetKeys (copy)
	local ClockTime = os.clock()
	local ClockTime1: number = ClockTimes[KeyCode]
	
	if ClockTime1 and (ClockTime1 and ClockTime - ClockTime1 or -1) <= 0.25 and ClockTime - A >= 0.1 then
		_Vector3_1 = Vector3.new(_Vector3_1.x, _Vector3_1.y, 0)
		NewModule3:Reset(0)
		
		if Result9_1 then
			resetKeys(Set1, Config)
			resetKeys(Set, Config1)
		else
			Config.ButtonL1 = 0
			Config.ButtonR1 = 0
			Config1.C = 0
			Config1.Z = 0
		end
		A = ClockTime
	end
	ClockTimes[KeyCode] = ClockTime
end

local function findPlayerLockRootPart(TDelta: number)
	-- upvalues: Players1 (ref), Index (ref), Inverted (ref)
	if not Players1 or #Players1 < 1 then
		return nil
	end
	local Humanoid = nil
	for _ = 1, #Players1 do
		Index = (Index - 1 + TDelta) % #Players1 + 1
		local Player = Players1[Index]
		local Character = Player and Player.Character
		
		if Character then
			Humanoid = Character:FindFirstChildOfClass("Humanoid")
			
			if Humanoid and Humanoid.RootPart then
				return Humanoid.RootPart
			end
		end
		if TDelta == 0 then
			TDelta = 1
		end
	end
	Inverted = false
	
	return nil
end

local function Keypress(_, UserInputState, Input)
	-- upvalues: Config1 (copy), Result6_1 (ref), Set (copy), handleDoubleTapReset (copy), Result9_1 (ref), Map (copy), DepthOfField (ref), DepthOfFieldEffects (ref), CurrentCamera (ref), Lighting (copy), ChildAddedConnection1 (ref), ChildAddedConnection2 (ref), Result10_1 (ref), Map1 (copy), Inverted (ref), Z (ref), Result11_1 (ref), Y (ref), v6 (ref), findPlayerLockRootPart (copy), Set2 (copy), Players1 (ref), Result12_1 (ref), Map2 (copy), Freecam (ref), Map3 (copy), Inverted1 (ref), v1 (ref), Map4 (copy), Inverted2 (ref), StarterGui (copy), resetKeys (copy)
	Config1[Input.KeyCode.Name] = if UserInputState == Enum.UserInputState.Begin then 1 else 0
	
	if Result6_1 and Set[Input.KeyCode] and Input.UserInputState == Enum.UserInputState.Begin then
		handleDoubleTapReset(Input.KeyCode)
	end
	if Result9_1 and Map[Input.KeyCode] and Input.UserInputState == Enum.UserInputState.Begin then
		if DepthOfField.Enabled then
			for _, DepthOfFieldEffect in ipairs(DepthOfFieldEffects) do
				if DepthOfFieldEffect.Parent then
					DepthOfFieldEffect.Enabled = true
				end
			end
			if ChildAddedConnection1 then
				ChildAddedConnection1:Disconnect()
				ChildAddedConnection1 = nil
			end
			if ChildAddedConnection2 then
				ChildAddedConnection2:Disconnect()
				ChildAddedConnection2 = nil
			end
			DepthOfFieldEffects = {}
		else
			DepthOfFieldEffects = {}
			
			for _, DepthOfFieldEffect in ipairs(CurrentCamera:GetChildren()) do
				if DepthOfFieldEffect:IsA("DepthOfFieldEffect") and DepthOfFieldEffect.Enabled then
					DepthOfFieldEffects[#DepthOfFieldEffects + 1] = DepthOfFieldEffect
					DepthOfFieldEffect.Enabled = false
				end
			end
			for _, DepthOfFieldEffect in ipairs(Lighting:GetChildren()) do
				if DepthOfFieldEffect:IsA("DepthOfFieldEffect") and DepthOfFieldEffect.Enabled then
					DepthOfFieldEffects[#DepthOfFieldEffects + 1] = DepthOfFieldEffect
					DepthOfFieldEffect.Enabled = false
				end
			end
			ChildAddedConnection1 = CurrentCamera.ChildAdded:Connect(function(Child)
				-- upvalues: DepthOfFieldEffects (upval)
				if Child:IsA("DepthOfFieldEffect") and Child.Enabled then
					DepthOfFieldEffects[#DepthOfFieldEffects + 1] = Child
					Child.Enabled = false
				end
			end)
			ChildAddedConnection2 = Lighting.ChildAdded:Connect(function(Child)
				-- upvalues: DepthOfFieldEffects (upval)
				if Child:IsA("DepthOfFieldEffect") and Child.Enabled then
					DepthOfFieldEffects[#DepthOfFieldEffects + 1] = Child
					Child.Enabled = false
				end
			end)
		end
		DepthOfField.Enabled = not DepthOfField.Enabled
		resetKeys(Map, Config1)
	end
	if Result10_1 then
		if Map1[Input.KeyCode] and Input.UserInputState == Enum.UserInputState.Begin then
			Inverted = not Inverted
			
			if Inverted then
				Z = 20
				
				if Result11_1 then
					Y = 0
				end
				v6 = findPlayerLockRootPart(0)
			end
			resetKeys(Map1, Config1)
		end
		if Set2[Input.KeyCode] and Input.UserInputState == Enum.UserInputState.Begin then
			if Inverted and #Players1 > 0 then
				v6 = findPlayerLockRootPart(Config1.T - Config1.R)
			end
			resetKeys(Set2, Config1)
		end
	end
	if Result12_1 then
		if Map2[Input.keyCode] and Input.UserInputState == Enum.UserInputState.Begin then
			if Freecam and Freecam.Parent then
				Freecam.Enabled = not Freecam.Enabled
			end
			resetKeys(Map2, Config1)
		end
		if Map3[Input.keyCode] and Input.UserInputState == Enum.UserInputState.Begin then
			Inverted1 = not Inverted1
			
			if v1 then
				for _, Value in pairs((v1.getScreenGuis())) do
					if Value.Parent and Value ~= Freecam then
						Value.Enabled = Inverted1
					end
				end
			end
			resetKeys(Map3, Config1)
		end
		if Map4[Input.keyCode] and Input.UserInputState == Enum.UserInputState.Begin then
			Inverted2 = not Inverted2
			StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, Inverted2)
			resetKeys(Map4, Config1)
		end
	end
	return Enum.ContextActionResult.Sink
end

local function GpButton(_, UserInputState, Input)
	-- upvalues: Config (copy), Result6_1 (ref), Set1 (copy), handleDoubleTapReset (copy)
	Config[Input.KeyCode.Name] = if UserInputState == Enum.UserInputState.Begin then 1 else 0
	
	if Result6_1 and Set1[Input.KeyCode] and Input.UserInputState == Enum.UserInputState.Begin then
		handleDoubleTapReset(Input.KeyCode)
	end
	return Enum.ContextActionResult.Sink
end

local function MousePan(_, _, p1)
	-- upvalues: Config2 (copy)
	local Delta = p1.Delta
	Config2.Delta = Vector2.new(-Delta.y, -Delta.x)
	
	return Enum.ContextActionResult.Sink
end

local function Thumb(_, _, Input)
	-- upvalues: Config (copy)
	Config[Input.KeyCode.Name] = Input.Position
	
	return Enum.ContextActionResult.Sink
end

local function Trigger(_, _, Input)
	-- upvalues: Config (copy)
	Config[Input.KeyCode.Name] = Input.Position.z
	
	return Enum.ContextActionResult.Sink
end

local function MouseWheel(_, _, Input)
	-- upvalues: Config2 (copy)
	Config2[Input.UserInputType.Name] = -Input.Position.z
	
	return Enum.ContextActionResult.Sink
end

local function Zero(Positions) --[[ Line: 774 | Recovered 3 calls inlined by the compiler ]]
	for i, Position in pairs(Positions) do
		Positions[i] = Position * 0
	end
end

local Methods = {
	Vel = function(Scale)
		-- upvalues: Result5_1 (ref), v7 (ref), Config1 (copy), Config (copy), ClampFunction (copy), thumbstickCurve (ref), UserInputService (copy)
		if Result5_1 then
			v7 = ClampFunction(v7 + Scale * (Config1.Up - Config1.Down + Config.DPadUp - Config.DPadDown) * 0.75, 0.01, 4)
		else
			v7 = ClampFunction(v7 + Scale * (Config1.Up - Config1.Down) * 0.75, 0.01, 4)
		end
		local ScaledVector = Vector3.new(thumbstickCurve(Config.Thumbstick1.X), thumbstickCurve(Config.ButtonR2) - thumbstickCurve(Config.ButtonL2), thumbstickCurve(-Config.Thumbstick1.Y)) * Vector3.new(1, 1, 1)
		local ScaledVector1 = Vector3.new(Config1.D - Config1.A + Config1.K - Config1.H, Config1.E - Config1.Q + Config1.I - Config1.Y, Config1.S - Config1.W + Config1.J - Config1.U) * Vector3.new(1, 1, 1)
		local IsKeyDown = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
		
		return (ScaledVector + ScaledVector1) * (v7 * (if IsKeyDown then 0.25 else 1))
	end,
	Pan = function(A: number)
		-- upvalues: thumbstickCurve (ref), Config (copy), ScaledVector2 (copy), Config2 (copy), ScaledVector1 (copy), Result3_1 (ref), ScaledVectorRatio (copy)
		local ScaledVector = Vector2.new(thumbstickCurve(Config.Thumbstick2.Y), thumbstickCurve(-Config.Thumbstick2.X)) * ScaledVector2
		local ScaledDelta = if Result3_1 and A > 0 then Config2.Delta / A * ScaledVectorRatio else Config2.Delta * ScaledVector1
		Config2.Delta = Vector2.new()
		
		return ScaledVector + ScaledDelta
	end,
	Fov = function(A: number)
		-- upvalues: Result5_1 (ref), v9 (ref), Config1 (copy), Config (copy), ClampFunction (copy), Config2 (copy), Result3_1 (ref)
		if Result5_1 then
			v9 = ClampFunction(v9 + A * (Config1.Right - Config1.Left + Config.DPadRight - Config.DPadLeft) * 0.75, 0.01, 4)
		end
		local ScaledButtonX = (Config.ButtonX - Config.ButtonY) * 0.25
		local ScaledMouseWheel = if Result3_1 and A > 0 then Config2.MouseWheel / A * 1 / 60 else Config2.MouseWheel * 1
		Config2.MouseWheel = 0
		
		return if Result5_1 then (ScaledButtonX + ScaledMouseWheel) * v9 else ScaledButtonX + ScaledMouseWheel
	end,
	Roll = function(Scale)
		-- upvalues: v8 (ref), Config1 (copy), ClampFunction (copy), Config (copy)
		v8 = ClampFunction(v8 + Scale * (Config1.Period - Config1.Comma) * 0.75, 0.01, 4)
		
		return ((Config.ButtonR1 - Config.ButtonL1) * 1 + (Config1.C - Config1.Z) * 1) * v8
	end,
	SpringControl = function(Scale)
		-- upvalues: Result9_1 (ref), UserInputService (copy), v2 (ref), Config1 (copy), ClampFunction (copy), NewModule (copy), v3 (ref), NewModule1 (copy), v4 (ref), NewModule2 (copy), v5 (ref), NewModule3 (copy)
		if Result9_1 then
			local IsKeyDown = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
			local IsKeyDown1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
			
			if IsKeyDown or IsKeyDown1 then return end
		end
		v2 = ClampFunction(v2 + Scale * (Config1.RightBracket - Config1.LeftBracket) * 0.75, 0.01, 10)
		NewModule:SetFreq(v2)
		v3 = ClampFunction(v3 + Scale * (Config1.Quote - Config1.Semicolon) * 0.75, 0.01, 10)
		NewModule1:SetFreq(v3)
		v4 = ClampFunction(v4 + Scale * (Config1.B - Config1.V) * 0.75, 0.01, 10)
		NewModule2:SetFreq(v4)
		v5 = ClampFunction(v5 + Scale * (Config1.M - Config1.N) * 0.75, 0.01, 10)
		NewModule3:SetFreq(v5)
	end,
	DoF = function(Scale)
		-- upvalues: UserInputService (copy), DepthOfField (ref), Config1 (copy), Config3 (copy), ClampFunction (copy)
		local IsKeyDown = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
		local IsKeyDown1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
		
		if IsKeyDown then
			DepthOfField.FarIntensity = ClampFunction(DepthOfField.FarIntensity + Scale * (Config1.RightBracket - Config1.LeftBracket) * Config3.FarIntensity.ADJ, Config3.FarIntensity.MIN, Config3.FarIntensity.MAX)
			DepthOfField.InFocusRadius = ClampFunction(DepthOfField.InFocusRadius + Scale * (Config1.Equals - Config1.Minus) * Config3.FocusRadius.ADJ, Config3.FocusRadius.MIN, Config3.FocusRadius.MAX)
			
			return
		end
		if IsKeyDown1 then
			DepthOfField.NearIntensity = ClampFunction(DepthOfField.NearIntensity + Scale * (Config1.RightBracket - Config1.LeftBracket) * Config3.NearIntensity.ADJ, Config3.NearIntensity.MIN, Config3.NearIntensity.MAX)
		else
			DepthOfField.FocusDistance = ClampFunction(DepthOfField.FocusDistance + Scale * (Config1.Equals - Config1.Minus) * Config3.FocusDistance.ADJ, Config3.FocusDistance.MIN, Config3.FocusDistance.MAX)
		end
	end,
	StartCapture = function()
		-- upvalues: Result5_1 (ref), ContextActionService (copy), Keypress (copy), Value1 (copy), GpButton (copy), Result6_1 (ref), Result7_1 (ref), Result9_1 (ref), Result10_1 (ref), Result12_1 (ref), MousePan (copy), MouseWheel (copy), Trigger (copy), Thumb (copy)
		if Result5_1 then
			ContextActionService:BindActionAtPriority("FreecamKeyboard", Keypress, false, Value1, Enum.KeyCode.W, Enum.KeyCode.U, Enum.KeyCode.A, Enum.KeyCode.H, Enum.KeyCode.S, Enum.KeyCode.J, Enum.KeyCode.D, Enum.KeyCode.K, Enum.KeyCode.E, Enum.KeyCode.I, Enum.KeyCode.Q, Enum.KeyCode.Y)
			ContextActionService:BindActionAtPriority("FreecamKeyboardControlSpeed", Keypress, false, Value1, Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right)
			ContextActionService:BindActionAtPriority("FreecamGamepadControlSpeed", GpButton, false, Value1, Enum.KeyCode.DPadUp, Enum.KeyCode.DPadDown, Enum.KeyCode.DPadLeft, Enum.KeyCode.DPadRight)
		else
			ContextActionService:BindActionAtPriority("FreecamKeyboard", Keypress, false, Value1, Enum.KeyCode.W, Enum.KeyCode.U, Enum.KeyCode.A, Enum.KeyCode.H, Enum.KeyCode.S, Enum.KeyCode.J, Enum.KeyCode.D, Enum.KeyCode.K, Enum.KeyCode.E, Enum.KeyCode.I, Enum.KeyCode.Q, Enum.KeyCode.Y, Enum.KeyCode.Up, Enum.KeyCode.Down)
		end
		if Result6_1 then
			ContextActionService:BindActionAtPriority("FreecamKeyboardTiltControl", Keypress, false, Value1, Enum.KeyCode.Z, Enum.KeyCode.C)
			ContextActionService:BindActionAtPriority("FreecamGamepadTiltControl", GpButton, false, Value1, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
			ContextActionService:BindActionAtPriority("FreecamKeyboardTiltControlSpeed", Keypress, false, Value1, Enum.KeyCode.Comma, Enum.KeyCode.Period)
			
			if Result7_1 then
				ContextActionService:BindActionAtPriority("FreecamKeyboardSmoothnessControl", Keypress, false, Value1, Enum.KeyCode.LeftBracket, Enum.KeyCode.RightBracket, Enum.KeyCode.Semicolon, Enum.KeyCode.Quote, Enum.KeyCode.V, Enum.KeyCode.B, Enum.KeyCode.N, Enum.KeyCode.M)
			end
		end
		if Result9_1 then
			ContextActionService:BindActionAtPriority("FreecamKeyboardDoFToggle", Keypress, false, Value1, Enum.KeyCode.BackSlash)
			ContextActionService:BindActionAtPriority("FreecamKeyboardDoFControls", Keypress, false, Value1, Enum.KeyCode.Minus, Enum.KeyCode.Equals)
		end
		if Result10_1 then
			ContextActionService:BindActionAtPriority("FreecamKeyboardPlayerLockToggle", Keypress, false, Value1, Enum.KeyCode.Slash)
			ContextActionService:BindActionAtPriority("FreecamKeyboardPlayerLockSwitch", Keypress, false, Value1, Enum.KeyCode.R, Enum.KeyCode.T)
		end
		if Result12_1 then
			ContextActionService:BindActionAtPriority("FreecamKeyboardCustomGuiToggle", Keypress, false, Value1, Enum.KeyCode.G)
			ContextActionService:BindActionAtPriority("FreecamKeyboardPlayerGuiToggle", Keypress, false, Value1, Enum.KeyCode.X)
			ContextActionService:BindActionAtPriority("FreecamKeyboardLeaderboardToggle", Keypress, false, Value1, Enum.KeyCode.L)
		end
		ContextActionService:BindActionAtPriority("FreecamMousePan", MousePan, false, Value1, Enum.UserInputType.MouseMovement)
		ContextActionService:BindActionAtPriority("FreecamMouseWheel", MouseWheel, false, Value1, Enum.UserInputType.MouseWheel)
		ContextActionService:BindActionAtPriority("FreecamGamepadButton", GpButton, false, Value1, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonY)
		ContextActionService:BindActionAtPriority("FreecamGamepadTrigger", Trigger, false, Value1, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonL2)
		ContextActionService:BindActionAtPriority("FreecamGamepadThumbstick", Thumb, false, Value1, Enum.KeyCode.Thumbstick1, Enum.KeyCode.Thumbstick2)
	end,
	StopCapture = function()
		-- upvalues: Result12_1 (ref), v7 (ref), Result5_1 (ref), v9 (ref), Result6_1 (ref), v8 (ref), Config (copy), Config1 (copy), Config2 (copy), ContextActionService (copy), Result7_1 (ref), Result9_1 (ref), Result10_1 (ref), Zero (copy)
		if not Result12_1 then
			v7 = 1
			
			if Result5_1 then
				v9 = 1
			end
			if Result6_1 then
				v8 = 1
			end
		end
		Zero(Config)
		Zero(Config1)
		Zero(Config2)
		ContextActionService:UnbindAction("FreecamKeyboard")
		
		if Result5_1 then
			ContextActionService:UnbindAction("FreecamKeyboardControlSpeed")
			ContextActionService:UnbindAction("FreecamGamepadControlSpeed")
		end
		if Result6_1 then
			ContextActionService:UnbindAction("FreecamKeyboardTiltControl")
			ContextActionService:UnbindAction("FreecamGamepadTiltControl")
			ContextActionService:UnbindAction("FreecamKeyboardTiltControlSpeed")
			
			if Result7_1 then
				ContextActionService:UnbindAction("FreecamKeyboardSmoothnessControl")
			end
		end
		if Result9_1 then
			ContextActionService:UnbindAction("FreecamKeyboardDoFToggle")
			ContextActionService:UnbindAction("FreecamKeyboardDoFControls")
		end
		if Result10_1 then
			ContextActionService:UnbindAction("FreecamKeyboardPlayerLockToggle")
			ContextActionService:UnbindAction("FreecamKeyboardPlayerLockSwitch")
		end
		if Result12_1 then
			ContextActionService:UnbindAction("FreecamKeyboardCustomGuiToggle")
			ContextActionService:UnbindAction("FreecamKeyboardPlayerGuiToggle")
			ContextActionService:UnbindAction("FreecamKeyboardLeaderboardToggle")
		end
		ContextActionService:UnbindAction("FreecamMousePan")
		ContextActionService:UnbindAction("FreecamMouseWheel")
		ContextActionService:UnbindAction("FreecamGamepadButton")
		ContextActionService:UnbindAction("FreecamGamepadTrigger")
		ContextActionService:UnbindAction("FreecamGamepadThumbstick")
	end,
	getNavSpeed = function()
		-- upvalues: v7 (ref)
		return v7
	end,
	getFovSpeed = function()
		-- upvalues: v9 (ref)
		return v9
	end,
	getRollSpeed = function()
		-- upvalues: v8 (ref)
		return v8
	end
}

local function StepFreecam(DeltaTime: number)
	-- upvalues: Result7_1 (ref), Methods (copy), Result9_1 (ref), DepthOfField (ref), NewModule (copy), NewModule1 (copy), NewModule2 (copy), Result6_1 (ref), NewModule3 (copy), FieldOfView (ref), RadFunction (copy), TanFunction (copy), SqrtFunction (copy), ClampFunction (copy), ScaledVector (copy), _Vector3_1 (ref), _Vector3 (ref), Result10_1 (ref), Inverted (ref), v6 (ref), Z (ref), Y (ref), Result12_1 (ref), Label (ref), Freecam (ref), v2 (ref), v3 (ref), v4 (ref), v5 (ref), Result5_1 (ref), Players1 (ref), Index (ref), CurrentCamera (ref)
	if Result7_1 then
		Methods.SpringControl(DeltaTime)
	end
	if Result9_1 and DepthOfField and DepthOfField.Parent then
		Methods.DoF(DeltaTime)
	end
	local UpdateResult = NewModule:Update(DeltaTime, Methods.Vel(DeltaTime))
	local UpdateResult1 = NewModule1:Update(DeltaTime, Methods.Pan(DeltaTime))
	local UpdateResult2: number = NewModule2:Update(DeltaTime, Methods.Fov(DeltaTime))
	local UpdateResult3 = if Result6_1 then NewModule3:Update(DeltaTime, Methods.Roll(DeltaTime)) else nil
	local SqrtResult = SqrtFunction(0.7002075382097097 / TanFunction((RadFunction(FieldOfView / 2))))
	FieldOfView = ClampFunction(FieldOfView + UpdateResult2 * 300 * (DeltaTime / SqrtResult), 1, 120)
	local Focus = nil
	
	if Result6_1 then
		local ScaledUpdateResult = UpdateResult1 * ScaledVector * (DeltaTime / SqrtResult)
		_Vector3_1 += Vector3.new(ScaledUpdateResult.X, ScaledUpdateResult.Y, UpdateResult3 * -(math.pi / 2) * (DeltaTime / SqrtResult))
		
		if Result7_1 then
			_Vector3_1 = Vector3.new(_Vector3_1.x % math.tau, _Vector3_1.y % math.tau, _Vector3_1.z % math.tau)
		else
			_Vector3_1 = Vector3.new(ClampFunction(_Vector3_1.x, -(math.pi / 2), math.pi / 2), _Vector3_1.y % math.tau, _Vector3_1.z)
		end
		Focus = CFrame.new(_Vector3) * CFrame.fromOrientation(_Vector3_1.x, _Vector3_1.y, _Vector3_1.z) * CFrame.new(UpdateResult * Vector3.new(64, 64, 64) * DeltaTime)
	else
		_Vector3_1 += UpdateResult1 * ScaledVector * (DeltaTime / SqrtResult)
		_Vector3_1 = Vector2.new(ClampFunction(_Vector3_1.x, -(math.pi / 2), math.pi / 2), _Vector3_1.y % math.tau)
		Focus = CFrame.new(_Vector3) * CFrame.fromOrientation(_Vector3_1.x, _Vector3_1.y, 0) * CFrame.new(UpdateResult * Vector3.new(64, 64, 64) * DeltaTime)
	end
	if Result10_1 and Inverted and v6 then
		local ScaledY = UpdateResult.Y * 64 * DeltaTime
		Z = ClampFunction(Z + UpdateResult.Z * 64 * DeltaTime, 5, 50)
		Y = ClampFunction(Y + ScaledY, -10, 10)
		Focus = CFrame.new(v6.Position + Vector3.new(0, Y, 0)) * (if Result6_1 then CFrame.fromOrientation(_Vector3_1.x, _Vector3_1.y, _Vector3_1.z) else CFrame.fromOrientation(_Vector3_1.x, _Vector3_1.y, 0)) * CFrame.new(0, 0, Z)
	end
	if Result12_1 and Label and Label.Parent and Freecam and Freecam.Parent and Freecam.Enabled then
		local Text = ""
		
		if DeltaTime > 0 then
			local PRatio = (Focus.p - _Vector3) / DeltaTime
			Text ..= string.format("Velocity: (%.1f, %.1f, %.1f)\n", PRatio.X, PRatio.Y, PRatio.Z)
		end
		local Text1 = Text .. string.format("FOV: %.1f\n", FieldOfView)
		
		if Result6_1 then
			Text1 ..= string.format("Tilt: %.1f°\n", (math.deg(_Vector3_1.z)))
		end
		if Result7_1 then
			Text1 = (((Text1 .. string.format("Stiffness (Vel): %.1f\n", v2)) .. string.format("Stiffness (Pan): %.1f\n", v3)) .. string.format("Stiffness (FOV): %.1f\n", v4)) .. string.format("Stiffness (Roll): %.1f\n", v5)
		end
		if Result5_1 then
			Text1 = ((Text1 .. string.format("Movement Speed: %.1f\n", Methods.getNavSpeed())) .. string.format("Zoom Speed: %.1f\n", Methods.getFovSpeed())) .. string.format("Tilt Speed: %.1f\n", Methods.getRollSpeed())
		end
		if Result9_1 then
			if DepthOfField and DepthOfField.Parent and DepthOfField.Enabled then
				Text1 = ((((Text1 .. string.format("Custom Depth Of Field: On\n")) .. string.format("Custom Depth Of Field Near Intensity: %.1f\n", DepthOfField.NearIntensity)) .. string.format("Custom Depth Of Field Far Intensity: %.1f\n", DepthOfField.FarIntensity)) .. string.format("Custom Depth Of Field Focus Distance: %.1f\n", DepthOfField.FocusDistance)) .. string.format("Custom Depth Of Field Focus Radius: %.1f\n", DepthOfField.InFocusRadius)
			else
				Text1 ..= string.format("Custom Depth Of Field: Off\n")
			end
		end
		if Result10_1 then
			if Inverted and #Players1 > 0 then
				Text1 ..= string.format("Player Lock: %s\n", Players1[Index].Name)
			else
				Text1 ..= string.format("Player Lock: Off\n")
			end
		end
		Label.Text = Text1
	end
	_Vector3 = Focus.p
	CurrentCamera.CFrame = Focus
	CurrentCamera.Focus = Focus
	CurrentCamera.FieldOfView = FieldOfView
end

local function CheckMouseLockAvailability(): boolean --[[ Line: 1038 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Players (copy), GameSettings (copy)
	local IsDevComputerMovementModeMatch = Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable
	local IsControlModeMatch = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
	local IsComputerMovementModeMatch = GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove
	
	return Players.LocalPlayer.DevEnableMouseLock and (IsControlModeMatch and (not IsComputerMovementModeMatch and not IsDevComputerMovementModeMatch))
end

local Default = nil
local MouseIconEnabled = nil
local CameraType = nil
local Focus = nil
local _CFrame = nil
local FieldOfView1 = nil
local ScreenGuis = {}
local Set3 = {
	Backpack = true,
	Chat = true,
	Health = true,
	PlayerList = true
}
local Set4 = {
	BadgesNotificationsActive = true,
	PointsNotificationsActive = true
}
v1 = {
	Push = function()
		-- upvalues: Set3 (copy), StarterGui (copy), Set4 (copy), LocalPlayer (ref), ScreenGuis (ref), Result4_1 (ref), ChildAddedConnection (ref), Result12_1 (ref), Inverted1 (ref), FieldOfView1 (ref), CurrentCamera (ref), CameraType (ref), _CFrame (ref), Focus (ref), MouseIconEnabled (ref), UserInputService (copy), Result1 (ref), Players (copy), GameSettings (copy), Default (ref), CheckMouseLockAvailability (copy)
		for i in pairs(Set3) do
			Set3[i] = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType[i])
			StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[i], false)
		end
		for CoreName in pairs(Set4) do
			Set4[CoreName] = StarterGui:GetCore(CoreName)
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
			if Result4_1 then
				ChildAddedConnection = PlayerGui.ChildAdded:Connect(function(Child)
					-- upvalues: ScreenGuis (upval), Result12_1 (upval), Inverted1 (upval)
					if Child:IsA("ScreenGui") and Child.Enabled then
						ScreenGuis[#ScreenGuis + 1] = Child
						
						if Result12_1 then
							Child.Enabled = Inverted1
							
							return
						end
						Child.Enabled = false
					end
				end)
			end
		end
		FieldOfView1 = CurrentCamera.FieldOfView
		CurrentCamera.FieldOfView = 70
		CameraType = CurrentCamera.CameraType
		CurrentCamera.CameraType = Enum.CameraType.Custom
		_CFrame = CurrentCamera.CFrame
		Focus = CurrentCamera.Focus
		MouseIconEnabled = UserInputService.MouseIconEnabled
		UserInputService.MouseIconEnabled = false
		local Flag = false
		
		if Result1 then
			if CheckMouseLockAvailability() then
				Default = Enum.MouseBehavior.Default
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			Default = UserInputService.MouseBehavior
		end
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	end,
	Pop = function()
		-- upvalues: Set3 (copy), StarterGui (copy), Set4 (copy), ScreenGuis (ref), Result12_1 (ref), Freecam (ref), Result4_1 (ref), ChildAddedConnection (ref), CurrentCamera (ref), FieldOfView1 (ref), CameraType (ref), _CFrame (ref), Focus (ref), UserInputService (copy), MouseIconEnabled (ref), Default (ref)
		for i, Value in pairs(Set3) do
			StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[i], Value)
		end
		for CoreName, Value1 in pairs(Set4) do
			StarterGui:SetCore(CoreName, Value1)
		end
		for _, ScreenGui in pairs(ScreenGuis) do
			if Result12_1 then
				if ScreenGui.Parent and ScreenGui ~= Freecam then
					ScreenGui.Enabled = true
				end
			elseif ScreenGui.Parent then
				ScreenGui.Enabled = true
			end
		end
		if Result4_1 then
			if ChildAddedConnection then
				ChildAddedConnection:Disconnect()
				ChildAddedConnection = nil
			end
			ScreenGuis = {}
		end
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
	-- upvalues: Players1 (ref), Index (ref), Inverted (ref)
	for Index1, Value in ipairs(Players1) do
		if Value == Player then
			table.remove(Players1, Index1)
			
			if Index == Index1 and Inverted then
				Inverted = false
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
	-- upvalues: Result10_1 (ref), initializePlayerList (copy), Result8_1 (ref), Result2_1 (ref), CurrentCamera (ref), Result6_1 (ref), _Vector3_1 (ref), _Vector3 (ref), FieldOfView (ref), NewModule (copy), NewModule1 (copy), NewModule2 (copy), NewModule3 (copy), Result12_1 (ref), Result7_1 (ref), v2 (ref), v3 (ref), v4 (ref), v5 (ref), PlayerGui (ref), LocalPlayer (ref), Freecam (ref), Label (ref), v1 (ref), Result9_1 (ref), DepthOfField (ref), RunService (copy), StepFreecam (copy), Methods (copy)
	if Result10_1 then
		initializePlayerList()
	end
	if not Result8_1 and Result2_1 then
		script:SetAttribute("FreecamEnabled", true)
	end
	local CurrentCameraCFrame = CurrentCamera.CFrame
	_Vector3_1 = if Result6_1 then Vector3.new(CurrentCameraCFrame:toEulerAnglesYXZ()) else Vector2.new(CurrentCameraCFrame:toEulerAnglesYXZ())
	_Vector3 = CurrentCameraCFrame.p
	FieldOfView = CurrentCamera.FieldOfView
	NewModule:Reset((Vector3.new()))
	NewModule1:Reset(Vector2.new())
	NewModule2:Reset(0)
	
	if Result6_1 then
		NewModule3:Reset(0)
	end
	if not Result12_1 and Result7_1 then
		v2 = 1.5
		v3 = 1
		v4 = 4
		v5 = 1
	end
	if Result12_1 then
		PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
		Freecam = PlayerGui:WaitForChild("Freecam")
		
		if not Label or not Label.Parent then
			Label = Instance.new("TextLabel")
			Label.Name = "FreecamCustomGui"
			Label.TextColor3 = Color3.new(1, 1, 1)
			Label.Font = Enum.Font.SourceSansBold
			Label.TextSize = 20
			Label.TextStrokeTransparency = 0
			Label.BackgroundTransparency = 1
			Label.TextWrapped = true
			Label.TextXAlignment = Enum.TextXAlignment.Right
			Label.AutomaticSize = Enum.AutomaticSize.Y
			Label.AnchorPoint = Vector2.new(1, 1)
			Label.Position = UDim2.new(1, -10, 1, -10)
			Label.Size = UDim2.new(0, 400, 0, 0)
			Label.Parent = Freecam
		end
	end
	v1.Push()
	
	if Result9_1 and (not DepthOfField or not DepthOfField.Parent) then
		DepthOfField = Instance.new("DepthOfFieldEffect")
		DepthOfField.Enabled = false
		DepthOfField.Name = "FreecamDepthOfField"
		DepthOfField.Parent = CurrentCamera
	end
	RunService:BindToRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam)
	Methods.StartCapture()
end

local function StopFreecam()
	-- upvalues: Result8_1 (ref), Result2_1 (ref), Result10_1 (ref), PlayerAddedConnection (ref), PlayerRemovingConnection (ref), Inverted (ref), Index (ref), Players1 (ref), Result9_1 (ref), DepthOfField (ref), DepthOfFieldEffects (ref), ChildAddedConnection1 (ref), ChildAddedConnection2 (ref), Result12_1 (ref), Freecam (ref), Inverted1 (ref), Inverted2 (ref), Methods (copy), RunService (copy), v1 (ref)
	if not Result8_1 and Result2_1 then
		script:SetAttribute("FreecamEnabled", false)
	end
	if Result10_1 then
		if PlayerAddedConnection then
			PlayerAddedConnection:Disconnect()
			PlayerAddedConnection = nil
		end
		if PlayerRemovingConnection then
			PlayerRemovingConnection:Disconnect()
			PlayerRemovingConnection = nil
		end
		Inverted = false
		Index = 1
		Players1 = {}
	end
	if Result9_1 and DepthOfField and DepthOfField.Parent then
		if DepthOfField.Enabled then
			for _, DepthOfFieldEffect in ipairs(DepthOfFieldEffects) do
				if DepthOfFieldEffect.Parent then
					DepthOfFieldEffect.Enabled = true
				end
			end
			if ChildAddedConnection1 then
				ChildAddedConnection1:Disconnect()
				ChildAddedConnection1 = nil
			end
			if ChildAddedConnection2 then
				ChildAddedConnection2:Disconnect()
				ChildAddedConnection2 = nil
			end
			DepthOfFieldEffects = {}
		end
		DepthOfField.Enabled = false
	end
	if Result12_1 then
		if Freecam and Freecam.Parent then
			Freecam.Enabled = false
		end
		Inverted1 = false
		Inverted2 = false
	end
	Methods.StopCapture()
	RunService:UnbindFromRenderStep("Freecam")
	v1.Pop()
end

local Inverted3 = false

local function ToggleFreecam() --[[ Line: 1348 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Inverted3 (ref), StopFreecam (copy), StartFreecam (copy), Result8_1 (ref)
	if Inverted3 then
		StopFreecam()
	else
		StartFreecam()
	end
	Inverted3 = not Inverted3
	
	if Result8_1 then
		script:SetAttribute("FreecamEnabled", Inverted3)
	end
end

local function CheckMacro(p1)
	-- upvalues: UserInputService (copy), Inverted3 (ref), StopFreecam (copy), StartFreecam (copy), Result8_1 (ref), ToggleFreecam (copy)
	for i = 1, #p1 - 1 do
		if not UserInputService:IsKeyDown(p1[i]) then return end
	end
	ToggleFreecam()
end

ContextActionService:BindActionAtPriority("FreecamToggle", function(_, UserInputState, Input)
	-- upvalues: List (copy), CheckMacro (copy)
	if UserInputState == Enum.UserInputState.Begin and Input.KeyCode == List[#List] then
		CheckMacro(List)
	end
	return Enum.ContextActionResult.Pass
end, false, Value, List[#List])

if Result8_1 or Result2_1 then
	script:SetAttribute("FreecamEnabled", Inverted3)
	script:GetAttributeChangedSignal("FreecamEnabled"):Connect(function()
		-- upvalues: Inverted3 (ref), StartFreecam (copy), StopFreecam (copy)
		local FreecamEnabledAttribute = script:GetAttribute("FreecamEnabled")
		
		if typeof(FreecamEnabledAttribute) ~= "boolean" then
			script:SetAttribute("FreecamEnabled", Inverted3)
			
			return
		end
		if FreecamEnabledAttribute ~= Inverted3 then
			if FreecamEnabledAttribute then
				StartFreecam()
				Inverted3 = true
				
				return
			end
			StopFreecam()
			Inverted3 = false
		end
	end)
end
return {}