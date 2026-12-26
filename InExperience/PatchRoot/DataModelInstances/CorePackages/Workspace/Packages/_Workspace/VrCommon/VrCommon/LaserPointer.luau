-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.1ms ]]

local VrCommon = script:FindFirstAncestor("VrCommon")
local Parent = VrCommon.Parent
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local CreateFunction = require(Parent.AppCommonLib).Create
local VRUtilModule = require(VrCommon.VRUtil)
require(VrCommon.Panel3D)
local EnableUserInputCFrameLogging = game:DefineFastFlag("EnableUserInputCFrameLogging", false)
local RenderCaptureAlwaysOnTopGuiEngineFeature = game:GetEngineFeature("RenderCaptureAlwaysOnTopGui")
local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	Players.Changed:wait()
	LocalPlayer = Players.LocalPlayer
end
local function fromLinearRGB(p1): Color3
	return Color3.new(p1.r ^ 2.2, p1.g ^ 2.2, p1.b ^ 2.2)
end

local function addPartsToGame(...)
	-- upvalues: GuiService (copy)
	local Parts = { ... }
	local CoreEffectFolder = GuiService.CoreEffectFolder
	
	if not CoreEffectFolder then
		coroutine.wrap(function()
			-- upvalues: GuiService (upval), Parts (copy), CoreEffectFolder (copy)
			while GuiService.Changed:wait() ~= "CoreEffectFolder" and GuiService.CoreEffectFolder == nil do
			end
			for _, Part in pairs(Parts) do
				Part.Parent = CoreEffectFolder
				Part.CanTouch = false
				Part.CanCollide = false
				Part.CanQuery = false
			end
		end)()
		
		return
	end
	for _, Part in pairs(Parts) do
		Part.Parent = CoreEffectFolder
		Part.CanTouch = false
		Part.CanCollide = false
		Part.CanQuery = false
	end
end

local function removePartsFromGame(...)
	for _, Value in pairs({ ... }) do
		Value.Parent = nil
	end
end

local function getLocalHumanoid()
	-- upvalues: LocalPlayer (ref)
	local Character = LocalPlayer.Character
	
	if not Character then return end
	for _, Humanoid in pairs(Character:GetChildren()) do
		if Humanoid:IsA("Humanoid") then
			return Humanoid
		end
	end
end

local function applyExpCurve(Value: number, BallWaveExp: number): number --[[ Line: 85 | Recovered 2 calls inlined by the compiler ]]
	local ValuePower = Value ^ BallWaveExp
	
	if ValuePower ~= ValuePower then
		ValuePower = math.abs(Value) ^ BallWaveExp
	end
	return ValuePower
end

local Mode = {
	Disabled = 0,
	Pointer = 1,
	Navigation = 2,
	Hidden = 3,
	DualPointer = 4
}
local _Color3 = Color3.fromRGB(0, 162, 255)
local _Color3_1 = Color3.new(_Color3.r ^ 2.2, _Color3.g ^ 2.2, _Color3.b ^ 2.2)
local _Color31 = Color3.fromRGB(253, 68, 72)
local Data = {
	MODE_ENABLED = true,
	ARC_THICKNESS = 0.0125,
	PLOP_GOOD = "rbxasset://textures/ui/VR/VRPointerDiscBlue.png",
	PLOP_BAD = "rbxasset://textures/ui/VR/VRPointerDiscRed.png",
	PLOP_BALL_SIZE = 0.5,
	PLOP_SIZE = 2,
	PLOP_PULSE_MIN_SIZE = 0,
	PLOP_PULSE_MAX_SIZE = 2,
	MAX_VALID_DISTANCE = 100,
	BUTTON_DOWN_THRESHOLD = 0.95,
	BUTTON_UP_THRESHOLD = 0.5,
	MIN_VELOCITY = 10,
	RANGE_T_EXP = 2,
	G = 10,
	PULSE_DURATION = 0.8,
	PULSE_PERIOD = 1,
	PULSE_EXP = 2,
	PULSE_SIZE_0 = 0.25,
	PULSE_SIZE_1 = 2,
	BALL_WAVE_PERIOD = 2,
	BALL_WAVE_AMPLITUDE = 0.5,
	BALL_WAVE_START = 0.25,
	BALL_WAVE_EXP = 0.8,
	FLOOR_OFFSET = 4.5,
	FADE_OUT_DURATION = 0.125,
	FADE_IN_DURATION = 0.125,
	TRANSITION_DURATION = 0.25,
	ARC_COLOR_GOOD = _Color3_1,
	ARC_COLOR_BAD = Color3.new(_Color31.r ^ 2.2, _Color31.g ^ 2.2, _Color31.b ^ 2.2),
	PLOP_BALL_COLOR_GOOD = BrickColor.new("Bright green"),
	PLOP_BALL_COLOR_BAD = BrickColor.new("Bright red")
}
local ArcColorGood = Data.ARC_COLOR_GOOD
local ArcColorBad = Data.ARC_COLOR_BAD
local _Color32 = Color3.fromRGB(0, 255, 162)
local Data1 = {
	MODE_ENABLED = true,
	ARC_THICKNESS = 0.01,
	MAX_DISTANCE = 50,
	G = 0,
	SWITCH_AIM_THRESHOLD = 0.2617993877991494,
	TRANSITION_DURATION = 0.075,
	ARC_COLOR_GOOD = ArcColorGood,
	ARC_COLOR_BAD = ArcColorBad,
	ARC_COLOR_HIT = Color3.new(_Color32.r ^ 2.2, _Color32.g ^ 2.2, _Color32.b ^ 2.2)
}
local _Vector2 = Vector2.new(0, 0)
local _Vector2_1 = Vector2.new(1, 1)
local Module = {}
Module.__index = Module
Module.Mode = Mode

function Module:new()
	-- upvalues: Module (copy), VRService (copy), CreateFunction (copy), CoreGui (copy), Data (copy), _Vector2_1 (copy), _Vector2 (copy), RenderCaptureAlwaysOnTopGuiEngineFeature (copy), GuiService (copy)
	local Meta = setmetatable({}, Module)
	Meta.laserMaxDistance = VRService.LaserDistance
	Meta.laserHand = 0
	Meta.inputUserCFrame = Enum.UserCFrame.RightHand
	Meta.equippedTool = false
	Meta.lastLaserModeHit = tick()
	Meta.guiMenuIsOpen = false
	Meta.externalForcePointer = false
	Meta.forceDotActive = true
	Meta.navHitPoint = Vector3.new(0, 0, 0)
	Meta.navHitNormal = Vector3.new(0, 1, 0)
	Meta.navHitPart = nil
	Meta.navigationIsValid = false
	Meta.lastNavigationValidityChangeTime = tick()
	Meta.plopBallBounceStart = tick()
	Meta.buttonPressStart = 0
	Meta.showPlopBallOnPointer = false
	Meta.parabola = CreateFunction("ParabolaAdornment")({
		Name = "LaserPointerParabola",
		A = -1,
		B = 2,
		C = 0,
		Color3 = nil,
		Visible = false,
		Parent = CoreGui,
		Thickness = Data.ARC_THICKNESS
	})
	Meta.originPart = CreateFunction("Part")({
		Name = "LaserPointerOrigin",
		Anchored = true,
		CanCollide = false,
		Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224),
		Transparency = 1,
		TopSurface = Enum.SurfaceType.SmoothNoOutlines,
		BottomSurface = Enum.SurfaceType.SmoothNoOutlines,
		Material = Enum.Material.SmoothPlastic
	})
	Meta.parabola.Adornee = Meta.originPart
	Meta.parabolaOffhand = CreateFunction("ParabolaAdornment")({
		Name = "LaserPointerparabolaOffhand",
		A = 0,
		B = 0.000001,
		C = 0,
		Transparency = 0.5,
		Visible = false,
		Parent = CoreGui,
		Color3 = Color3.new(1, 1, 1),
		Thickness = Data.ARC_THICKNESS
	})
	Meta.originPartOffhand = CreateFunction("Part")({
		Name = "LaserPointerOriginOffhand",
		Anchored = true,
		CanCollide = false,
		Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224),
		Transparency = 1,
		TopSurface = Enum.SurfaceType.SmoothNoOutlines,
		BottomSurface = Enum.SurfaceType.SmoothNoOutlines,
		Material = Enum.Material.SmoothPlastic
	})
	Meta.parabolaOffhand.Adornee = Meta.originPartOffhand
	Meta.plopPart = CreateFunction("Part")({
		Name = "LaserPointerTeleportPlop",
		Anchored = true,
		CanCollide = false,
		Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224),
		Transparency = 1
	})
	Meta.plopBall = CreateFunction("Part")({
		Name = "LaserPointerTeleportPlopBall",
		Anchored = true,
		CanCollide = false,
		TopSurface = Enum.SurfaceType.SmoothNoOutlines,
		BottomSurface = Enum.SurfaceType.SmoothNoOutlines,
		Material = Enum.Material.Neon,
		BrickColor = Data.PLOP_BALL_COLOR_GOOD,
		Shape = Enum.PartType.Ball,
		Size = Vector3.new(1, 1, 1) * Data.PLOP_BALL_SIZE
	})
	Meta.plopAdorn = CreateFunction("ImageHandleAdornment")({
		Name = "LaserPointerTeleportPlopAdorn",
		Parent = Meta.plopPart,
		Adornee = Meta.plopPart,
		Size = _Vector2_1 * Data.PLOP_SIZE,
		Image = Data.PLOP_GOOD
	})
	Meta.plopAdornPulse = CreateFunction("ImageHandleAdornment")({
		Name = "LaserPointerTeleportPlopAdornPulse",
		Transparency = 0.5,
		Parent = Meta.plopPart,
		Adornee = Meta.plopPart,
		Size = _Vector2,
		Image = Data.PLOP_GOOD
	})
	Meta.cursorPart = CreateFunction("Part")({
		Name = "Cursor",
		CanCollide = false,
		CanQuery = false,
		CanTouch = false,
		Anchored = true,
		Transparency = 1
	})
	Meta.cursorSurfaceGui = CreateFunction("SurfaceGui")({
		Name = "CursorSurfaceGui",
		Active = false,
		AlwaysOnTop = true,
		Enabled = false,
		ZOffset = 10,
		Adornee = if RenderCaptureAlwaysOnTopGuiEngineFeature then Meta.cursorPart else nil,
		Parent = if RenderCaptureAlwaysOnTopGuiEngineFeature then CoreGui else Meta.cursorPart
	})
	Meta.cursorImage = CreateFunction("ImageLabel")({
		Image = "rbxasset://textures/Cursors/Gamepad/Pointer.png",
		BackgroundTransparency = 1,
		ImageColor3 = Color3.new(0, 1, 0),
		Parent = Meta.cursorSurfaceGui,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, 0, 1, 0)
	})
	Meta.connections = {}
	table.insert(Meta.connections, VRService:GetPropertyChangedSignal("LaserPointer"):Connect(function()
		-- upvalues: Meta (copy)
		Meta:onModeChanged()
	end))
	Meta:onModeChanged()
	GuiService.MenuOpened:connect(function()
		-- upvalues: Meta (copy)
		Meta.guiMenuIsOpen = true
	end)
	GuiService.MenuClosed:connect(function()
		-- upvalues: Meta (copy)
		Meta.guiMenuIsOpen = false
	end)
	Meta.inputUserCFrame = VRService.GuiInputUserCFrame
	VRService.Changed:connect(function(p1)
		-- upvalues: Meta (copy), VRService (upval)
		if p1 == "GuiInputUserCFrame" then
			Meta.inputUserCFrame = VRService.GuiInputUserCFrame
			
			return
		end
		if p1 == "PointerHitCFrame" or p1 == "DidPointerHit" then
			Meta:cursorInputsChanged()
			
			return
		end
		if p1 == "VRSessionState" and VRService.VRSessionState == Enum.VRSessionState.Focused then
			Meta:updateInputUserCFrame()
		end
	end)
	VRService.LaserPointerTriggered:connect(function(Input)
		-- upvalues: Meta (copy)
		if game:GetEngineFeature("ImprovedTriggerFire") and Input.UserInputState ~= Enum.UserInputState.End then return end
		if (Input.KeyCode == Enum.KeyCode.ButtonR1 or Input.KeyCode == Enum.KeyCode.ButtonR2 or Input.KeyCode == Enum.KeyCode.ButtonR3 or Input.KeyCode == Enum.KeyCode.ButtonA or Input.KeyCode == Enum.KeyCode.ButtonB) and Meta.laserHand ~= 0 then
			Meta.laserHand = 0
			Meta:updateInputUserCFrame()
			
			return
		end
		if (Input.KeyCode == Enum.KeyCode.ButtonL1 or Input.KeyCode == Enum.KeyCode.ButtonL2 or Input.KeyCode == Enum.KeyCode.ButtonL3 or Input.KeyCode == Enum.KeyCode.ButtonX or Input.KeyCode == Enum.KeyCode.ButtonY) and Meta.laserHand ~= 1 then
			Meta.laserHand = 1
			Meta:updateInputUserCFrame()
		end
	end)
	VRService.UserCFrameEnabled:Connect(function(_, _)
		-- upvalues: Meta (copy)
		Meta:updateInputUserCFrame()
	end)
	Meta:updateInputUserCFrame()
	
	return Meta
end

function Module.hasAnyHandController()
	-- upvalues: VRService (copy)
	return VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)
end

function Module.getModeName(p1)
	-- upvalues: Mode (copy)
	for i, Value in pairs(Mode) do
		if p1 == Value then
			return i
		end
	end
	return "unknown"
end

function Module:updateInputUserCFrame()
	-- upvalues: EnableUserInputCFrameLogging (copy), VRService (copy)
	local GuiInputUserCFrame = if EnableUserInputCFrameLogging then VRService.GuiInputUserCFrame else nil
	
	if VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and self.laserHand == 0 then
		VRService.GuiInputUserCFrame = Enum.UserCFrame.RightHand
	elseif VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) and self.laserHand == 1 then
		VRService.GuiInputUserCFrame = Enum.UserCFrame.LeftHand
	elseif VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) then
		VRService.GuiInputUserCFrame = Enum.UserCFrame.RightHand
	elseif VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
		VRService.GuiInputUserCFrame = Enum.UserCFrame.LeftHand
	else
		VRService.GuiInputUserCFrame = Enum.UserCFrame.Head
	end
	if EnableUserInputCFrameLogging and GuiInputUserCFrame ~= VRService.GuiInputUserCFrame then
		print("Updated GuiInputUserCFrame is: " .. tostring(VRService.GuiInputUserCFrame))
	end
end

function Module:onModeChanged(_)
	-- upvalues: VRService (copy), addPartsToGame (copy), removePartsFromGame (copy)
	self:updateInputUserCFrame()
	
	if VRService.LaserPointer == Enum.VRLaserPointerMode.Disabled then
		addPartsToGame(self.originPart, self.cursorPart)
		removePartsFromGame(self.plopPart, self.plopBall, self.originPartOffhand)
		self.forceDotActive = true
		self.parabola.Visible = false
		self.parabolaOffhand.Visible = false
		self:setNavigationActionEnabled(false)
		
		return
	end
	if VRService.LaserPointer == Enum.VRLaserPointerMode.Pointer then
		addPartsToGame(self.originPart, self.cursorPart)
		removePartsFromGame(self.plopPart, self.plopBall, self.originPartOffhand)
		self.parabola.Visible = true
		self.parabolaOffhand.Visible = false
		self:setNavigationActionEnabled(false)
		self.forceDotActive = false
		
		return
	end
	if VRService.LaserPointer == Enum.VRLaserPointerMode.DualPointer then
		addPartsToGame(self.originPart, self.originPartOffhand, self.cursorPart)
		removePartsFromGame(self.plopPart, self.plopBall)
		self.parabola.Visible = true
		self.parabolaOffhand.Visible = true
		self:setNavigationActionEnabled(false)
		self.forceDotActive = false
	end
end

function Module:setMode(Pointer)
	-- upvalues: Mode (copy), VRService (copy)
	if Pointer == Mode.Disabled or Pointer == Mode.Hidden then
		VRService.LaserPointer = Enum.VRLaserPointerMode.Disabled
		
		return
	end
	if Pointer == Mode.Pointer or Pointer == Mode.Navigation then
		VRService.LaserPointer = Enum.VRLaserPointerMode.Pointer
		
		return
	end
	if Pointer == Mode.DualPointer then
		VRService.LaserPointer = Enum.VRLaserPointerMode.DualPointer
	end
end

function Module:setEnableAmbidexterousPointer(_) end

function Module:calculateLaunchVelocity(A: number, Scale: number, Scale1: number)
	return -(math.sqrt(A / math.sqrt(2) / 2) * Scale) / math.sqrt(2 * Scale1 * math.sqrt(2) / 2 + 2 * Scale * 0.7071067811865475)
end

function Module:isHeadMounted(): boolean
	-- upvalues: VRService (copy)
	return VRService.GuiInputUserCFrame == Enum.UserCFrame.Head
end

function Module:shouldForcePointer()
	return self.externalForcePointer or self.guiMenuIsOpen
end

function Module:setForcePointer(ExternalForcePointer)
	self.externalForcePointer = ExternalForcePointer
end

function Module:getNavigationOrigin(): Vector3?
	-- upvalues: getLocalHumanoid (copy)
	local LocalHumanoid = getLocalHumanoid()
	
	if not LocalHumanoid then return end
	local Torso = LocalHumanoid.Torso
	
	if not Torso then return end
	return Torso.Position + Vector3.new(0, -(Torso.Size.Y / 2) - (if LocalHumanoid.RigType == Enum.HumanoidRigType.R6 then 2 else LocalHumanoid.HipHeight), 0)
end

function Module:horzDistanceFromCharacter(p2)
	-- upvalues: LocalPlayer (ref)
	local Character = LocalPlayer.Character
	
	if Character then
		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
		
		return if HumanoidRootPart then ((HumanoidRootPart:GetRenderCFrame().p - p2) * Vector3.new(1, 0, 1)).magnitude else math.huge
	else
		return math.huge
	end
end

function Module:onNavigateAction(_, UserInputState, _)
	-- upvalues: VRService (copy)
	if UserInputState == Enum.UserInputState.Begin then
		VRService:RequestNavigation(CFrame.new(self.navHitPoint, self.navHitPoint + self.navHitNormal) * CFrame.Angles(math.pi / 2, 0, 0), self.inputUserCFrame)
	end
end

function Module.setNavigationActionEnabled(p2, p3)
	-- upvalues: ContextActionService (copy)
	if p3 then
		ContextActionService:BindCoreAction("LaserPointerNavigate", function(...)
			-- upvalues: p2 (copy)
			p2:onNavigateAction(...)
		end, false, Enum.KeyCode.ButtonA)
	else
		ContextActionService:UnbindCoreAction("LaserPointerNavigate")
	end
end

function Module:setArcLaunchParams(Angle: number, Scale, Scale1: number, Scale2: number)
	local ScaledCosine = math.cos(Angle) * Scale
	local ScaledSine = math.sin(Angle) * Scale
	
	if ScaledCosine == 0 then
		ScaledCosine = 0.000001
	end
	self.parabola.A = -(0.5 * Scale1) * (1 / ScaledCosine ^ 2)
	self.parabola.B = ScaledSine / ScaledCosine
	self.parabola.C = 0
	self.parabola.Range = Scale2 * 1.5
end

function Module:renderAsParabola(X, Scale)
	self.originPart.CFrame = CFrame.new(X, X + Scale * Vector3.new(1, 0, 1)) * CFrame.Angles(0, math.pi / 2, 0)
end

function Module:renderAsLaser(X, Y)
	self.originPart.CFrame = CFrame.new(X, Y) * CFrame.Angles(0, math.pi / 2, 0)
	self.parabola.A = 0
	self.parabola.B = 0.000001
	self.parabola.C = 0
	self.parabola.Range = (Y - X).magnitude
end

function Module:renderOffhandLaser(X, Y)
	self.originPartOffhand.CFrame = CFrame.new(X, Y) * CFrame.Angles(0, math.pi / 2, 0)
	self.parabolaOffhand.Range = (Y - X).magnitude
end

function Module:canNavigateTo(NavHitPart, _, NavHitNormal): boolean
	-- upvalues: LocalPlayer (ref)
	local Character = LocalPlayer.Character
	
	return if Character and (Character:FindFirstChild("HumanoidRootPart") and NavHitPart) then not (NavHitNormal.Y < -0.000001) else false
end

function Module:checkHeadMountedMode(Object)
	-- upvalues: Mode (copy), GuiService (copy)
	if self:shouldForcePointer() then
		self:setMode(Mode.Pointer)
		
		return
	end
	local CoreGuiFolder = GuiService.CoreGuiFolder
	
	if Object and Object:IsDescendantOf(CoreGuiFolder) then
		self:setMode(Mode.Pointer)
	else
		self:setMode(Mode.Navigation)
	end
end

function Module:setNavigationValidState(NavigationIsValid)
	-- upvalues: Data (copy)
	if NavigationIsValid == self.navigationIsValid then return end
	self.navigationIsValid = NavigationIsValid
	self.lastNavigationValidityChangeTime = tick()
	
	if NavigationIsValid then
		self.plopBallBounceStart = tick()
		self.parabola.Color3 = Data.ARC_COLOR_GOOD
		self.plopAdorn.Visible = true
		self.plopAdorn.Image = Data.PLOP_GOOD
		self.plopAdornPulse.Visible = true
		self.plopAdornPulse.Image = Data.PLOP_GOOD
		self.plopBall.BrickColor = Data.PLOP_BALL_COLOR_GOOD
	else
		self.parabola.Color3 = Data.ARC_COLOR_BAD
		self.plopAdorn.Visible = false
		self.plopAdorn.Image = Data.PLOP_BAD
		self.plopAdornPulse.Visible = false
		self.plopAdornPulse.Image = Data.PLOP_BAD
		self.plopBall.BrickColor = Data.PLOP_BALL_COLOR_BAD
	end
end

function Module:updateNavPlop(X, NavHitNormal)
	-- upvalues: Data (copy), _Vector2_1 (copy), _Vector2 (copy), applyExpCurve (copy)
	local Elapsed = tick() - self.plopBallBounceStart
	local _CFrame = CFrame.new(X, X + NavHitNormal)
	local NewBallWaveStart = 0
	
	if self.navigationIsValid then
		local Sine = math.sin(Elapsed * 2 * math.pi / Data.BALL_WAVE_PERIOD)
		local BallWaveExp: number = Data.BALL_WAVE_EXP
		NewBallWaveStart = Data.BALL_WAVE_START + applyExpCurve(Sine, BallWaveExp) * Data.BALL_WAVE_AMPLITUDE
	end
	self.plopPart.CFrame = _CFrame
	self.plopBall.CFrame = _CFrame * CFrame.new(0, 0, -NewBallWaveStart)
	local ElapsedRemainder = Elapsed % Data.PULSE_PERIOD
	
	if ElapsedRemainder > 0 then
		local ElapsedRemainderRatio = ElapsedRemainder / Data.PULSE_DURATION
		
		if ElapsedRemainderRatio < 1 then
			self.plopAdornPulse.Visible = true
			local PlopAdornPulse = self.plopAdornPulse
			local PulseSize0 = Data.PULSE_SIZE_0
			local PulseExp: number = Data.PULSE_EXP
			PlopAdornPulse.Size = _Vector2_1 * (PulseSize0 + applyExpCurve(ElapsedRemainderRatio, PulseExp) * (Data.PULSE_SIZE_1 - Data.PULSE_SIZE_0))
			self.plopAdornPulse.Transparency = 0.5 + ElapsedRemainderRatio * 0.5
		else
			self.plopAdornPulse.Visible = false
			self.plopAdornPulse.Size = _Vector2
			self.pulseStartTime = tick() + Data.PULSE_PERIOD
		end
	end
end

function Module:updateNavigationMode(NavHitPoint, NavHitNormal, NavHitPart)
	self.navHitPoint = NavHitPoint
	self.navHitNormal = NavHitNormal
	self.navHitPart = NavHitPart
	self:updateNavPlop(NavHitPoint, NavHitNormal)
	self:setNavigationValidState(self:canNavigateTo(self.navHitPart, self.navHitPoint, self.navHitNormal))
end

function Module:showHitBallOnLaserPointer(p2)
	-- upvalues: addPartsToGame (copy), removePartsFromGame (copy)
	if p2 then
		if not self.showPlopBallOnPointer then
			self.showPlopBallOnPointer = true
			addPartsToGame(self.plopBall)
		end
	elseif self.showPlopBallOnPointer then
		removePartsFromGame(self.plopBall)
		self.showPlopBallOnPointer = false
	end
end

function Module:cursorInputsChanged()
	-- upvalues: VRService (copy), VRUtilModule (copy)
	local DidPointerHit = VRService.DidPointerHit
	self.cursorSurfaceGui.Enabled = DidPointerHit
	
	if DidPointerHit then
		local PointerHitCFrame = VRService.PointerHitCFrame
		local XScale = 1
		local X = (VRUtilModule.GetUserCFrameWorldSpace(Enum.UserCFrame.Head).Position - PointerHitCFrame.Position).magnitude * 0.01
		
		if X < 0.05 then
			XScale = X / 0.05
			X = 0.05
		end
		self.cursorPart.Size = Vector3.new(X, X, X)
		self.cursorPart.CFrame = PointerHitCFrame * CFrame.new(0, 0, X * 0.5)
		self.cursorImage.Size = UDim2.new(XScale, 0, XScale, 0)
	end
end

function Module:updateCursor_DEPRECATED()
	-- upvalues: VRService (copy), VRUtilModule (copy)
	if VRService.DidPointerHit then
		local PointerHitCFrame = VRService.PointerHitCFrame
		local UserCFrameWorldSpace = VRUtilModule.GetUserCFrameWorldSpace(self.inputUserCFrame)
		
		if self:isHeadMounted() then
			UserCFrameWorldSpace = VRUtilModule.GetUserCFrameWorldSpace(Enum.UserCFrame.Head)
		end
		local P = UserCFrameWorldSpace.p
		local LookVector = UserCFrameWorldSpace.lookVector
		local Position = PointerHitCFrame.Position
		local LookVector1 = PointerHitCFrame.lookVector
		local DotProduct: number = LookVector1:Dot(LookVector)
		
		if math.abs(DotProduct) > 0.001 then
			local NewP = P + (Position - P):Dot(LookVector1) / DotProduct * LookVector
			PointerHitCFrame = PointerHitCFrame.Rotation + NewP
		end
		local XScale = 1
		local X = (workspace.CurrentCamera.CFrame.Position - PointerHitCFrame.Position).magnitude * 0.01
		
		if X < 0.05 then
			XScale = X / 0.05
			X = 0.05
		end
		self.cursorPart.Size = Vector3.new(X, X, X)
		self.cursorPart.CFrame = PointerHitCFrame * CFrame.new(0, 0, X * 0.5)
		self.cursorImage.Size = UDim2.new(XScale, 0, XScale, 0)
	end
	self.cursorSurfaceGui.Enabled = VRService.DidPointerHit
end

function Module:disableComponent()
	-- upvalues: removePartsFromGame (copy), RenderCaptureAlwaysOnTopGuiEngineFeature (copy)
	removePartsFromGame(self.parabola, self.parabolaOffhand, self.originPart, self.originPartOffhand, self.plopPart, self.plopBall, self.cursorPart)
	
	if RenderCaptureAlwaysOnTopGuiEngineFeature then
		removePartsFromGame(self.cursorSurfaceGui)
	end
	self:setNavigationActionEnabled(false)
	
	for _, Connection in pairs(self.connections) do
		Connection:Disconnect()
	end
	self.connections = {}
end

function Module:update(_)
	-- upvalues: VRService (copy), Data1 (copy), LocalPlayer (ref), VRUtilModule (copy)
	if VRService.LaserPointer == Enum.VRLaserPointerMode.Disabled then return end
	self.parabola.Thickness = Data1.ARC_THICKNESS * workspace.CurrentCamera.HeadScale
	self.parabolaOffhand.Thickness = Data1.ARC_THICKNESS * workspace.CurrentCamera.HeadScale
	
	if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool") then
		self.parabola.Color3 = Data1.ARC_COLOR_BAD
	else
		self.parabola.Color3 = VRService.DidPointerHit and Data1.ARC_COLOR_HIT or Data1.ARC_COLOR_GOOD
	end
	local UserCFrameWorldSpace = VRUtilModule.GetUserCFrameWorldSpace(self.inputUserCFrame)
	local P = UserCFrameWorldSpace.p
	local LookVector = UserCFrameWorldSpace.lookVector
	local NewP = if VRService.DidPointerHit then P + LookVector * (VRService.PointerHitCFrame.Position - P).magnitude else P + LookVector * self.laserMaxDistance
	
	if self:isHeadMounted() then
		self.parabola.Visible = false
	else
		self.parabola.Visible = true
		self:renderAsLaser(P, NewP)
	end
	if VRService.LaserPointer == Enum.VRLaserPointerMode.DualPointer then
		if self:isHeadMounted() then
			self.parabolaOffhand.Visible = false
			
			return
		end
		self.parabolaOffhand.Visible = true
		local UserCFrameWorldSpace1 = VRUtilModule.GetUserCFrameWorldSpace(if self.inputUserCFrame == Enum.UserCFrame.RightHand then Enum.UserCFrame.LeftHand else Enum.UserCFrame.RightHand)
		local P1 = UserCFrameWorldSpace1.p
		self:renderOffhandLaser(P1, P1 + UserCFrameWorldSpace1.lookVector * 3)
	end
end

return Module