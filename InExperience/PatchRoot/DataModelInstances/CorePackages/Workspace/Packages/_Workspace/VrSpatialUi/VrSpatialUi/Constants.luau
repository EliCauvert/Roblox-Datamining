-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.5ms ]]

local Parent = script:FindFirstAncestor("VrSpatialUi").Parent
local InExperienceUIVRIXP = require(Parent.SharedExperimentDefinition).InExperienceUIVRIXP
local IsInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local LuauPolyfillModule = if IsInExperienceUIVREnabled then require(Parent.LuauPolyfill) else nil
local _Vector2 = Vector2.new(0, 0)
local _CFrame = CFrame.new(0, 0, 0)
local SpatialUIPanelZOffset: number = game:DefineFastInt("SpatialUIPanelZOffset", 100)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableInExperienceUIPCVRFix = SharedFlagsModule.FFlagEnableInExperienceUIPCVRFix
local FFlagSpatialUIRobloxGuiPanelTransparent = SharedFlagsModule.FFlagSpatialUIRobloxGuiPanelTransparent
local SpatialUIChromeSubMenuHeight = game:DefineFastInt("SpatialUIChromeSubMenuHeight", 448)
local SpatialUConfig = {
	ScreenUI = "ScreenUI",
	SpatialUI = "SpatialUI",
	SpatialUIPartOnly = "SpatialUIPartOnly",
	SpatialUIRoact = "SpatialUIRoact"
}
local PanelType = {
	Chat = "Chat",
	RobloxGui = "RobloxGui",
	BottomBar = "BottomBar",
	MoreMenu = "MoreMenu",
	ChromeSubMenu = "ChromeSubMenu",
	ToolTipsContainer = "ToolTipsContainer"
}
local SpatialUIGroupType = {
	MainUIGroup = "MainUIGroup",
	MenuUIGroup = "MenuUIGroup",
	ChatUIGroup = "ChatUIGroup",
	ChromeSubMenuUIGroup = "ChromeSubMenuUIGroup",
	WristUIGroup = "WristUIGroup"
}
local A = 800 / (game:DefineFastInt("SpatialUIResolutionScale", 100) / 100)

local function pixelToScaledSize(p1)
	-- upvalues: A (copy)
	return p1 / A
end

local function getScaledResolutionForPart(p1, p2): Vector2
	-- upvalues: A (copy)
	return Vector2.new(p1 / A, p2 / A)
end

local function panelDistanceWithSpacing(Vector, Vector1, p1): Vector2
	-- upvalues: A (copy)
	local v1 = p1 / A
	
	return Vector2.new(Vector.X * 0.5 + Vector1.X * 0.5 + v1, Vector.Y * 0.5 + Vector1.Y * 0.5 + v1)
end

local function alignPanelLeftToAnchor(Vector, PartSize) --[[ Line: 190 | Recovered 1 call inlined by the compiler ]]
	return PartSize.X * 0.5 - Vector.X * 0.5
end

local function alignPanelTopToAnchor(Vector, Vector1) --[[ Line: 194 | Recovered 4 calls inlined by the compiler ]]
	return Vector.Y * 0.5 - Vector1.Y * 0.5
end

local function alignPanelBottomToAnchor(p1, p2)
	return p2.Y * 0.5 - p1.Y * 0.5
end

local function getAdditionalZOffsetIfNeeded(): number --[[ Line: 202 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: InExperienceUIVRIXP (copy), SpatialUIPanelZOffset (copy)
	return if InExperienceUIVRIXP:isMovePanelToCenter() then SpatialUIPanelZOffset / 1000 else 0
end

local PanelToInfo = {
	PANEL_TO_PANEL = 10,
	PANEL_TO_BOTTOMBAR = 10,
	PANEL_TO_CHROME_BOTTOM_OFFSET = 24,
	PANEL_TO_DRAGBAR = game:DefineFastInt("SpatialUIPanelDragBarDistance", 10)
}

local function getPanelAroundLeftOrRightEdgeRotation(PartSize, Degrees: number): CFrame
	-- upvalues: PanelToInfo (copy), A (copy)
	local NewX = PartSize.X * 0.5 + PanelToInfo.PANEL_TO_PANEL / A * 0.5
	local _Vector3: Vector3 = if Degrees > 0 then Vector3.new(NewX, 0, 0) else Vector3.new(-1 * NewX, 0, 0)
	local _CFrame = CFrame.new(-_Vector3)
	
	return CFrame.new(_Vector3) * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(Degrees))) * _CFrame
end

local _Vector2_1: Vector2 = if IsInExperienceUIVREnabled then Vector2.new(943 / A, 640 / A) else Vector2.new(0.532, 0.3395) * 3.3333333333333335
local _Vector2_2: Vector2 = if IsInExperienceUIVREnabled then Vector2.new(434 / A, 264 / A) else Vector2.new(0.1365, 0.1995) * 3.3333333333333335
local _Vector2_3: Vector2 = if IsInExperienceUIVREnabled then Vector2.new(800 / A, 640 / A) else Vector2.new(0.532, 0.3395) * 3.3333333333333335
local _Vector2_4: Vector2 = if IsInExperienceUIVREnabled then Vector2.new(317 / A, (if FFlagEnableInExperienceUIPCVRFix then SpatialUIChromeSubMenuHeight else 292) / A) else _Vector2
local _Vector2_5: Vector2 = if IsInExperienceUIVREnabled then Vector2.new(943 / A, 64 / A) else _Vector2
local _Vector2_6: Vector2 = if IsInExperienceUIVREnabled then Vector2.new(_Vector2_5.X, 120 / A) else _Vector2
local _Vector2_7: Vector2 = if IsInExperienceUIVREnabled then Vector2.new(296 / A, 40 / A) else _Vector2
local Map = if IsInExperienceUIVREnabled then {
	[SpatialUIGroupType.MenuUIGroup] = getPanelAroundLeftOrRightEdgeRotation(_Vector2_3, if InExperienceUIVRIXP:isMovePanelToCenter() then 0 else 15),
	[SpatialUIGroupType.ChatUIGroup] = getPanelAroundLeftOrRightEdgeRotation(_Vector2_2, if InExperienceUIVRIXP:isMovePanelToCenter() then 0 else -15)
} else {}
local UiGroupElementOffset = nil

if IsInExperienceUIVREnabled then
	local NewFunction1 = CFrame.new
	local ScaledX = nil
	
	if InExperienceUIVRIXP:isMovePanelToCenter() then
		ScaledX = 0
	else
		local PanelToPanelRatio = PanelToInfo.PANEL_TO_PANEL / A
		ScaledX = -1 * Vector2.new(_Vector2_1.X * 0.5 + _Vector2_3.X * 0.5 + PanelToPanelRatio, _Vector2_1.Y * 0.5 + _Vector2_3.Y * 0.5 + PanelToPanelRatio).X
	end
	local AlignPanelTopToAnchorResult = alignPanelTopToAnchor(_Vector2_1, _Vector2_3)
	local AdditionalZOffsetIfNeeded = getAdditionalZOffsetIfNeeded()
	UiGroupElementOffset = NewFunction1(ScaledX, AlignPanelTopToAnchorResult, AdditionalZOffsetIfNeeded) * Map[SpatialUIGroupType.MenuUIGroup]
else
	UiGroupElementOffset = CFrame.new(0.4, -0.36, 0) * CFrame.Angles(0, math.pi, 0)
end
local _CFrame1 = nil
if IsInExperienceUIVREnabled then
	local NewFunction = CFrame.new
	local AlignPanelLeftToAnchorResult = nil
	
	if InExperienceUIVRIXP:isMovePanelToCenter() then
		AlignPanelLeftToAnchorResult = alignPanelLeftToAnchor(_Vector2_1, _Vector2_2)
	else
		local PanelToPanelRatio = PanelToInfo.PANEL_TO_PANEL / A
		AlignPanelLeftToAnchorResult = Vector2.new(_Vector2_1.X * 0.5 + _Vector2_2.X * 0.5 + PanelToPanelRatio, _Vector2_1.Y * 0.5 + _Vector2_2.Y * 0.5 + PanelToPanelRatio).X
	end
	local AlignPanelTopToAnchorResult = alignPanelTopToAnchor(_Vector2_1, _Vector2_2)
	local AdditionalZOffsetIfNeeded: number = getAdditionalZOffsetIfNeeded()
	_CFrame1 = NewFunction(AlignPanelLeftToAnchorResult, AlignPanelTopToAnchorResult, AdditionalZOffsetIfNeeded) * Map[SpatialUIGroupType.ChatUIGroup]
else
	_CFrame1 = CFrame.new(_Vector2_1.X * 0.5 + _Vector2_2.X * 0.5 + 0.06666666666666667, (_Vector2_1.Y - _Vector2_2.Y) / 2, 0)
end
local _CFrame2: CFrame = if IsInExperienceUIVREnabled then CFrame.new(0, alignPanelTopToAnchor(_Vector2_4, _Vector2_1) + PanelToInfo.PANEL_TO_CHROME_BOTTOM_OFFSET / A, getAdditionalZOffsetIfNeeded()) * CFrame.Angles(0, math.pi, 0) else _CFrame
local _CFrame3: CFrame = if IsInExperienceUIVREnabled then CFrame.new(0, alignPanelTopToAnchor(_Vector2_6, _Vector2_1) - PanelToInfo.PANEL_TO_BOTTOMBAR / A, getAdditionalZOffsetIfNeeded()) * CFrame.Angles(0, math.pi, 0) else _CFrame
local Map1 = {
	[PanelType.Chat] = {
		type = SpatialUConfig.SpatialUI,
		spatialPanelProps = {
			name = "ExperienceChat",
			faceCamera = true,
			lerp = true,
			partSize = _Vector2_2,
			virtualScreenSize = _Vector2_2 * A
		}
	},
	[PanelType.RobloxGui] = {
		type = SpatialUConfig.SpatialUIPartOnly,
		spatialPanelProps = {
			name = "RobloxGuiPanel-PartOnly",
			faceCamera = true,
			lerp = true,
			partSize = _Vector2_1,
			transparency = if FFlagSpatialUIRobloxGuiPanelTransparent then 1 else 0.5
		}
	}
}

if IsInExperienceUIVREnabled then
	Map1 = LuauPolyfillModule.Object.assign(Map1, {
		[PanelType.MoreMenu] = {
			type = SpatialUConfig.SpatialUI,
			spatialPanelProps = {
				name = "MoreMenu",
				faceCamera = true,
				lerp = true,
				partSize = _Vector2_3,
				virtualScreenSize = _Vector2_3 * A
			}
		},
		[PanelType.ChromeSubMenu] = {
			type = SpatialUConfig.SpatialUI,
			spatialPanelProps = {
				name = "ChromeSubMenu",
				faceCamera = true,
				lerp = true,
				partSize = _Vector2_4,
				virtualScreenSize = _Vector2_4 * A
			}
		},
		[PanelType.ToolTipsContainer] = {
			type = SpatialUConfig.SpatialUI,
			spatialPanelProps = {
				name = "ToolTipsContainer",
				faceCamera = true,
				lerp = true,
				partSize = _Vector2_6,
				virtualScreenSize = _Vector2_6 * A
			}
		}
	})
end
local Map2 = {
	[PanelType.Chat] = {
		uiGroup = if IsInExperienceUIVREnabled then SpatialUIGroupType.ChatUIGroup else SpatialUIGroupType.MainUIGroup,
		cameraFixedPanelProp = { uiGroupElementOffset = _CFrame1 }
	},
	[PanelType.RobloxGui] = {
		uiGroup = SpatialUIGroupType.MainUIGroup,
		cameraFixedPanelProp = { uiGroupElementOffset = CFrame.new(0, 0, 0) }
	}
}

if IsInExperienceUIVREnabled then
	Map2 = LuauPolyfillModule.Object.assign(Map2, {
		[PanelType.MoreMenu] = {
			uiGroup = SpatialUIGroupType.MenuUIGroup,
			cameraFixedPanelProp = { uiGroupElementOffset = UiGroupElementOffset }
		},
		[PanelType.ChromeSubMenu] = {
			uiGroup = SpatialUIGroupType.ChromeSubMenuUIGroup,
			cameraFixedPanelProp = { uiGroupElementOffset = _CFrame2 }
		},
		[PanelType.ToolTipsContainer] = {
			uiGroup = SpatialUIGroupType.MainUIGroup,
			cameraFixedPanelProp = { uiGroupElementOffset = _CFrame3 }
		}
	})
end
local v1 = nil
if IsInExperienceUIVREnabled then
	local PanelToBottombarRatio = PanelToInfo.PANEL_TO_BOTTOMBAR / A
	v1 = CFrame.new(0, -1 * Vector2.new(_Vector2_1.X * 0.5 + _Vector2_5.X * 0.5 + PanelToBottombarRatio, _Vector2_1.Y * 0.5 + _Vector2_5.Y * 0.5 + PanelToBottombarRatio).Y, 0) * CFrame.Angles(0, math.pi, 0)
else
	v1 = CFrame.new(0, -_Vector2_1.Y * 0.5 - 0.075 - 1 / 30, 0) * CFrame.Angles(0, math.pi, 0)
end
local Map3 = {
	[PanelType.BottomBar] = SpatialUIGroupType.MainUIGroup,
	[PanelType.MoreMenu] = if IsInExperienceUIVREnabled then SpatialUIGroupType.MenuUIGroup else SpatialUIGroupType.MainUIGroup
}

if IsInExperienceUIVREnabled then
	Map3 = LuauPolyfillModule.Object.assign(Map3, {
		[PanelType.Chat] = SpatialUIGroupType.ChatUIGroup,
		[PanelType.ChromeSubMenu] = SpatialUIGroupType.ChromeSubMenuUIGroup,
		[PanelType.ToolTipsContainer] = SpatialUIGroupType.MainUIGroup
	})
end
local Map4 = {
	[PanelType.BottomBar] = v1,
	[PanelType.MoreMenu] = UiGroupElementOffset
}

if IsInExperienceUIVREnabled then
	Map4 = LuauPolyfillModule.Object.assign(Map4, {
		[PanelType.Chat] = _CFrame1,
		[PanelType.ChromeSubMenu] = _CFrame2,
		[PanelType.ToolTipsContainer] = _CFrame3
	})
end
local function getDragBarOffsetForPanel(BottomBar, Vector, Enabled, p1): CFrame
	-- upvalues: Map1 (ref), _Vector2 (copy), PanelToInfo (copy), Map4 (ref), _Vector2_7 (copy), A (copy)
	local PartSize = nil
	if Vector then
		PartSize = Vector
	else
		local SpatialPanelProps = Map1[BottomBar].spatialPanelProps
		PartSize = if SpatialPanelProps then SpatialPanelProps.partSize else _Vector2
	end
	local PanelToDragbar = PanelToInfo.PANEL_TO_DRAGBAR
	
	if p1 then
		PanelToDragbar += p1
	end
	local Entry = Map4[BottomBar]
	
	if Enabled == true then
		Entry *= CFrame.Angles(0, -math.pi, 0)
	end
	local PanelToDragbarRatio = PanelToDragbar / A
	
	return Entry * CFrame.new(0, -1 * Vector2.new(PartSize.X * 0.5 + _Vector2_7.X * 0.5 + PanelToDragbarRatio, PartSize.Y * 0.5 + _Vector2_7.Y * 0.5 + PanelToDragbarRatio).Y, 0)
end

local Map5 = {
	[SpatialUIGroupType.MainUIGroup] = CFrame.new(0, Map4[PanelType.BottomBar].Y - 0.075 - 0.06666666666666667, 0)
}

if IsInExperienceUIVREnabled then
	local Chat = PanelType.Chat
	local SpatialPanelProps = Map1[Chat].spatialPanelProps
	local PartSize = if SpatialPanelProps then SpatialPanelProps.partSize else _Vector2
	local PanelToDragbarRatio = PanelToInfo.PANEL_TO_DRAGBAR / A
	local MoreMenu = PanelType.MoreMenu
	local SpatialPanelProps1 = Map1[MoreMenu].spatialPanelProps
	local PartSize1 = if SpatialPanelProps1 then SpatialPanelProps1.partSize else _Vector2
	local PanelToDragbarRatio1 = PanelToInfo.PANEL_TO_DRAGBAR / A
	local ChromeSubMenu = PanelType.ChromeSubMenu
	local SpatialPanelProps2 = Map1[ChromeSubMenu].spatialPanelProps
	local PartSize2 = if SpatialPanelProps2 then SpatialPanelProps2.partSize else _Vector2
	local PanelToDragbarRatio2 = PanelToInfo.PANEL_TO_DRAGBAR / A
	Map5 = LuauPolyfillModule.Object.assign(Map5, {
		[SpatialUIGroupType.MainUIGroup] = getDragBarOffsetForPanel(PanelType.BottomBar, _Vector2_5, true),
		[SpatialUIGroupType.ChatUIGroup] = Map4[Chat] * CFrame.new(0, -1 * Vector2.new(PartSize.X * 0.5 + _Vector2_7.X * 0.5 + PanelToDragbarRatio, PartSize.Y * 0.5 + _Vector2_7.Y * 0.5 + PanelToDragbarRatio).Y, 0),
		[SpatialUIGroupType.MenuUIGroup] = Map4[MoreMenu] * CFrame.new(0, -1 * Vector2.new(PartSize1.X * 0.5 + _Vector2_7.X * 0.5 + PanelToDragbarRatio1, PartSize1.Y * 0.5 + _Vector2_7.Y * 0.5 + PanelToDragbarRatio1).Y, 0),
		[SpatialUIGroupType.ChromeSubMenuUIGroup] = Map4[ChromeSubMenu] * CFrame.Angles(0, -math.pi, 0) * CFrame.new(0, -1 * Vector2.new(PartSize2.X * 0.5 + _Vector2_7.X * 0.5 + PanelToDragbarRatio2, PartSize2.Y * 0.5 + _Vector2_7.Y * 0.5 + PanelToDragbarRatio2).Y, 0)
	})
end
return {
	BOTTOM_BAR_BASE_PART_SIZE = 0.15,
	SPATIAL_TOOLTIP_SPACING = 2,
	SpatialUIType = SpatialUConfig,
	SpatialUIGroupType = SpatialUIGroupType,
	PanelType = PanelType,
	DEFAULT_VR_PANEL_SIZE = Vector2.new(10, 10),
	VR_PANEL_RESOLUTION_MULTIPLIER = A,
	COMPAT_PANEL_PROPS_MAP = Map1,
	SPATIAL_PANEL_POSITION_PROPS_MAP = Map2,
	ROACT_PANEL_UIGROUP_MAP = Map3,
	ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP = Map4,
	UIGROUP_DRAGBAR_OFFSET_MAP = Map5,
	UIGROUP_INITITIAL_ROTATION_MAP = Map,
	DRAG_BAR_SIZE = _Vector2_7,
	BOTTOM_BAR_SIZE = _Vector2_5
}