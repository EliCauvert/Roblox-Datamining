-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.8ms ]]

local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local Parent = VrSpatialUi.Parent
local ObservableModule = require(Parent.Observable)
local VRService = game:GetService("VRService")
local RunService = game:GetService("RunService")
local IsInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(Parent.SharedExperimentDefinition).InExperienceUIVRIXP
local VRHub = if IsInExperienceUIVREnabled then nil else require(Parent.VrCommon).VRHub
local ConstantsModule = require(VrSpatialUi.Constants)
local UtilsModule = require(VrSpatialUi.Utils)
local PanelType = ConstantsModule.PanelType
local SpatialUIType = ConstantsModule.SpatialUIType
local CreateCompatPanelModule = require(script.Parent.createCompatPanel)
local CreateUIGroupDragBarModule = require(script.Parent.createUIGroupDragBar)
local _ = require(VrSpatialUi.DragBar)
local UIGroupHelperModule = nil
local StableCameraCacheModule = nil

if IsInExperienceUIVREnabled then
	UIGroupHelperModule = require(VrSpatialUi.UIGroupHelper)
	StableCameraCacheModule = require(VrSpatialUi.StableCameraCache)
end
local Players = game:GetService("Players")
local FIntUIResetDelayInSec = game:DefineFastInt("FIntUIResetDelayInSec", 3)
local SpatialUIPanelDistance: number = game:DefineFastInt("SpatialUIPanelDistance", 64)
local SpatialUIEnablePanelsRefocusing = game:DefineFastFlag("SpatialUIEnablePanelsRefocusing", false)
local SpatialUIDisableBottomBarFading = game:DefineFastFlag("SpatialUIDisableBottomBarFading", false)
local SpatialUIDisableBottomBarInteractionOnAnimating = game:DefineFastFlag("SpatialUIDisableBottomBarInteractionOnAnimating", false)
local VRSpatialUIGuardNilHeadScale = game:DefineFastFlag("VRSpatialUIGuardNilHeadScale", false)
local _CFrame: CFrame = if IsInExperienceUIVREnabled then CFrame.new(0, 0, math.min(math.max(SpatialUIPanelDistance, 0), 500) / 100 * -1 * 3.3333333333333335) else CFrame.new(-0.46666666666666673, -0.8, -2.1333333333333333)
local _Vector2 = Vector2.new(2.666666666666667, 1.866666666666667)
local DefaultGroupHeadRotation: CFrame = _CFrame * (if IsInExperienceUIVREnabled then CFrame.Angles(0, 0, 0) else CFrame.Angles(-0.3141592653589793, 0.17453292519943295, 0))

local function getZAxisStablizedCFrame(CF): CFrame
	local Rx, Ry, _ = CF:ToOrientation()
	
	return CFrame.new(CF.Position) * CFrame.fromOrientation(Rx, Ry, 0)
end

local function getCameraOffsetFromHeadRotationWithZAxisStabl(p1, p2)
	-- upvalues: VRService (copy)
	local p3 = p2 or workspace.CurrentCamera.CFrame
	local WorldPoint = (p3 * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(p1)
	local Rx, Ry, _ = WorldPoint:ToOrientation()
	
	return p3:ToObjectSpace(CFrame.new(WorldPoint.Position) * CFrame.fromOrientation(Rx, Ry, 0))
end

local function getPanelPart(UiElement) --[[ Line: 77 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: SpatialUIType (copy)
	return if UiElement.uiType == SpatialUIType.SpatialUI or UiElement.uiType == SpatialUIType.SpatialUIRoact then UiElement.panelObject.Adornee elseif UiElement.uiType == SpatialUIType.SpatialUIPartOnly then UiElement.panelObject else nil
end

local function panelExistsInSpace(UiElement): boolean --[[ Line: 88 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: SpatialUIType (copy)
	return UiElement ~= nil and (UiElement.panelObject ~= nil and UiElement.uiType ~= SpatialUIType.ScreenUI)
end

function createUIGroup(p1, p2, p3)
	-- upvalues: _Vector2 (copy), DefaultGroupHeadRotation (copy), VRService (copy)
	local UiGroupHelper = p1.uiGroupHelper
	local CurrentCameraCFrame = workspace.CurrentCamera.CFrame
	local WorldPoint = (CurrentCameraCFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(DefaultGroupHeadRotation)
	local Rx, Ry, _ = WorldPoint:ToOrientation()
	p1.uiGroups[p2] = UiGroupHelper:createUIGroup(p1, p2, _Vector2, {
		uiGroupHeadRotation = DefaultGroupHeadRotation,
		uiGroupCameraOffSet = CurrentCameraCFrame:ToObjectSpace(CFrame.new(WorldPoint.Position) * CFrame.fromOrientation(Rx, Ry, 0)),
		defaultGroupHeadRotation = DefaultGroupHeadRotation
	}, p1.uiElements, p3)
end

local Module = {}
local NewResult = nil
Module.__index = Module

function Module:removeRoactPanel(p1)
	-- upvalues: IsInExperienceUIVREnabled (copy)
	if IsInExperienceUIVREnabled then
		self:disconnectPanelVisibility(p1)
	end
	self.uiElements[p1] = nil
end

function Module:registerRoactPanel(p1, p2, p3)
	-- upvalues: IsInExperienceUIVREnabled (copy), InExperienceUIVRIXP (copy), ObservableModule (copy)
	self.uiElements[p1] = p2
	
	if IsInExperienceUIVREnabled then
		local CheckAndGetUIGroupTypeForTempPanelResult = self.uiGroupHelper:checkAndGetUIGroupTypeForTempPanel(p1, self.uiElements)
		
		if CheckAndGetUIGroupTypeForTempPanelResult == nil then
			self:rescaleUIForCurrentHeadScale()
			self:updateUIGroupsForCurHeadCFrame()
		else
			self:rescaleUIForCurrentHeadScale(CheckAndGetUIGroupTypeForTempPanelResult, p1)
			
			if InExperienceUIVRIXP:isSpatialUICameraTypeFixEnabled() then
				self:updateUIGroupsForCurCamera(p1, (self.stableCameraCache:getCurrentStableCameraCFrame()))
			else
				self:updateUIGroupsForCurCamera(p1)
			end
		end
	else
		self:rescaleUIForCurrentHeadScale()
		self:updateUIGroupsForCurHeadCFrame()
	end
	if IsInExperienceUIVREnabled then
		self:connectPanelVisibility(p1, if p3 then p3 else ObservableModule.ObservableValue.new(true))
		
		if p2.keepVisibleWhenTopBarHidden ~= nil then
			self.uiGroupHelper:updateAllElements(self.uiElements, self.uiGroups)
		end
	end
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

function Module:getPanelObject(p1)
	local UiElement = self.uiElements[p1]
	
	return if UiElement then UiElement.panelObject else nil
end

function Module:getPanelSizeInPixel(p1)
	-- upvalues: ConstantsModule (copy)
	return self:getScaledPartSizeInPixel(p1) * ConstantsModule.VR_PANEL_RESOLUTION_MULTIPLIER
end

function Module:getScaledPartSizeInPixel(BottomBar)
	-- upvalues: PanelType (copy), ConstantsModule (copy)
	if BottomBar == PanelType.BottomBar then
		return ConstantsModule.BOTTOM_BAR_SIZE
	end
	local SpatialPanelProps = ConstantsModule.COMPAT_PANEL_PROPS_MAP[BottomBar].spatialPanelProps
	
	if SpatialPanelProps then
		local PartSize = SpatialPanelProps.partSize
		
		return Vector2.new(PartSize.X, PartSize.Y)
	else
		return Vector2.new(0, 0)
	end
end

function Module:connectTopBarVisibility(p1)
	self.uiGroupHelper:setTopBarVisible(p1, function()
		-- upvalues: self (copy)
		self.uiGroupHelper:updateAllElements(self.uiElements, self.uiGroups)
	end)
end

function Module:connectPanelVisibility(p1, NewResult)
	self.uiGroupHelper:connectPanelVisibility(p1, NewResult, self.uiElements, self.uiGroups)
end

function Module:disconnectPanelVisibility(p1)
	self.uiGroupHelper:disconnectPanelVisibility(p1, self.uiElements, self.uiGroups)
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

function Module:setUpUiGroups(p1)
	-- upvalues: IsInExperienceUIVREnabled (copy), ConstantsModule (copy), CreateUIGroupDragBarModule (copy), DefaultGroupHeadRotation (copy), VRService (copy), _Vector2 (copy), PanelType (copy)
	if IsInExperienceUIVREnabled then
		createUIGroup(self, ConstantsModule.SpatialUIGroupType.MainUIGroup, p1)
		createUIGroup(self, ConstantsModule.SpatialUIGroupType.MenuUIGroup, p1)
		createUIGroup(self, ConstantsModule.SpatialUIGroupType.ChatUIGroup, p1)
		createUIGroup(self, ConstantsModule.SpatialUIGroupType.ChromeSubMenuUIGroup, p1)
		self.uiGroupHelper:updateAllDragBar(self.uiElements, self.uiGroups)
	else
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
end

function Module:step()
	-- upvalues: VRService (copy), SpatialUIType (copy), PanelType (copy), IsInExperienceUIVREnabled (copy), SpatialUIDisableBottomBarFading (copy), SpatialUIEnablePanelsRefocusing (copy), FIntUIResetDelayInSec (copy), panelExistsInSpace (copy)
	if not VRService.VREnabled then return end
	for i, UiElement in pairs(self.uiElements) do
		if panelExistsInSpace(UiElement) and i == PanelType.RobloxGui then
			local Rx, Ry, _ = (if UiElement.uiType == SpatialUIType.SpatialUI then UiElement.panelObject.Adornee else UiElement.panelObject).CFrame:ToOrientation()
			local Rx1, Ry1, _ = (workspace.CurrentCamera.CFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToOrientation()
			
			if IsInExperienceUIVREnabled and not SpatialUIDisableBottomBarFading and self.uiGroupHelper then
				self.uiGroupHelper:animateBottomBarOnHeadMoveIfNeeded(self.uiElements, Vector2.new(Rx, Ry), Vector2.new(Rx1, Ry1))
			end
			if not (IsInExperienceUIVREnabled and SpatialUIEnablePanelsRefocusing and (math.abs(Ry - Ry1) > 1.7453292519943295 or math.abs(Rx - Rx1) > 1.7453292519943295)) then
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

function Module:prepareGuiToggleAnimationState()
	if self.uiGroupHelper:isTopBarVisible() then
		self.uiGroupHelper:prepareGuiToggleAnimationState(self.uiElements)
	end
end

function Module.onShowTopBarChanged(p1)
	-- upvalues: IsInExperienceUIVREnabled (copy), VRService (copy), VRHub (ref), SpatialUIType (copy)
	if IsInExperienceUIVREnabled then return end
	if not VRService.VREnabled then return end
	if VRHub and VRHub.ShowTopBar then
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

function Module:updateUIGroupsForCurCamera(p2, CurrentStableCameraCFrame)
	-- upvalues: VRService (copy), SpatialUIType (copy), IsInExperienceUIVREnabled (copy), InExperienceUIVRIXP (copy), panelExistsInSpace (copy), getPanelPart (copy)
	if not VRService.VREnabled then return end
	for i, UiGroup in pairs(self.uiGroups) do
		if p2 == nil and UiGroup.draggable then
			UiGroup.dragBar:setCFrame((CurrentStableCameraCFrame or workspace.CurrentCamera.CFrame) * UiGroup.positionProps.uiGroupCameraOffSet:ToWorldSpace(UiGroup.dragBarOffset))
		end
	end
	for i, UiElement in pairs(self.uiElements) do
		if (p2 == nil or p2 == i) and (panelExistsInSpace(UiElement) and UiElement.panelPositionProps and UiElement.panelPositionProps.cameraFixedPanelProp) then
			local PanelPositionProps = UiElement.panelPositionProps
			local CameraFixedPanelProp = PanelPositionProps.cameraFixedPanelProp
			local PanelPart = getPanelPart(UiElement)
			
			if PanelPart == nil then break end
			PanelPart.CFrame = (if CurrentStableCameraCFrame then if IsInExperienceUIVREnabled and not InExperienceUIVRIXP:isSpatialUICameraTypeFixEnabled() then self.uiGroupHelper:getGroupCameraCFrameIfPossible(i, self.uiElements) else CurrentStableCameraCFrame elseif IsInExperienceUIVREnabled and not InExperienceUIVRIXP:isSpatialUICameraTypeFixEnabled() then self.uiGroupHelper:getGroupCameraCFrameIfPossible(i, self.uiElements) else workspace.CurrentCamera.CFrame) * self.uiGroups[PanelPositionProps.uiGroup].positionProps.uiGroupCameraOffSet:ToWorldSpace(CameraFixedPanelProp.uiGroupElementOffset)
		end
	end
end

function Module.onMouseTargetChanged(p3, Part)
	for _, UiGroup in pairs(p3.uiGroups) do
		if UiGroup.draggable then
			if UiGroup.dragBar and UiGroup.dragBar.part == Part then
				UiGroup.dragBar:startHover()
			elseif UiGroup.dragBar and UiGroup.dragBar.part ~= Part then
				UiGroup.dragBar:hoverEnd()
			end
		end
	end
end

function Module:resetDragAndDrop()
	for _, UiGroup in pairs(self.uiGroups) do
		if UiGroup.draggable and UiGroup.dragBar then
			UiGroup.dragBar:hide()
		end
	end
	self:setUpUiGroups(true)
	self:rescaleUIForCurrentHeadScale()
	self:updateUIGroupsForCurCamera()
end

function Module:getAdditionalCameraScaleIfNeeded()
	-- upvalues: VRService (copy)
	return if VRService.VREnabled then workspace.CurrentCamera.HeadScale else 1
end

function Module.rescaleUIForCurrentHeadScale(p4, CheckAndGetUIGroupTypeForTempPanelResult, p5)
	-- upvalues: IsInExperienceUIVREnabled (copy), VRSpatialUIGuardNilHeadScale (copy), UtilsModule (copy), SpatialUIType (copy), getPanelPart (copy)
	local AdditionalCameraScaleIfNeeded = if IsInExperienceUIVREnabled then p4:getAdditionalCameraScaleIfNeeded() else workspace.CurrentCamera.HeadScale
	
	for _, UiGroup in pairs(p4.uiGroups) do
		if CheckAndGetUIGroupTypeForTempPanelResult == nil then
			local AdditionalCameraScaleIfNeededRatio = AdditionalCameraScaleIfNeeded / (if VRSpatialUIGuardNilHeadScale then UiGroup.headScale or AdditionalCameraScaleIfNeeded else UiGroup.headScale)
			UiGroup.positionProps.uiGroupHeadRotation = UtilsModule.rescaleCFramePosition(UiGroup.positionProps.uiGroupHeadRotation, AdditionalCameraScaleIfNeededRatio)
			UiGroup.positionProps.uiGroupCameraOffSet = UtilsModule.rescaleCFramePosition(UiGroup.positionProps.uiGroupCameraOffSet, AdditionalCameraScaleIfNeededRatio)
			UiGroup.positionProps.defaultGroupHeadRotation = UtilsModule.rescaleCFramePosition(UiGroup.positionProps.defaultGroupHeadRotation, AdditionalCameraScaleIfNeededRatio)
			
			if UiGroup.draggable then
				UiGroup.dragBarOffset = UtilsModule.rescaleCFramePosition(UiGroup.dragBarOffset, AdditionalCameraScaleIfNeededRatio)
				UiGroup.dragBar:rescale(AdditionalCameraScaleIfNeededRatio)
			end
			UiGroup.headScale = AdditionalCameraScaleIfNeeded
			
			if IsInExperienceUIVREnabled then
				UiGroup.lastCameraCFrame = workspace.CurrentCamera.CFrame
			end
		end
	end
	for i, UiElement in pairs(p4.uiElements) do
		if p5 == nil or p5 == i then
			local AdditionalCameraScaleIfNeededRatio = AdditionalCameraScaleIfNeeded / (if VRSpatialUIGuardNilHeadScale then UiElement.headScale or AdditionalCameraScaleIfNeeded else UiElement.headScale)
			
			if UiElement.uiType ~= SpatialUIType.SpatialUIRoact then
				local PanelPart = getPanelPart(UiElement)
				
				if PanelPart ~= nil then
					PanelPart.Size *= AdditionalCameraScaleIfNeededRatio
				end
			end
			local PanelPositionProps = UiElement.panelPositionProps
			
			if PanelPositionProps and PanelPositionProps.cameraFixedPanelProp then
				PanelPositionProps.cameraFixedPanelProp.uiGroupElementOffset = UtilsModule.rescaleCFramePosition(PanelPositionProps.cameraFixedPanelProp.uiGroupElementOffset, AdditionalCameraScaleIfNeededRatio)
			end
			UiElement.headScale = AdditionalCameraScaleIfNeeded
		end
	end
end

function Module.new()
	-- upvalues: IsInExperienceUIVREnabled (copy), UIGroupHelperModule (ref), StableCameraCacheModule (ref), Module (copy), RunService (copy), VRHub (ref), InExperienceUIVRIXP (copy), Players (copy)
	local Config = {
		currentMouseTarget = nil,
		uiGroupsOutOfViewTimeStamp = nil,
		uiElements = {},
		uiGroups = {},
		uiGroupHelper = {},
		stableCameraCache = {}
	}
	
	if IsInExperienceUIVREnabled then
		Config.uiGroupHelper = UIGroupHelperModule.new(false)
		Config.stableCameraCache = StableCameraCacheModule.new()
	end
	setmetatable(Config, Module)
	Config:setUpUiGroups()
	Config:rescaleUIForCurrentHeadScale()
	Config:updateUIGroupsForCurCamera()
	RunService:BindToRenderStep("UIManagerRenderStep", Enum.RenderPriority.Last.Value, function()
		-- upvalues: Config (copy)
		Config:step()
	end)
	
	if not IsInExperienceUIVREnabled and VRHub then
		VRHub.ShowTopBarChanged.Event:connect(function()
			-- upvalues: Config (copy)
			Config:onShowTopBarChanged()
		end)
	end
	local CurrentCamera = workspace.CurrentCamera
	CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(function()
		-- upvalues: IsInExperienceUIVREnabled (upval), InExperienceUIVRIXP (upval), Config (copy)
		if not IsInExperienceUIVREnabled or not InExperienceUIVRIXP:isSpatialUICameraTypeFixEnabled() then
			Config:updateUIGroupsForCurCamera()
		elseif Config.stableCameraCache:updateAndCheckCameraMoved() then
			Config:updateUIGroupsForCurCamera(nil, (Config.stableCameraCache:getCurrentStableCameraCFrame()))
		end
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

function Module:getBottomBarVisibility()
	-- upvalues: SpatialUIDisableBottomBarInteractionOnAnimating (copy)
	if SpatialUIDisableBottomBarInteractionOnAnimating then
		return nil
	else
		return self.uiGroupHelper:getBottomBarVisibility()
	end
end

function Module:isBottomBarInteractionOnAnimationSupported()
	-- upvalues: SpatialUIDisableBottomBarInteractionOnAnimating (copy)
	return not SpatialUIDisableBottomBarInteractionOnAnimating and self.uiGroupHelper:getBottomBarVisibility():get()
end

function Module.getInstance()
	-- upvalues: NewResult (ref), Module (copy)
	if NewResult == nil then
		NewResult = Module.new()
	end
	return NewResult
end

return Module