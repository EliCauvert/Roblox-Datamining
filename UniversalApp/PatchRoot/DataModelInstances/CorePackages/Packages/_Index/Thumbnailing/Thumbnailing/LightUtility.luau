-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local Lighting = game:GetService("Lighting")
local ColorUtilityModule = require(script.Parent.ColorUtility)
local VectorUtilityModule = require(script.Parent.VectorUtility)
local Module = {
	AddLight = function(p1, p2)
		local Part = Instance.new("Part")
		Part.Anchored = true
		Part.Transparency = 1
		Part.Shape = Enum.PartType.Ball
		Part.Color = p1.color
		Part.Name = "ThumbnailLightAnchor_" .. tostring(p2)
		Part.Parent = workspace
		local PointLight = Instance.new("PointLight")
		PointLight.Color = p1.color
		PointLight.Brightness = 3
		PointLight.Range = 10
		PointLight.Shadows = true
		PointLight.Name = "PointLight_" .. tostring(p2)
		PointLight.Parent = Part
		Part.Position = p1.worldPos
	end
}

function Module.AddLightsFromExtraParams(p1, Scale): boolean
	-- upvalues: ColorUtilityModule (copy), VectorUtilityModule (copy), Module (copy), Lighting (copy)
	local Flag = false
	local PointLights = p1 and p1.pointLights
	
	if PointLights then
		for i, PointLight in ipairs(PointLights) do
			Module.AddLight({
				color = ColorUtilityModule.Color3FromString(PointLight.color),
				worldPos = Scale * VectorUtilityModule.Vector3FromJson(PointLight.pos)
			}, i)
			Flag = true
		end
	end
	local ClockTime = p1 and p1.clockTime
	
	if ClockTime then
		Lighting.ClockTime = ClockTime
		Flag = true
	end
	local Brightness = p1 and p1.brightness
	
	if Brightness then
		Lighting.Brightness = Brightness
		Flag = true
	end
	return Flag
end

function Module.AddDefaultPointLightRelativeTo(Scale)
	-- upvalues: Module (copy)
	Module.AddLight({
		color = Color3.new(1, 1, 1),
		worldPos = Scale * Vector3.new(-5, 7, -5)
	}, 0)
end

function Module.SetupSunlightWithJsonConfig(p2)
	-- upvalues: Lighting (copy)
	local p3 = p2 or {
		brightness = "1",
		ambient = "124,124,124",
		colorShiftBottom = "108,94,66",
		colorShiftTop = "94,100,172",
		environmentDiffuseScale = "0",
		environmentSpecularScale = "1",
		globalShadows = "true",
		shadowSoftness = "0",
		outdoorAmbient = "0,0,0",
		clockTime = "9.5",
		geographicLatitude = "330",
		exposureCompensation = "0",
		timeOfDay = "09:30:00"
	}
	Lighting.Brightness = p3.brightness and tonumber(p3.brightness) or 1
	local v1 = p3.ambient and p3.ambient:split(",") or { "124", "124", "124" }
	Lighting.Ambient = Color3.fromRGB(tonumber(v1[1]), tonumber(v1[2]), (tonumber(v1[3])))
	local v2 = p3.colorShiftBottom and p3.colorShiftBottom:split(",") or { "108", "94", "66" }
	local v3 = p3.colorShiftTop and p3.colorShiftTop:split(",") or { "94", "100", "172" }
	Lighting.ColorShift_Bottom = Color3.fromRGB(tonumber(v2[1]), tonumber(v2[2]), (tonumber(v2[3])))
	Lighting.ColorShift_Top = Color3.fromRGB(tonumber(v3[1]), tonumber(v3[2]), (tonumber(v3[3])))
	Lighting.EnvironmentDiffuseScale = p3.environmentDiffuseScale and tonumber(p3.environmentDiffuseScale) or 0
	Lighting.EnvironmentSpecularScale = p3.environmentSpecularScale and tonumber(p3.environmentSpecularScale) or 1
	Lighting.GlobalShadows = if p3.globalShadows then p3.globalShadows == "true" else false
	Lighting.ShadowSoftness = p3.shadowSoftness and tonumber(p3.shadowSoftness) or 0
	local v4 = p3.outdoorAmbient and p3.outdoorAmbient:split(",") or { "0", "0", "0" }
	Lighting.OutdoorAmbient = Color3.fromRGB(tonumber(v4[1]), tonumber(v4[2]), (tonumber(v4[3])))
	Lighting.ClockTime = p3.clockTime and tonumber(p3.clockTime) or 9.5
	Lighting.GeographicLatitude = p3.geographicLatitude and tonumber(p3.geographicLatitude) or 330
	Lighting.ExposureCompensation = p3.exposureCompensation and tonumber(p3.exposureCompensation) or 0
	Lighting.TimeOfDay = p3.timeOfDay or "09:30:00"
end

function Module.SetupSceneLight(p2, p3)
	local p4 = p2 or {}
	local LightType = p4.lightType or "SpotLight"
	local p5 = p3 or LightType
	local Part = Instance.new("Part")
	Part.Anchored = true
	Part.Transparency = 1
	Part.Size = p4.partSize or Vector3.new(4, 1, 2)
	Part.Shape = p4.partType or Enum.PartType.Block
	Part.Name = "ThumbnailLightAnchor_" .. tostring(p5)
	Part.Parent = workspace
	local NewInstance = Instance.new(LightType)
	NewInstance.Enabled = p4.enabled == nil or p4.enabled
	NewInstance.Color = p4.color or Color3.fromRGB(255, 255, 255)
	NewInstance.Brightness = p4.brightness or 10
	NewInstance.Range = p4.range or 12
	NewInstance.Angle = p4.angle or 30
	NewInstance.Shadows = p4.shadows == nil or p4.shadows
	NewInstance.Name = tostring(p5)
	NewInstance.Parent = Part
	Part.CFrame = p4.partCFrame
end

function Module.SetupSpotLight(FillLight, p2)
	-- upvalues: Module (copy)
	local FillLight1 = FillLight or {}
	FillLight1.lightType = "SpotLight"
	Module.SetupSceneLight(FillLight1, p2)
end

function Module.SetupSpotLightsIn3PointLighting(p2)
	-- upvalues: Module (copy)
	local p3 = p2 or {
		keyLight = {
			brightness = 11.2,
			range = 12,
			angle = 54,
			partCFrame = CFrame.new(2.219, 103.178, 4.675) * CFrame.Angles(30, 60, -90),
			color = Color3.fromRGB(218, 196, 144)
		},
		fillLight = {
			brightness = 1.6,
			range = 12,
			angle = 36,
			partCFrame = CFrame.new(3.554, 107.01, -1.036) * CFrame.Angles(-15, 90, -90),
			color = Color3.fromRGB(255, 255, 255)
		}
	}
	
	if p3.keyLight then
		Module.SetupSpotLight(p3.keyLight, "KeyLight")
	end
	if p3.fillLight then
		Module.SetupSpotLight(p3.fillLight, "FillLight")
	end
end

function Module.SetupSpotLightsIn3PointLightingWithJsonConfig(p2)
	-- upvalues: Module (copy)
	local p3 = p2 or {
		rotation = "105",
		keyCFrame = "2.219,103.178,4.675,30,60,-90",
		keyBrightness = "11.2",
		keyRange = "12",
		keyAngle = "54",
		keyColor = "218,196,144",
		fillCFrame = "3.554,107.01,-1.036,-15,90,-90",
		fillBrightness = "1.6",
		fillRange = "12",
		fillAngle = "36",
		fillColor = "255,255,255"
	}
	local _CFrame = CFrame.Angles(0, math.rad(p3.rotation and tonumber(p3.rotation) or 105), 0)
	local v1 = p3.keyCFrame and p3.keyCFrame:split(",") or {
		"2.219", "103.178", "4.675", "30", "60", "-90"
	}
	local WorldPoint = _CFrame:ToWorldSpace(CFrame.new(tonumber(v1[1]) or 0, tonumber(v1[2]) or 0, tonumber(v1[3]) or 0) * CFrame.Angles(math.rad(tonumber(v1[4]) or 0), math.rad(tonumber(v1[5]) or 0), (math.rad(tonumber(v1[6]) or 0))))
	local v2 = p3.fillCFrame and p3.fillCFrame:split(",") or {
		"3.554", "107.01", "-1.036", "-15", "90", "-90"
	}
	local WorldPoint1 = _CFrame:ToWorldSpace(CFrame.new(tonumber(v2[1]) or 0, tonumber(v2[2]) or 0, tonumber(v2[3]) or 0) * CFrame.Angles(math.rad(tonumber(v2[4]) or 0), math.rad(tonumber(v2[5]) or 0), (math.rad(tonumber(v2[6]) or 0))))
	local Number: number = p3.keyBrightness and tonumber(p3.keyBrightness) or 11.2
	local Number1: number = p3.keyRange and tonumber(p3.keyRange) or 12
	local Number2: number = p3.keyAngle and tonumber(p3.keyAngle) or 54
	local v3 = p3.keyColor and p3.keyColor:split(",") or { "218", "196", "144" }
	local Number3: number = p3.fillBrightness and tonumber(p3.fillBrightness) or 1.6
	local Number4: number = p3.fillRange and tonumber(p3.fillRange) or 12
	local Number5: number = p3.fillAngle and tonumber(p3.fillAngle) or 36
	local v4 = p3.fillColor and p3.fillColor:split(",") or { "255", "255", "255" }
	Module.SetupSpotLightsIn3PointLighting({
		keyLight = {
			partCFrame = WorldPoint,
			color = Color3.fromRGB(tonumber(v3[1]), tonumber(v3[2]), (tonumber(v3[3]))),
			brightness = Number,
			range = Number1,
			angle = Number2
		},
		fillLight = {
			partCFrame = WorldPoint1,
			color = Color3.fromRGB(tonumber(v4[1]), tonumber(v4[2]), (tonumber(v4[3]))),
			brightness = Number3,
			range = Number4,
			angle = Number5
		}
	})
end

return Module