-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 26.3ms ]]

local VrCommon = script:FindFirstAncestor("VrCommon")
local Parent = VrCommon.Parent
local VRService = game:GetService("VRService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local VRUtilModule = require(VrCommon.VRUtil)
local CreateFunction = require(Parent.AppCommonLib).Create
local Text = "Panel3DRenderStep-" .. game:GetService("HttpService"):GenerateGUID()
local _Vector2 = Vector2.new(0, 0)
local _CFrame = CFrame.new(0, -0.5, -5.5)
local _CFrame1 = CFrame.new(0, 0, -3)
local v1 = CFrame.new(0, 0, -0.1) * CFrame.Angles(0, math.pi, 0)
local ModalPanel = nil
local ModalPanel1 = nil
local LookAtDistance = math.huge
local v2 = nil
local CursorPos: Vector2 = _Vector2
local NewResults = {}
local Frame = CreateFunction("ImageLabel")({
	Image = "rbxasset://textures/Cursors/Gamepad/Pointer.png",
	BackgroundTransparency = 1,
	ZIndex = 1000000000,
	ImageColor3 = Color3.new(0, 1, 0)
})
local Parent1 = CreateFunction("Folder")({ Name = "VRCorePanelParts", Archivable = false })
local CoreEffectFolder = CreateFunction("Folder")({ Name = "VRCoreEffectParts", Archivable = false })
pcall(function()
	-- upvalues: GuiService (copy), Parent1 (copy), CoreEffectFolder (copy)
	GuiService.CoreGuiFolder = Parent1
	GuiService.CoreEffectFolder = CoreEffectFolder
end)
local Module = {
	Type = {
		None = 0,
		Standard = 1,
		Fixed = 2,
		HorizontalFollow = 3,
		FixedToHead = 4,
		NewStandard = 5,
		WristView = 6,
		PositionLocked = 7,
		UIManagerManaged = 8
	},
	OnPanelClosed = CreateFunction("BindableEvent")({ Name = "OnPanelClosed" }),
	GetHeadLookXZ = function(p1): CFrame
		-- upvalues: VRService (copy)
		local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
		local LookVector = UserCFrame.lookVector
		local _CFrame = CFrame.Angles(0, math.atan2(-LookVector.Z, LookVector.X) - math.pi / 2, 0)
		
		if p1 then
			_CFrame += UserCFrame.p
		end
		return _CFrame
	end,
	FindContainerOf = function(Descendant)
		-- upvalues: NewResults (copy)
		for _, NewResult in pairs(NewResults) do
			if NewResult.gui and NewResult.gui:IsAncestorOf(Descendant) then
				return NewResult
			end
			for _, Subpanel in pairs(NewResult.subpanels) do
				if Subpanel.gui and Subpanel.gui:IsAncestorOf(Descendant) then
					return NewResult
				end
			end
		end
		return nil
	end,
	SetModalPanel = function(ModalPanel2)
		-- upvalues: ModalPanel (ref), ModalPanel1 (ref)
		if ModalPanel == ModalPanel2 then return end
		if ModalPanel then
			ModalPanel:OnModalChanged(false)
		end
		if ModalPanel2 then
			ModalPanel2:OnModalChanged(true)
		end
		ModalPanel1 = ModalPanel
		ModalPanel = ModalPanel2
	end,
	RaycastOntoPanel = function(Part, Frame: Frame, Frame1: Frame, p1)
		-- upvalues: VRUtilModule (copy)
		local Size = Part.Size
		local Z = Size.Z
		local X: number = Size.X
		local Y = Size.Y
		local RenderCFrame = Part:GetRenderCFrame()
		local LookVector = RenderCFrame.lookVector
		local RayPlaneIntersectionResult = VRUtilModule.RayPlaneIntersection(p1, LookVector, RenderCFrame.p + LookVector * Z * 0.5)
		
		if RayPlaneIntersectionResult then
			local X1 = Frame.AbsoluteSize.X
			local Y1 = Frame.AbsoluteSize.Y
			local NewVector = RenderCFrame:pointToObjectSpace(RayPlaneIntersectionResult) * Vector3.new(-1, 1, 1) + Vector3.new(X / 2, -Y / 2, 0)
			local _Vector2 = Vector2.new(NewVector.X / X * X1, NewVector.Y / Y * -Y1)
			local X2 = _Vector2.X
			local Y2 = _Vector2.Y
			local X21 = Frame1.AbsolutePosition.X
			local Y21 = Frame1.AbsolutePosition.Y
			local X3 = Frame1.AbsoluteSize.X
			local Y3 = Frame1.AbsoluteSize.Y
			
			return RayPlaneIntersectionResult, NewVector, _Vector2, Frame.Enabled and X21 <= X2 and X2 <= X21 + X3 and Y21 <= Y2 and Y2 <= Y21 + Y3 or false
		else
			return nil, nil, nil, false
		end
	end
}
local Module1 = {}
Module1.__index = Module1

function Module1.new(Name)
	-- upvalues: Module (copy), NewResults (copy), Module1 (copy)
	local Data = {
		name = Name,
		part = false,
		gui = false,
		width = 1,
		height = 1,
		isVisible = false,
		isEnabled = false,
		panelType = Module.Type.None,
		pixelScale = 1,
		showCursor = true,
		canFade = true,
		shouldFindLookAtGuiElement = false,
		ignoreModal = false,
		needsPositionUpdate = false,
		alwaysUpdatePosition = false,
		linkedTo = false,
		subpanels = {},
		transparency = 0,
		forceShowUntilLookedAt = false,
		forceShowUntilTick = 0,
		isLookedAt = false,
		isWristHeldUp = false,
		isOffscreen = true,
		lookAtPixel = Vector2.new(-1, -1),
		cursorPos = Vector2.new(-1, -1),
		lookAtDistance = math.huge,
		lookAtGuiElement = false,
		isClosest = true,
		localCF = CFrame.new(),
		originCF = CFrame.new(),
		angleFromHorizon = false,
		angleFromForward = false,
		distance = 0,
		lerpTime = 0,
		lerpInitialCF = nil,
		lerpScaleSize = Vector2.new(0, 0),
		lerpInitialSize = Vector2.new(0, 0),
		FollowView = true,
		LastFollowCF = nil,
		LastCameraPos = Vector3.new(0, 0, 0),
		wristTargetPosition = Vector3.new()
	}
	
	if NewResults[Name] then
		error("A panel by the name of " .. Name .. " already exists.")
	end
	NewResults[Name] = Data
	
	return (setmetatable(Data, Module1))
end

function Module1:GetPart()
	-- upvalues: CreateFunction (copy), Parent1 (copy)
	if not self.part then
		self.part = CreateFunction("Part")({
			Transparency = 1,
			CanCollide = false,
			CanTouch = false,
			Anchored = true,
			Size = Vector3.new(1, 1, 0.20000000298023224),
			Name = self.name,
			Parent = Parent1
		})
	end
	return self.part
end

function Module1:GetGUI()
	-- upvalues: CreateFunction (copy), CoreGui (copy)
	if not self.gui then
		self.gui = CreateFunction("SurfaceGui")({
			Archivable = false,
			Active = true,
			ToolPunchThroughDistance = 1000,
			AlwaysOnTop = true,
			Parent = CoreGui,
			Name = self.name,
			Adornee = self:GetPart(),
			CanvasSize = self.CanvasSize or Vector2.new(1000, 1000),
			Enabled = self.isEnabled
		})
	end
	return self.gui
end

function Module1:FindHoveredGuiElement(Frames)
	local X = self.lookAtPixel.X
	local Y = self.lookAtPixel.Y
	
	for i, Frame in pairs(Frames) do
		local AbsolutePosition = Frame.AbsolutePosition
		local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize
		
		if AbsolutePosition.X <= X and X <= NewAbsolutePosition.X and AbsolutePosition.Y <= Y and Y <= NewAbsolutePosition.Y then
			return Frame, i
		end
	end
end

function Module1:SetPartCFrame(ScaledLocalCF)
	-- upvalues: v1 (copy)
	self:GetPart().CFrame = ScaledLocalCF * v1
end

function Module1:SetEnabled(IsEnabled)
	-- upvalues: Parent1 (copy)
	if self.isEnabled == IsEnabled then return end
	self.isEnabled = IsEnabled
	
	if IsEnabled then
		self:GetPart().Parent = Parent1
		self:GetGUI().Enabled = true
		
		for _, Subpanel in pairs(self.subpanels) do
			Subpanel:SetEnabled(Subpanel:GetEnabled())
		end
	else
		self:GetPart().Parent = nil
		self:GetGUI().Enabled = false
		
		for _, Subpanel1 in pairs(self.subpanels) do
			Subpanel1:SetEnabled(Subpanel1:GetEnabled())
		end
	end
	self:OnEnabled(IsEnabled)
end

function Module1:StartLerp(p1)
	-- upvalues: Module (copy)
	if self.panelType ~= Module.Type.UIManagerManaged then
		self.lerpInitialCF = self:GetPart().CFrame * CFrame.new(0, -1.5, 0)
		self.lerpTime = 1
		self.lerpInitialSize = Vector2.new(self.width, self.height)
		self.lerpScaleSize = p1 and p1 or Vector2.new(0, 0)
	end
end

function Module1:EvaluatePositioning(p1, Scale, p2, Scale1: number)
	-- upvalues: Module (copy), _CFrame (copy), VRService (copy), _CFrame1 (copy), VRUtilModule (copy)
	if self.panelType == Module.Type.UIManagerManaged then return end
	if self.panelType == Module.Type.Fixed then
		self:SetPartCFrame(p1 * (self.localCF - self.localCF.p + self.localCF.p * workspace.CurrentCamera.HeadScale))
	elseif self.panelType == Module.Type.HorizontalFollow then
		self:SetPartCFrame(p1 * (CFrame.new(p2.p, p2.p + p2.lookVector * Vector3.new(1, 0, 1)) * self.angleFromForward * self.angleFromHorizon * CFrame.new(0, 0, workspace.CurrentCamera.HeadScale * -self.distance)))
	elseif self.panelType == Module.Type.FixedToHead then
		self:SetPartCFrame(Scale * (self.localCF - self.localCF.p + self.localCF.p * workspace.CurrentCamera.HeadScale))
	elseif self.panelType == Module.Type.Standard then
		if self.needsPositionUpdate or self.alwaysUpdatePosition then
			self.needsPositionUpdate = false
			self.originCF = Module.GetHeadLookXZ(true) * CFrame.new(_CFrame.Position * workspace.CurrentCamera.HeadScale)
		end
		self:SetPartCFrame(p1 * self.originCF * self.localCF)
	elseif self.panelType == Module.Type.NewStandard then
		if self.needsPositionUpdate or self.alwaysUpdatePosition then
			self.needsPositionUpdate = false
			self.originCF = VRService:GetUserCFrame(Enum.UserCFrame.Head) * CFrame.new(_CFrame1.Position * workspace.CurrentCamera.HeadScale)
		end
		self:SetPartCFrame(p1 * self.originCF * self.localCF)
	elseif self.panelType == Module.Type.WristView then
		if VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
			if self.needsPositionUpdate or self.alwaysUpdatePosition then
				self.needsPositionUpdate = false
				self.originCF = CFrame.new(VRService:GetUserCFrame(Enum.UserCFrame.LeftHand).Position * workspace.CurrentCamera.HeadScale)
			end
			local ScaledUserCFrame = p1 * VRService:GetUserCFrame(Enum.UserCFrame.Head)
			local Position = (p1 * self.originCF).Position
			
			if self.distance > 0 then
				local _Vector3 = Vector3.new(Position.x, ScaledUserCFrame.Position.y - 0.33, Position.z)
				Position = ScaledUserCFrame.Position + (_Vector3 - ScaledUserCFrame.Position).Unit * math.clamp((_Vector3 - ScaledUserCFrame.Position).Magnitude, self.distance - 0.5, self.distance + 0.5)
			end
			local _CFrame2 = CFrame.new(Position, (Vector3.new(ScaledUserCFrame.Position.x, Position.y, ScaledUserCFrame.Position.z)))
			self:GetPart().CFrame = _CFrame2
		else
			self:SetPartCFrame(p1 * (self.localCF - self.localCF.p + self.localCF.p * workspace.CurrentCamera.HeadScale))
		end
	elseif self.panelType == Module.Type.PositionLocked then
		local UserCFrameWorldSpace = VRUtilModule.GetUserCFrameWorldSpace(Enum.UserCFrame.Head)
		
		if not self.LastFollowCF then
			self.LastFollowCF = UserCFrameWorldSpace
		end
		if (self.LastCameraPos - p1.Position).Magnitude > 0.1 then
			self.LastFollowCF = UserCFrameWorldSpace
		end
		self.LastCameraPos = p1.Position
		
		if self.LastFollowCF.LookVector:Dot(UserCFrameWorldSpace.LookVector) < 0.85 then
			self.FollowView = true
		elseif self.LastFollowCF.LookVector:Dot(UserCFrameWorldSpace.LookVector) > 0.99 then
			self.FollowView = false
		end
		if self.FollowView then
			self.LastFollowCF = self.LastFollowCF:Lerp(UserCFrameWorldSpace, 0.1)
		end
		local NewPosition = UserCFrameWorldSpace.Position + self.LastFollowCF.LookVector * (self.distance * workspace.CurrentCamera.HeadScale + 0.1)
		local _Vector3 = Vector3.new(NewPosition.X, UserCFrameWorldSpace.Position.Y - 0.5 * workspace.CurrentCamera.HeadScale, NewPosition.Z)
		local _CFrame3 = CFrame.new(_Vector3, (Vector3.new(UserCFrameWorldSpace.Position.x, _Vector3.y, UserCFrameWorldSpace.Position.z)))
		self:GetPart().CFrame = _CFrame3
	end
	if self.lerpInitialCF and self.lerpTime > 0 then
		local _CFrame4 = self:GetPart().CFrame
		self.lerpTime -= Scale1 * 4
		local ClampedLerpTime = math.clamp(1 - self.lerpTime, 0, 1)
		local Interpolated = self.lerpInitialCF:Lerp(_CFrame4, ClampedLerpTime)
		self:GetPart().CFrame = Interpolated
		
		if self.lerpScaleSize.x > 0 or self.lerpScaleSize.y > 0 then
			local Interpolated1 = self.lerpInitialSize:Lerp(self.lerpScaleSize, ClampedLerpTime)
			self:ResizeStuds(Interpolated1.x, Interpolated1.y, self.pixelsPerStud)
		end
	end
end

function Module1:SetLookedAt(p1)
	if not self.isLookedAt and p1 then
		self.isLookedAt = true
		self:OnMouseEnter(self.lookAtPixel.X, self.lookAtPixel.Y)
		
		if self.forceShowUntilLookedAt then
			self.forceShowUntilLookedAt = false
		end
	elseif self.isLookedAt and not p1 then
		self.isLookedAt = false
		self:OnMouseLeave(self.lookAtPixel.X, self.lookAtPixel.Y)
	end
end

function Module1:EvaluateGaze(Scale, p1, _, _, p2)
	-- upvalues: _Vector2 (copy), Module (copy), CursorPos (ref), v2 (ref), VRService (copy), LookAtDistance (ref)
	self.isClosest = false
	self.lookAtPixel = _Vector2
	self.lookAtDistance = math.huge
	local v3 = nil
	local DepthOffset = 0
	
	for _, Subpanel in pairs(self.subpanels) do
		if Subpanel.part and Subpanel.guiElement then
			local RaycastOntoPanelResult, _, RaycastOntoPanelResult3, RaycastOntoPanelResult4 = Module.RaycastOntoPanel(Subpanel.part, Subpanel.gui, Subpanel.guiElement, p2)
			
			if RaycastOntoPanelResult then
				Subpanel.lookAtPixel = RaycastOntoPanelResult3
				Subpanel.cursorPos = RaycastOntoPanelResult3
				
				if RaycastOntoPanelResult4 and DepthOffset < Subpanel.depthOffset then
					v3 = Subpanel
					DepthOffset = Subpanel.depthOffset
				end
			end
		end
	end
	if v3 and v3.depthOffset > 0 then
		CursorPos = v3.cursorPos
		v2 = v3
		
		for _, Subpanel in pairs(self.subpanels) do
			if Subpanel ~= v3 then
				Subpanel:SetLookedAt(false)
			end
		end
		v3:SetLookedAt(true)
	end
	if self.panelType == Module.Type.WristView then
		self.isWristHeldUp = false
		local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.LeftHand)
		local ScaledScale = Scale * CFrame.new(UserCFrame.Position * workspace.CurrentCamera.HeadScale)
		
		if self.distance == 0 then
			local ScaledScale1 = Scale * VRService:GetUserCFrame(Enum.UserCFrame.Head)
			local Position = ScaledScale.Position
			local _Vector3 = Vector3.new(Position.x, ScaledScale1.Position.y - 0.33, Position.z)
			self.isWristHeldUp = (ScaledScale1.Position + (_Vector3 - ScaledScale1.Position).Unit * math.clamp((_Vector3 - ScaledScale1.Position).Magnitude, 0.5, 1) - ScaledScale.Position).Magnitude < 0.25
		else
			local UserCFrame1 = VRService:GetUserCFrame(Enum.UserCFrame.RightHand)
			local DotProduct = UserCFrame1.LookVector:Dot(UserCFrame.Position - UserCFrame1.Position)
			
			if (UserCFrame.Position - (UserCFrame1.Position + UserCFrame1.LookVector * DotProduct)).Magnitude < 0.5 then
				self.isWristHeldUp = true
			end
		end
	end
	local Gui = self:GetGUI()
	local RaycastOntoPanelResult1, _, RaycastOntoPanelResult3_1, RaycastOntoPanelResult4_1 = Module.RaycastOntoPanel(self:GetPart(), Gui, Gui, p2)
	
	if RaycastOntoPanelResult1 then
		self.isOffscreen = false
		self.lookAtPixel = RaycastOntoPanelResult3_1
		self.cursorPos = RaycastOntoPanelResult3_1
		self:SetLookedAt(RaycastOntoPanelResult4_1)
		self.lookAtDistance = (RaycastOntoPanelResult1 - p1.p).magnitude
		
		if self.isLookedAt and self.lookAtDistance < LookAtDistance and self.showCursor then
			LookAtDistance = self.lookAtDistance
			v2 = self
			
			if not v3 then
				CursorPos = self.cursorPos
			end
		end
	else
		self.isOffscreen = true
		
		if self.lookedAt then
			self.lookedAt = false
			self:OnMouseLeave(self.lookAtPixel.X, self.lookAtPixel.Y)
		end
	end
end

function Module1:EvaluateTransparency()
	-- upvalues: Module (copy)
	if self.panelType == Module.Type.UIManagerManaged then
		self.transparency = 1
		
		return
	end
	if self.forceShowUntilLookedAt or not self.canFade or tick() < self.forceShowUntilTick then
		self.transparency = 0
		
		return
	end
	if self.isLookedAt then
		self.transparency = 0
		
		return
	end
	if self.isOffscreen then
		self.transparency = 1
	else
		self.transparency = self:CalculateTransparency()
	end
end

function Module1:Update(p3, p4, p5, p6, p7, p8)
	-- upvalues: ModalPanel (ref)
	if (self.forceShowUntilLookedAt or tick() < self.forceShowUntilTick) and not self.part then
		self:GetPart()
		self:GetGUI()
	end
	if not self.part then return end
	local IsModalPanelMatch = ModalPanel == self
	
	if not IsModalPanelMatch and self.linkedTo and self.linkedTo == ModalPanel then
		IsModalPanelMatch = true
	end
	if ModalPanel and not IsModalPanelMatch then
		self:SetEnabled(false)
		
		return
	end
	self:PreUpdate(p3, p4, p5, p6, p8)
	
	if self.isVisible then
		self:EvaluatePositioning(p3, p4, p5, p8)
		
		for _, Subpanel in pairs(self.subpanels) do
			Subpanel:Update()
		end
		self:EvaluateGaze(p3, p4, p5, p6, p7)
		self:EvaluateTransparency(p3, p4)
	elseif self.alwaysUpdatePosition then
		self:EvaluatePositioning(p3, p4, p5, p8)
	end
end

function Module1:PreUpdate(_, _, _, _, _) end

function Module1:OnUpdate(_) end

function Module1:OnMouseEnter(_, _) end

function Module1:OnMouseLeave(_, _) end

function Module1:OnEnabled(_) end

function Module1:OnModalChanged(_) end

function Module1:OnVisibilityChanged(_) end

function Module1:CalculateTransparency(): number
	if not self.canFade then
		return 0
	end
	local X: number = self.gui.AbsoluteSize.X
	local Y: number = self.gui.AbsoluteSize.Y
	local X1: number = self.lookAtPixel.X
	local Y1: number = self.lookAtPixel.Y
	local Negated = X1 < 0 and -X1 or X1 - X
	local Negated1 = Y1 < 0 and -Y1 or Y1 - Y
	
	if X1 > 0 and X1 < X then
		Negated = 0
	end
	if Y1 > 0 and Y1 < Y then
		Negated1 = 0
	end
	return (math.max(0, (math.min(1, (math.sqrt(Negated ^ 2 + Negated1 ^ 2) - 10) / 20))))
end

function Module1:ResizeStuds(Width, Height, PixelsPerStud)
	-- upvalues: Module (copy)
	if self.panelType == Module.Type.UIManagerManaged then return end
	local PixelsPerStud1 = PixelsPerStud or 64
	self.width = Width
	self.height = Height
	self.pixelScale = PixelsPerStud1 / 64
	local Part = self:GetPart()
	Part.Size = Vector3.new(self.width * workspace.CurrentCamera.HeadScale, self.height * workspace.CurrentCamera.HeadScale, 0.2)
	local Gui = self:GetGUI()
	Gui.CanvasSize = Vector2.new(PixelsPerStud1 * self.width, PixelsPerStud1 * self.height)
	
	for _, Subpanel in pairs(self.subpanels) do
		if Subpanel.part then
			Subpanel.part.Size = Part.Size
		end
		if Subpanel.gui then
			Subpanel.gui.CanvasSize = Gui.CanvasSize
		end
	end
end

function Module1:ResizePixels(p9, p10, p11)
	local p12 = p11 or 64
	self:ResizeStuds(p9 / p12, p10 / p12, p12)
end

function Module1:OnHeadScaleChanged()
	self:ResizeStuds(self.width, self.height, self.pixelScale * 64)
end

function Module1:SetType(PanelType, p9)
	-- upvalues: Module (copy)
	self.panelType = PanelType
	self.localCF = CFrame.new()
	self.angleFromHorizon = false
	self.angleFromForward = false
	self.distance = 0
	
	if not p9 then
		p9 = {}
	end
	if PanelType == Module.Type.None then return end
	if PanelType == Module.Type.Standard then
		self.localCF = p9.CFrame or CFrame.new()
		
		return
	end
	if PanelType == Module.Type.Fixed then
		self.localCF = p9.CFrame or CFrame.new()
		
		return
	end
	if PanelType == Module.Type.HorizontalFollow then
		self.angleFromHorizon = CFrame.Angles(p9.angleFromHorizon or 0, 0, 0)
		self.angleFromForward = CFrame.Angles(0, p9.angleFromForward or 0, 0)
		self.distance = p9.distance or 5
		
		return
	end
	if PanelType == Module.Type.FixedToHead then
		self.localCF = p9.CFrame or CFrame.new()
		
		return
	end
	if PanelType == Module.Type.NewStandard then
		self.localCF = p9.CFrame or CFrame.new()
		
		return
	end
	if PanelType == Module.Type.WristView then
		self.localCF = p9.CFrame or CFrame.new()
		self.distance = 0
		
		return
	end
	if PanelType == Module.Type.PositionLocked then
		self.localCF = p9.CFrame or CFrame.new()
		
		return
	end
	if PanelType == Module.Type.UIManagerManaged then
		self.part = p9.uiManagerPanelPart
	else
		error("Invalid Panel type")
	end
end

function Module1:IsUIManagerManagedType(): boolean
	-- upvalues: Module (copy)
	return self.panelType == Module.Type.UIManagerManaged
end

function Module1:IsPositionLockedType(): boolean
	-- upvalues: Module (copy)
	return self.panelType == Module.Type.PositionLocked
end

function Module1:SetVisible(IsVisible, p9)
	-- upvalues: Module (copy), VRService (copy), _CFrame1 (copy), ModalPanel (ref), ModalPanel1 (ref)
	if IsVisible ~= self.isVisible then
		self:OnVisibilityChanged(IsVisible)
		
		if IsVisible then
			self.needsPositionUpdate = true
			
			if self.panelType == Module.Type.WristView then
				self.originCF = VRService:GetUserCFrame(Enum.UserCFrame.Head) * _CFrame1
			end
		else
			Module.OnPanelClosed:Fire(self.name)
		end
	end
	self.isVisible = IsVisible
	self:SetEnabled(IsVisible)
	
	if IsVisible and p9 then
		Module.SetModalPanel(self)
	end
	if not IsVisible and ModalPanel == self then
		if p9 then
			Module.SetModalPanel(ModalPanel1)
		else
			Module.SetModalPanel(nil)
			
			if ModalPanel1 == self then
				ModalPanel1 = nil
			end
		end
	end
	if not IsVisible and self.forceShowUntilLookedAt then
		self.forceShowUntilLookedAt = false
	end
end

function Module1:IsVisible()
	return self.isVisible
end

function Module1:LinkTo(LinkedTo)
	-- upvalues: Module (copy)
	if type(LinkedTo) == "string" then
		self.linkedTo = Module.Get(LinkedTo)
	else
		self.linkedTo = LinkedTo
	end
end

function Module1:ForceShowUntilLookedAt(p9)
	self:GetPart()
	self:GetGUI()
	self:SetVisible(true, p9)
	self:RequestPositionUpdate()
	self.forceShowUntilLookedAt = true
end

function Module1:ForceShowForSeconds(p9)
	self:GetPart()
	self:GetGUI()
	self:SetVisible(true)
	
	if self.forceShowUntilTick < tick() then
		self:RequestPositionUpdate()
	end
	self.forceShowUntilTick = tick() + p9
end

function Module1:SetCanFade(CanFade)
	self.canFade = CanFade
end

function Module1:RequestPositionUpdate()
	self.needsPositionUpdate = true
end

function Module1:ForcePositionUpdate(AlwaysUpdatePosition)
	self.alwaysUpdatePosition = AlwaysUpdatePosition
end

function Module1:GetGuiPositionInPanelSpace(p9): Vector3
	local AbsoluteSize: number = self.gui.AbsoluteSize
	local ScaledAbsoluteSize = (p9 - AbsoluteSize / 2) / AbsoluteSize * Vector2.new(self.part.Size.X, self.part.Size.Y)
	
	return (Vector3.new(ScaledAbsoluteSize.X, ScaledAbsoluteSize.Y, 0.1))
end

function Module1.GetCFrameInCameraSpace(p9)
	-- upvalues: Module (copy)
	return if p9.panelType == Module.Type.Standard or p9.panelType == Module.Type.NewStandard then p9.originCF * p9.localCF else p9.localCF or CFrame.new()
end

local Module2 = {}
Module2.__index = Module2

function Module2.new(ParentPanel, GuiElement)
	-- upvalues: Module2 (copy)
	local Data = {
		parentPanel = ParentPanel,
		guiElement = GuiElement,
		lastParent = GuiElement.Parent,
		ancestryConn = nil,
		changedConn = nil,
		lookAtPixel = Vector2.new(-1, -1),
		cursorPos = Vector2.new(-1, -1),
		lookedAt = false,
		isEnabled = true,
		part = nil,
		gui = nil,
		guiSurrogate = nil,
		depthOffset = 0
	}
	setmetatable(Data, Module2)
	Data:GetGUI()
	Data:UpdateSurrogate()
	Data:WatchParent(Data.lastParent)
	GuiElement.Parent = Data.guiSurrogate
	
	local function ancestryCallback(_, NewParent)
		-- upvalues: Data (copy), GuiElement (copy), ancestryCallback (copy)
		Data:GetGUI().Enabled = Data.parentPanel:GetGUI():IsAncestorOf(Data.lastParent)
		
		if Data:GetGUI().Enabled then
			Data:GetPart().Parent = workspace.CurrentCamera
		else
			Data:GetPart().Parent = nil
		end
		if NewParent == GuiElement then
			Data.ancestryConn:disconnect()
			Data.lastParent = GuiElement.Parent
			GuiElement.Parent = Data.guiSurrogate
			Data:WatchParent(Data.lastParent)
			Data.ancestryConn = GuiElement.AncestryChanged:connect(ancestryCallback)
		end
	end
	
	Data.ancestryConn = GuiElement.AncestryChanged:connect(ancestryCallback)
	
	return Data
end

function Module2:Cleanup()
	self.guiElement.Parent = self.lastParent
	
	if self.part then
		self.part:Destroy()
		self.part = nil
	end
	spawn(function()
		-- upvalues: self (copy)
		wait()
		
		if self.gui then
			self.gui:Destroy()
			self.gui = nil
		end
	end)
	
	if self.ancestryConn then
		self.ancestryConn:disconnect()
		self.ancestryConn = nil
	end
	if self.changedConn then
		self.changedConn:disconnect()
		self.changedConn = nil
	end
	self.lastParent = nil
	self.parentPanel = nil
	self.guiElement = nil
	self.guiSurrogate = nil
end

function Module2:OnMouseEnter(_, _) end

function Module2:OnMouseLeave(_, _) end

function Module2:SetLookedAt(LookedAt)
	if LookedAt and not self.lookedAt then
		self:OnMouseEnter(self.lookAtPixel.X, self.lookAtPixel.Y)
	elseif not LookedAt and self.lookedAt then
		self:OnMouseLeave(self.lookAtPixel.X, self.lookAtPixel.Y)
	end
	self.lookedAt = LookedAt
end

function Module2:WatchParent(LastParent)
	if self.changedConn then
		self.changedConn:disconnect()
	end
	self.changedConn = LastParent.Changed:connect(function(p9)
		-- upvalues: self (copy)
		if p9 == "AbsolutePosition" or p9 == "AbsoluteSize" or p9 == "Parent" then
			self:UpdateSurrogate()
		end
	end)
end

function Module2:UpdateSurrogate()
	local LastParent = self.lastParent
	self.guiSurrogate.Position = UDim2.new(0, LastParent.AbsolutePosition.X, 0, LastParent.AbsolutePosition.Y)
	self.guiSurrogate.Size = UDim2.new(0, LastParent.AbsoluteSize.X, 0, LastParent.AbsoluteSize.Y)
end

function Module2:GetPart()
	-- upvalues: Parent1 (copy)
	if self.part then
		return self.part
	else
		self.part = self.parentPanel:GetPart():Clone()
		self.part.Parent = Parent1
		
		return self.part
	end
end

function Module2:GetGUI()
	-- upvalues: CreateFunction (copy), CoreGui (copy)
	if self.gui then
		return self.gui
	else
		self.gui = CreateFunction("SurfaceGui")({
			Active = true,
			ToolPunchThroughDistance = 1000,
			AlwaysOnTop = true,
			Parent = CoreGui,
			Adornee = self:GetPart(),
			CanvasSize = self.parentPanel:GetGUI().CanvasSize,
			Enabled = self.parentPanel.isEnabled
		})
		self.guiSurrogate = CreateFunction("Frame")({
			Active = false,
			BackgroundTransparency = 1,
			Parent = self.gui,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0)
		})
		
		return self.gui
	end
end

function Module2:SetDepthOffset(DepthOffset)
	self.depthOffset = DepthOffset
end

function Module2:Update()
	local Part = self:GetPart()
	local Part1 = self.parentPanel:GetPart()
	
	if Part and Part1 then
		Part.CFrame = Part1.CFrame * CFrame.new(0, 0, -self.depthOffset)
	end
end

function Module2:SetEnabled(IsEnabled)
	-- upvalues: Parent1 (copy)
	self.isEnabled = IsEnabled
	
	if IsEnabled and self.parentPanel.isEnabled then
		self:GetPart().Parent = Parent1
		self:GetGUI().Enabled = true
	else
		self:GetPart().Parent = nil
		self:GetGUI().Enabled = false
	end
end

function Module2:GetEnabled()
	return self.isEnabled
end

function Module2:GetPixelScale()
	return self.parentPanel:GetPixelScale()
end

function Module1:GetPixelScale()
	return self.pixelScale
end

function Module1:AddSubpanel(GuiElement)
	-- upvalues: Module2 (copy)
	local NewModule = Module2.new(self, GuiElement)
	self.subpanels[GuiElement] = NewModule
	
	return NewModule
end

function Module1:RemoveSubpanel(p9)
	local Subpanel = self.subpanels[p9]
	
	if Subpanel then
		Subpanel:Cleanup()
	end
	self.subpanels[p9] = nil
end

function Module1:SetSubpanelDepth(p9, DepthOffset)
	local Subpanel = self.subpanels[p9]
	
	if DepthOffset == 0 then
		if Subpanel then
			self:RemoveSubpanel(p9)
		end
		return nil
	else
		if not Subpanel then
			Subpanel = self:AddSubpanel(p9)
		end
		Subpanel:SetDepthOffset(DepthOffset)
		
		return Subpanel
	end
end

function Module.Get(LinkedTo)
	-- upvalues: NewResults (copy), Module1 (copy)
	local NewResult = NewResults[LinkedTo]
	
	if not NewResults[LinkedTo] then
		NewResults[LinkedTo] = Module1.new(LinkedTo)
		NewResult = NewResults[LinkedTo]
	end
	return NewResult
end

local CurrentTime = tick()

local function onRenderStep()
	-- upvalues: VRService (copy), CurrentTime (ref), v2 (ref), LookAtDistance (ref), NewResults (copy), ModalPanel (ref), CursorPos (ref), Frame (copy)
	if not VRService.VREnabled then return end
	local CurrentTime1 = tick()
	local CurrentTimeDelta = CurrentTime1 - CurrentTime
	CurrentTime = CurrentTime1
	v2 = nil
	LookAtDistance = math.huge
	local CurrentCamera = workspace.CurrentCamera
	local CurrentCameraCFrame = CurrentCamera.CFrame
	local RenderCFrame = CurrentCamera:GetRenderCFrame()
	local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
	local _Ray = Ray.new(RenderCFrame.p, RenderCFrame.lookVector)
	local ScaledCurrentCameraCFrame = CurrentCameraCFrame * VRService:GetUserCFrame(VRService.GuiInputUserCFrame)
	local _Ray1 = Ray.new(ScaledCurrentCameraCFrame.p, ScaledCurrentCameraCFrame.lookVector)
	
	for _, NewResult in pairs(NewResults) do
		NewResult:Update(CurrentCameraCFrame, RenderCFrame, UserCFrame, _Ray, _Ray1, CurrentTimeDelta)
	end
	local T = {}
	
	for _, NewResult1 in pairs(NewResults) do
		if not T[NewResult1] and NewResult1.linkedTo and NewResult1.isVisible and NewResult1.linkedTo.isVisible then
			T[NewResult1] = true
			T[NewResult1.linkedTo] = true
			local Smallest = math.min(NewResult1.transparency, NewResult1.linkedTo.transparency)
			NewResult1.transparency = Smallest
			NewResult1.linkedTo.transparency = Smallest
		end
	end
	for _, NewResult2 in pairs(NewResults) do
		if NewResult2.part and NewResult2.gui then
			local IsModalPanelMatch = ModalPanel == NewResult2
			
			if not IsModalPanelMatch and NewResult2.linkedTo and NewResult2.linkedTo == ModalPanel then
				IsModalPanelMatch = true
			end
			NewResult2:SetEnabled(if IsModalPanelMatch or not ModalPanel then if NewResult2.transparency >= 1 then if NewResult2.forceShowUntilLookedAt then not NewResult2.canFade and NewResult2.isVisible or true else not NewResult2.canFade and NewResult2.isVisible elseif NewResult2.forceShowUntilLookedAt then not NewResult2.canFade and NewResult2.isVisible or true else not NewResult2.canFade and NewResult2.isVisible or NewResult2.isVisible elseif NewResult2.transparency >= 1 then if NewResult2.forceShowUntilLookedAt then not NewResult2.canFade and NewResult2.isVisible or true else not NewResult2.canFade and NewResult2.isVisible elseif NewResult2.forceShowUntilLookedAt then not NewResult2.canFade and NewResult2.isVisible or true else not NewResult2.canFade and NewResult2.isVisible)
		end
		NewResult2:OnUpdate(CurrentTimeDelta)
	end
	if v2 then
		local X = CursorPos.X
		local Y = CursorPos.Y
		local PixelScale: number = v2:GetPixelScale()
		Frame.Size = UDim2.new(0, 3 * PixelScale, 0, 3 * PixelScale)
		Frame.Position = UDim2.new(0, X - Frame.AbsoluteSize.x * 0.5, 0, Y - Frame.AbsoluteSize.y * 0.5)
	else
		Frame.Parent = nil
	end
end

local Flag = true

local function putFoldersIn(Parent11) --[[ Line: 1212 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Parent1 (copy), CoreEffectFolder (copy)
	Parent1.Parent = Parent11
	CoreEffectFolder.Parent = Parent11
end

local Connection = nil

local function onHeadScaleChanged() --[[ Line: 1218 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewResults (copy)
	for _, NewResult in pairs(NewResults) do
		NewResult:OnHeadScaleChanged()
	end
end

local Connection1 = nil

local function onCameraCFrameChanged()
	-- upvalues: VRService (copy), NewResults (copy)
	local CurrentCamera = workspace.CurrentCamera
	local CurrentCameraCFrame = CurrentCamera.CFrame
	local RenderCFrame = CurrentCamera:GetRenderCFrame()
	local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
	local _Ray = Ray.new(RenderCFrame.p, RenderCFrame.lookVector)
	local ScaledCurrentCameraCFrame = CurrentCameraCFrame * VRService:GetUserCFrame(VRService.GuiInputUserCFrame)
	local _Ray1 = Ray.new(ScaledCurrentCameraCFrame.p, ScaledCurrentCameraCFrame.lookVector)
	
	for _, NewResult in pairs(NewResults) do
		NewResult:Update(CurrentCameraCFrame, RenderCFrame, UserCFrame, _Ray, _Ray1, 0)
	end
end

local function onCurrentCameraChanged()
	-- upvalues: NewResults (copy), Connection (ref), onHeadScaleChanged (copy), Connection1 (ref), onCameraCFrameChanged (copy), VRService (copy), Flag (ref), Parent1 (copy), CoreEffectFolder (copy), putFoldersIn (copy)
	onHeadScaleChanged()
	if Connection then
		Connection:disconnect()
	end
	Connection = workspace.CurrentCamera:GetPropertyChangedSignal("HeadScale"):Connect(onHeadScaleChanged)
	
	if Connection1 then
		Connection1:disconnect()
	end
	Connection1 = workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(onCameraCFrameChanged)
	
	if VRService.VREnabled and Flag then
		local CurrentCamera = workspace.CurrentCamera
		putFoldersIn(CurrentCamera)
	end
end

local Connection2 = nil
local Flag1 = false

local function onVREnabledChanged()
	-- upvalues: VRService (copy), Flag (ref), onCurrentCameraChanged (copy), Connection2 (ref), Parent1 (copy), CoreEffectFolder (copy), Flag1 (ref), RunService (copy), Text (copy), onRenderStep (copy), putFoldersIn (copy)
	if VRService.VREnabled then
		while not Flag do
			wait()
		end
		if workspace.CurrentCamera then
			onCurrentCameraChanged()
		end
		Connection2 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(onCurrentCameraChanged)
		local CurrentCamera = workspace.CurrentCamera
		putFoldersIn(CurrentCamera)
		
		if not Flag1 then
			RunService:BindToRenderStep(Text, Enum.RenderPriority.Last.Value, onRenderStep)
			Flag1 = true
		end
	else
		if Connection2 then
			Connection2:disconnect()
			Connection2 = nil
		end
		putFoldersIn(nil)
		
		if Flag1 then
			RunService:UnbindFromRenderStep(Text)
			Flag1 = false
		end
	end
end

VRService:GetPropertyChangedSignal("VREnabled"):connect(onVREnabledChanged)
spawn(onVREnabledChanged)
coroutine.wrap(function()
	-- upvalues: Flag (ref)
	while true do
		if not workspace.CurrentCamera then
			wait()
			continue
		end
		if workspace.CurrentCamera.CameraSubject ~= nil or workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then break end
		workspace.CurrentCamera.Changed:Wait()
	end
	Flag = true
end)()

return Module