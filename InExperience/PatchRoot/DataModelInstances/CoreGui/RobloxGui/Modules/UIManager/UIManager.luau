-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.4ms ]]

local VRService = game:GetService("VRService")
local RunService = game:GetService("RunService")
local VRHub = require(game:GetService("CorePackages").Workspace.Packages.VrCommon).VRHub
local Parent = script.Parent
local ConstantsModule = require(Parent.Constants)
local UtilsModule = require(Parent.Utils)
local PanelType = ConstantsModule.PanelType
local SpatialUIType = ConstantsModule.SpatialUIType
local CreateCompatPanelModule = require(script.Parent.createCompatPanel)
local CreateUIGroupDragBarModule = require(script.Parent.createUIGroupDragBar)
local _ = require(Parent.DragBar)
local Players = game:GetService("Players")
local FIntUIResetDelayInSec = game:DefineFastInt("FIntUIResetDelayInSec", 3)
local _CFrame = CFrame.Angles(-0.3141592653589793, 0.17453292519943295, 0)
local _Vector2 = Vector2.new(2.666666666666667, 1.866666666666667)
local DefaultGroupHeadRotation: CFrame = CFrame.new(-0.46666666666666673, -0.8, -2.1333333333333333) * _CFrame

local function getZAxisStablizedCFrame(CF): CFrame
	local Rx, Ry, _ = CF:ToOrientation()
	
	return CFrame.new(CF.Position) * CFrame.fromOrientation(Rx, Ry, 0)
end

local function getCameraOffsetFromHeadRotationWithZAxisStabl(p1)
	-- upvalues: VRService (copy)
	local CurrentCameraCFrame = workspace.CurrentCamera.CFrame
	local WorldPoint = (CurrentCameraCFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(p1)
	local Rx, Ry, _ = WorldPoint:ToOrientation()
	
	return CurrentCameraCFrame:ToObjectSpace(CFrame.new(WorldPoint.Position) * CFrame.fromOrientation(Rx, Ry, 0))
end

local function getPanelPart(UiElement) --[[ Line: 66 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: SpatialUIType (copy)
	return if UiElement.uiType == SpatialUIType.SpatialUI or UiElement.uiType == SpatialUIType.SpatialUIRoact then UiElement.panelObject.Adornee elseif UiElement.uiType == SpatialUIType.SpatialUIPartOnly then UiElement.panelObject else nil
end

local function panelExistsInSpace(UiElement): boolean --[[ Line: 77 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: SpatialUIType (copy)
	return UiElement ~= nil and (UiElement.panelObject ~= nil and UiElement.uiType ~= SpatialUIType.ScreenUI)
end

local Module = {}
local NewResult = nil
Module.__index = Module

function Module:removeRoactPanel(p1)
	self.uiElements[p1] = nil
end

function Module:registerRoactPanel(p1, p2)
	self.uiElements[p1] = p2
	self:rescaleUIForCurrentHeadScale()
	self:updateUIGroupsForCurHeadCFrame()
end

function Module:createUI(p1)
	-- upvalues: CreateCompatPanelModule (copy)
	local CompatPanelModule = CreateCompatPanelModule(p1)
	
	if CompatPanelModule == nil then
		return nil
	else
		self.uiElements[p1.panelType] = CompatPanelModule
		self:updatePanelForCurHeadCFrame(p1.panelType)
		
		return {
			type = CompatPanelModule.uiType,
			panelObject = CompatPanelModule.panelObject
		}
	end
end

function Module:updateUIGroupForCurHeadCFrame(p1, p2)
	-- upvalues: VRService (copy)
	local UiGroup = self.uiGroups[p1]
	local CurrentCameraCFrame = workspace.CurrentCamera.CFrame
	local WorldPoint = (CurrentCameraCFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(UiGroup.positionProps.uiGroupHeadRotation)
	local Rx, Ry, _ = WorldPoint:ToOrientation()
	local ObjectSpace = CurrentCameraCFrame:ToObjectSpace(CFrame.new(WorldPoint.Position) * CFrame.fromOrientation(Rx, Ry, 0))
	UiGroup.positionProps.uiGroupCameraOffSet = ObjectSpace
	local p3 = p2 or false
	
	if UiGroup.draggable and UiGroup.dragBar and not p3 then
		UiGroup.dragBar:setCFrame(workspace.CurrentCamera.CFrame * ObjectSpace:ToWorldSpace(UiGroup.dragBarOffset))
	end
	self:updatePanelsInUIGroupForCurHeadCFrame(p1)
end

function Module:updateUIGroupsForCurHeadCFrame()
	for i, _ in pairs(self.uiGroups) do
		self:updateUIGroupForCurHeadCFrame(i)
	end
end

function Module:updatePanelForCurHeadCFrame(PanelType)
	-- upvalues: SpatialUIType (copy), VRService (copy), panelExistsInSpace (copy), getPanelPart (copy)
	local UiElement = self.uiElements[PanelType]
	
	if panelExistsInSpace(UiElement) and UiElement.panelPositionProps and UiElement.panelPositionProps.cameraFixedPanelProp then
		local PanelPositionProps = UiElement.panelPositionProps
		local CameraFixedPanelProp = PanelPositionProps.cameraFixedPanelProp
		local CurrentCameraCFrame = workspace.CurrentCamera.CFrame
		local WorldPoint = (CurrentCameraCFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(self.uiGroups[PanelPositionProps.uiGroup].positionProps.uiGroupHeadRotation)
		local Rx, Ry, _ = WorldPoint:ToOrientation()
		local ObjectSpace = CurrentCameraCFrame:ToObjectSpace(CFrame.new(WorldPoint.Position) * CFrame.fromOrientation(Rx, Ry, 0))
		local PanelPart = getPanelPart(UiElement)
		
		if PanelPart == nil then return end
		PanelPart.CFrame = workspace.CurrentCamera.CFrame * ObjectSpace
		PanelPart.CFrame = PanelPart.CFrame:ToWorldSpace(CameraFixedPanelProp.uiGroupElementOffset)
	end
end

function Module:updatePanelsInUIGroupForCurHeadCFrame(UiGroup)
	for i, UiElement in pairs(self.uiElements) do
		if UiElement.panelPositionProps and UiElement.panelPositionProps.uiGroup == UiGroup then
			self:updatePanelForCurHeadCFrame(i)
		end
	end
end

function Module:updatePanelsForCurHeadCFrame()
	for i, _ in pairs(self.uiElements) do
		self:updatePanelForCurHeadCFrame(i)
	end
end

function Module:dragUiGroupStart(MainUIGroup)
	if self.uiGroups[MainUIGroup].draggable ~= false then
		local DragBar = self.uiGroups[MainUIGroup].dragBar
		local WorldPoint = workspace.CurrentCamera.CFrame:ToWorldSpace(self.uiGroups[MainUIGroup].positionProps.uiGroupCameraOffSet)
		DragBar:startDrag((DragBar:getCFrame():ToObjectSpace(WorldPoint)))
	end
end

function Module:dragUiGroupEnd(MainUIGroup)
	if self.uiGroups[MainUIGroup].draggable ~= false then
		self.uiGroups[MainUIGroup].dragBar:dragEnd()
	end
end

function Module:dragUiGroupStep(MainUIGroup)
	-- upvalues: VRService (copy)
	if self.uiGroups[MainUIGroup].draggable ~= false then
		local DragBar = self.uiGroups[MainUIGroup].dragBar
		local ScaledUserCFrame = workspace.CurrentCamera.CFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)
		local _CFrame = DragBar:getCFrame()
		local Rx, Ry, _ = (CFrame.lookAt(_CFrame.Position, (Vector3.new(ScaledUserCFrame.Position.X, ScaledUserCFrame.Position.Y - 0.6666666666666667, ScaledUserCFrame.Position.Z))) * CFrame.Angles(0, math.pi, 0)):ToEulerAnglesXYZ()
		local _, _, Rz = _CFrame:ToEulerAnglesXYZ()
		local CF = CFrame.new(_CFrame.Position) * CFrame.Angles(Rx, Ry, Rz)
		local Rx1, Ry1, _ = CF:ToOrientation()
		DragBar:setCFrame(CFrame.new(CF.Position) * CFrame.fromOrientation(Rx1, Ry1, 0))
		self.uiGroups[MainUIGroup].positionProps.uiGroupHeadRotation = ScaledUserCFrame:ToObjectSpace((DragBar:getCFrame():ToWorldSpace(DragBar.uiGroupOffSet)))
		self:updateUIGroupForCurHeadCFrame(MainUIGroup, true)
	end
end

function Module:setUpUiGroups()
	-- upvalues: CreateUIGroupDragBarModule (copy), ConstantsModule (copy), DefaultGroupHeadRotation (copy), VRService (copy), _Vector2 (copy), PanelType (copy)
	local MainUIGroup = CreateUIGroupDragBarModule({
		name = "MainUIGroup",
		dragFunction = function(_, _, _, _, _)
			-- upvalues: self (copy), ConstantsModule (upval)
			self:dragUiGroupStep(ConstantsModule.SpatialUIGroupType.MainUIGroup)
		end,
		dragStartFunction = function(_, _, _, _, _, _, _)
			-- upvalues: self (copy), ConstantsModule (upval)
			self:dragUiGroupStart(ConstantsModule.SpatialUIGroupType.MainUIGroup)
		end,
		dragEndFunction = function(_)
			-- upvalues: self (copy), ConstantsModule (upval)
			self:dragUiGroupEnd(ConstantsModule.SpatialUIGroupType.MainUIGroup)
		end
	})
	local CurrentCameraCFrame = workspace.CurrentCamera.CFrame
	local WorldPoint = (CurrentCameraCFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(DefaultGroupHeadRotation)
	local Rx, Ry, _ = WorldPoint:ToOrientation()
	self.uiGroups[ConstantsModule.SpatialUIGroupType.MainUIGroup] = {
		draggable = true,
		headScale = 1,
		positionProps = {
			uiGroupHeadRotation = DefaultGroupHeadRotation,
			uiGroupCameraOffSet = CurrentCameraCFrame:ToObjectSpace(CFrame.new(WorldPoint.Position) * CFrame.fromOrientation(Rx, Ry, 0)),
			defaultGroupHeadRotation = DefaultGroupHeadRotation
		},
		uiContainerSize = _Vector2,
		dragBar = MainUIGroup,
		dragBarOffset = CFrame.new(0, ConstantsModule.ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP[PanelType.BottomBar].Y - 0.075 - 0.06666666666666667, 0)
	}
end

function Module:step()
	-- upvalues: VRService (copy), SpatialUIType (copy), PanelType (copy), FIntUIResetDelayInSec (copy), panelExistsInSpace (copy)
	if not VRService.VREnabled then return end
	for i, UiElement in pairs(self.uiElements) do
		if panelExistsInSpace(UiElement) and i == PanelType.RobloxGui then
			local Rx, Ry, _ = (if UiElement.uiType == SpatialUIType.SpatialUI then UiElement.panelObject.Adornee else UiElement.panelObject).CFrame:ToOrientation()
			local Rx1, Ry1, _ = (workspace.CurrentCamera.CFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToOrientation()
			
			if not (math.abs(Ry - Ry1) > 1.7453292519943295 or math.abs(Rx - Rx1) > 1.7453292519943295) then
				self.uiGroupsOutOfViewTimeStamp = nil
			elseif not self.uiGroupsOutOfViewTimeStamp then
				self.uiGroupsOutOfViewTimeStamp = os.clock()
			elseif FIntUIResetDelayInSec <= os.clock() - self.uiGroupsOutOfViewTimeStamp then
				self:updateUIGroupsForCurHeadCFrame()
				self.uiGroupsOutOfViewTimeStamp = nil
			end
		end
	end
end

function Module.onShowTopBarChanged(p1)
	-- upvalues: VRService (copy), VRHub (copy), SpatialUIType (copy)
	if not VRService.VREnabled then return end
	if VRHub.ShowTopBar then
		for _, UiGroup in pairs(p1.uiGroups) do
			if UiGroup.draggable and UiGroup.dragBar then
				UiGroup.dragBar:show()
			end
		end
		for _, UiElement in pairs(p1.uiElements) do
			if UiElement.uiType == SpatialUIType.SpatialUI or UiElement.uiType == SpatialUIType.SpatialUIRoact then
				local PanelObject = UiElement.panelObject
				PanelObject.Enabled = true
				PanelObject.Adornee.Parent = workspace
			elseif UiElement.uiType == SpatialUIType.SpatialUIPartOnly then
				UiElement.panelObject.Parent = workspace
			end
		end
	else
		for _, UiGroup in pairs(p1.uiGroups) do
			if UiGroup.draggable and UiGroup.dragBar then
				UiGroup.dragBar:hide()
			end
		end
		for _, UiElement in pairs(p1.uiElements) do
			if UiElement.uiType == SpatialUIType.SpatialUI or UiElement.uiType == SpatialUIType.SpatialUIRoact then
				local PanelObject = UiElement.panelObject
				PanelObject.Enabled = false
				PanelObject.Adornee.Parent = nil
			elseif UiElement.uiType == SpatialUIType.SpatialUIPartOnly then
				UiElement.panelObject.Parent = nil
			end
		end
	end
end

function Module:updateUIGroupsForCurCamera()
	-- upvalues: VRService (copy), SpatialUIType (copy), panelExistsInSpace (copy), getPanelPart (copy)
	if not VRService.VREnabled then return end
	for _, UiGroup in pairs(self.uiGroups) do
		if UiGroup.draggable then
			UiGroup.dragBar:setCFrame(workspace.CurrentCamera.CFrame * UiGroup.positionProps.uiGroupCameraOffSet:ToWorldSpace(UiGroup.dragBarOffset))
		end
	end
	for _, UiElement in pairs(self.uiElements) do
		if panelExistsInSpace(UiElement) and UiElement.panelPositionProps and UiElement.panelPositionProps.cameraFixedPanelProp then
			local PanelPositionProps = UiElement.panelPositionProps
			local CameraFixedPanelProp = PanelPositionProps.cameraFixedPanelProp
			local PanelPart = getPanelPart(UiElement)
			
			if PanelPart == nil then break end
			PanelPart.CFrame = workspace.CurrentCamera.CFrame * self.uiGroups[PanelPositionProps.uiGroup].positionProps.uiGroupCameraOffSet:ToWorldSpace(CameraFixedPanelProp.uiGroupElementOffset)
		end
	end
end

function Module.onMouseTargetChanged(p2, Part)
	for _, UiGroup in pairs(p2.uiGroups) do
		if UiGroup.draggable then
			if UiGroup.dragBar and UiGroup.dragBar.part == Part then
				UiGroup.dragBar:startHover()
			elseif UiGroup.dragBar and UiGroup.dragBar.part ~= Part then
				UiGroup.dragBar:hoverEnd()
			end
		end
	end
end

function Module.rescaleUIForCurrentHeadScale(p3)
	-- upvalues: UtilsModule (copy), SpatialUIType (copy), getPanelPart (copy)
	local HeadScale = workspace.CurrentCamera.HeadScale
	
	for _, UiGroup in pairs(p3.uiGroups) do
		local HeadScaleRatio = HeadScale / UiGroup.headScale
		UiGroup.positionProps.uiGroupHeadRotation = UtilsModule.rescaleCFramePosition(UiGroup.positionProps.uiGroupHeadRotation, HeadScaleRatio)
		UiGroup.positionProps.uiGroupCameraOffSet = UtilsModule.rescaleCFramePosition(UiGroup.positionProps.uiGroupCameraOffSet, HeadScaleRatio)
		UiGroup.positionProps.defaultGroupHeadRotation = UtilsModule.rescaleCFramePosition(UiGroup.positionProps.defaultGroupHeadRotation, HeadScaleRatio)
		
		if UiGroup.draggable then
			UiGroup.dragBarOffset = UtilsModule.rescaleCFramePosition(UiGroup.dragBarOffset, HeadScaleRatio)
			UiGroup.dragBar:rescale(HeadScaleRatio)
		end
		UiGroup.headScale = HeadScale
	end
	for _, UiElement in pairs(p3.uiElements) do
		local HeadScaleRatio = HeadScale / UiElement.headScale
		
		if UiElement.uiType ~= SpatialUIType.SpatialUIRoact then
			local PanelPart = getPanelPart(UiElement)
			
			if PanelPart ~= nil then
				PanelPart.Size *= HeadScaleRatio
			end
		end
		local PanelPositionProps = UiElement.panelPositionProps
		
		if PanelPositionProps and PanelPositionProps.cameraFixedPanelProp then
			PanelPositionProps.cameraFixedPanelProp.uiGroupElementOffset = UtilsModule.rescaleCFramePosition(PanelPositionProps.cameraFixedPanelProp.uiGroupElementOffset, HeadScaleRatio)
		end
		UiElement.headScale = HeadScale
	end
end

function Module.new()
	-- upvalues: Module (copy), RunService (copy), VRHub (copy), Players (copy)
	local Config = {
		currentMouseTarget = nil,
		uiGroupsOutOfViewTimeStamp = nil,
		uiElements = {},
		uiGroups = {}
	}
	setmetatable(Config, Module)
	Config:setUpUiGroups()
	Config:rescaleUIForCurrentHeadScale()
	Config:updateUIGroupsForCurCamera()
	RunService:BindToRenderStep("UIManagerRenderStep", Enum.RenderPriority.Last.Value, function()
		-- upvalues: Config (copy)
		Config:step()
	end)
	VRHub.ShowTopBarChanged.Event:connect(function()
		-- upvalues: Config (copy)
		Config:onShowTopBarChanged()
	end)
	local CurrentCamera = workspace.CurrentCamera
	CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(function()
		-- upvalues: Config (copy)
		Config:updateUIGroupsForCurCamera()
	end)
	CurrentCamera:GetPropertyChangedSignal("HeadScale"):Connect(function()
		-- upvalues: Config (copy)
		Config:rescaleUIForCurrentHeadScale()
		Config:updateUIGroupsForCurHeadCFrame()
	end)
	local Mouse = Players.LocalPlayer:GetMouse()
	
	if Mouse then
		Mouse.Move:Connect(function()
			-- upvalues: Players (upval), Config (copy)
			local Mouse = Players.LocalPlayer:GetMouse()
			
			if Mouse.Target ~= Config.currentMouseTarget then
				Config:onMouseTargetChanged(Mouse.Target)
				Config.currentMouseTarget = Mouse.Target
			end
		end)
	end
	return Config
end

function Module.getInstance()
	-- upvalues: NewResult (ref), Module (copy)
	if NewResult == nil then
		NewResult = Module.new()
	end
	return NewResult
end

return Module