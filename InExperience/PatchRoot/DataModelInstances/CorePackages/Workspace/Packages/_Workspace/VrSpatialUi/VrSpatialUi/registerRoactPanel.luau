-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local HttpService = game:GetService("HttpService")
local UIManagerModule = require(VrSpatialUi.UIManager)
local ConstantsModule = require(VrSpatialUi.Constants)
local FFlagEnableSpatialUIBottomBarFixPlaceFilterModule = require(VrSpatialUi.Flags.FFlagEnableSpatialUIBottomBarFixPlaceFilter)

local function createInertDecoy(Name, Parent) --[[ Line: 17 | Recovered 3 calls inlined by the compiler ]]
	local Part = Instance.new("Part")
	Part.Name = Name
	Part.Anchored = true
	Part.CanCollide = false
	Part.CanTouch = false
	Part.CanQuery = false
	Part.CastShadow = false
	Part.Transparency = 1
	Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
	Part:SetAttribute("_isProtectedSpatialUIPart", true)
	Part.Parent = Parent
end

local function renameAndProtectPart(Object)
	-- upvalues: HttpService (copy), createInertDecoy (copy)
	if not Object:GetAttribute("_isProtectedSpatialUIPart") then
		local Name = Object.Name
		local Parent = Object.Parent
		Object:SetAttribute("_isProtectedSpatialUIPart", true)
		Object.Name = HttpService:GenerateGUID(false)
		createInertDecoy(Name, Parent)
	end
end

local function setupBottomBarRuntime(p1)
	-- upvalues: HttpService (copy), createInertDecoy (copy)
	if p1 == nil then return end
	local Adornee = p1.Adornee
	
	if Adornee == nil then return end
	if not Adornee:GetAttribute("_isProtectedSpatialUIPart") then
		local Name = Adornee.Name
		local Parent = Adornee.Parent
		Adornee:SetAttribute("_isProtectedSpatialUIPart", true)
		Adornee.Name = HttpService:GenerateGUID(false)
		createInertDecoy(Name, Parent)
	end
end

return function(p1, PanelType, p2, KeepVisibleWhenTopBarHidden)
	-- upvalues: ConstantsModule (copy), FFlagEnableSpatialUIBottomBarFixPlaceFilterModule (copy), HttpService (copy), UIManagerModule (copy), createInertDecoy (copy)
	local CameraFixedPanelProp = nil
	local RoactPanelUigroup = ConstantsModule.ROACT_PANEL_UIGROUP_MAP[PanelType]
	
	if RoactPanelUigroup then
		CameraFixedPanelProp = {
			uiGroupElementOffset = ConstantsModule.ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP[PanelType]
		}
	end
	local Data = {
		headScale = 1,
		keepVisibleWhenTopBarHidden = KeepVisibleWhenTopBarHidden,
		panelObject = p1.current,
		uiType = ConstantsModule.SpatialUIType.SpatialUIRoact,
		panelType = PanelType,
		panelPositionProps = {
			uiGroup = RoactPanelUigroup,
			cameraFixedPanelProp = CameraFixedPanelProp
		}
	}
	
	if FFlagEnableSpatialUIBottomBarFixPlaceFilterModule and PanelType == ConstantsModule.PanelType.BottomBar then
		local Current = p1.current
		
		if Current ~= nil then
			local Adornee = Current.Adornee
			
			if Adornee ~= nil and not Adornee:GetAttribute("_isProtectedSpatialUIPart") then
				local Name = Adornee.Name
				local Parent = Adornee.Parent
				Adornee:SetAttribute("_isProtectedSpatialUIPart", true)
				Adornee.Name = HttpService:GenerateGUID(false)
				createInertDecoy(Name, Parent)
			end
		end
	end
	UIManagerModule.getInstance():registerRoactPanel(PanelType, Data, p2)
end