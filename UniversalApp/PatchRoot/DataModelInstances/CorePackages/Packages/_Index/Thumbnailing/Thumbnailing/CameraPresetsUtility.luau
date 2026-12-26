-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local CameraUtilityModule = require(script.Parent.CameraUtility)
local CFrameUtilityModule = require(script.Parent.CFrameUtility)
local CharacterUtilityModule = require(script.Parent.CharacterUtility)
local MannequinUtilityModule = require(script.Parent.MannequinUtility)
local CameraPresetHeadshotExtentScaleHundredths = game:DefineFastInt("CameraPresetHeadshotExtentScaleHundredths", 130)

local function getTorsoOrUpperTorso(Object) --[[ Line: 18 | Recovered 2 calls inlined by the compiler ]]
	return Object:FindFirstChild("Torso") or Object:FindFirstChild("UpperTorso")
end

local function getMannequinBodyParts(Object, Humanoid: Humanoid)
	-- upvalues: MannequinUtilityModule (copy)
	local Children = {}
	
	if Humanoid.RigType == Enum.HumanoidRigType.R6 then
		for ChildName, _ in MannequinUtilityModule.CharacterPartNames.R6 do
			if ChildName ~= "CharacterMesh" and ChildName ~= "HumanoidRootPart" then
				table.insert(Children, (Object:FindFirstChild(ChildName)))
			end
		end
		return Children
	else
		if Humanoid.RigType == Enum.HumanoidRigType.R15 then
			for ChildName, _ in MannequinUtilityModule.CharacterPartNames.R15 do
				if ChildName ~= "HumanoidRootPart" then
					table.insert(Children, (Object:FindFirstChild(ChildName)))
				end
			end
		end
		return Children
	end
end

local Module = {
	GOLDEN_RATIO = game:DefineFastInt("AvatarGoldenRatio", 618) / 1000,
	UPVECTOR_ORENTATION_TRESHOLD = game:DefineFastInt("UpVectorOrentationThreshold1", -60) / 100,
	AVATAR_ROTATION_DEGREE = game:DefineFastInt("LookAvatarRotationDegree1", 23),
	GetCharacterTorsoCFrame = function(p1)
		-- upvalues: getTorsoOrUpperTorso (copy)
		return getTorsoOrUpperTorso(p1).CFrame
	end
}

function Module.GetFullBodyCameraCFrame(Object, Callback: () -> (), p1, p2, p3)
	-- upvalues: Module (copy), getMannequinBodyParts (copy), CharacterUtilityModule (copy), CameraUtilityModule (copy), getTorsoOrUpperTorso (copy)
	local p4 = p2 or 56
	local p5 = p3 or Module.GetCharacterTorsoCFrame(Object)
	local LookVector = p5.LookVector
	
	if type(Callback) == "function" then
		Callback()
	end
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	
	if not Humanoid then return end
	local MannequinBodyParts = getMannequinBodyParts(Object, Humanoid)
	local _CFrame = getTorsoOrUpperTorso(Object).CFrame
	local UpVector = _CFrame.UpVector
	local Rx, Ry, Rz = Object:FindFirstChild("Head").CFrame:ToEulerAnglesXYZ()
	
	if p1 then
		Object:PivotTo(p5 * CFrame.Angles(0, math.rad(Module.AVATAR_ROTATION_DEGREE * -1), 0))
	end
	local BodyPartsExtents, BodyPartsExtents2 = CharacterUtilityModule.CalculateBodyPartsExtents(_CFrame, MannequinBodyParts)
	local Tangent = math.tan((math.rad(p4 / 2)))
	local Interpolated = BodyPartsExtents:Lerp(BodyPartsExtents2, Module.GOLDEN_RATIO)
	local Interpolated1 = BodyPartsExtents:Lerp(BodyPartsExtents2, 0.5)
	local _Vector3 = Vector3.new(Interpolated1.X, Interpolated.Y, Interpolated1.Z)
	local v1 = _CFrame:PointToWorldSpace(_Vector3)
	local NewPosition = _CFrame - _CFrame.Position + v1
	
	if not p1 then
		local _CFrame1 = CFrame.fromEulerAnglesXYZ(Rx, Ry, Rz)
		NewPosition = _CFrame1 - _CFrame1.Position + v1
	end
	local Largest = math.max(_Vector3.X - BodyPartsExtents.X, _Vector3.Y - BodyPartsExtents.Y)
	local Largest1 = math.max(BodyPartsExtents2.X - _Vector3.X, BodyPartsExtents2.Y - _Vector3.Y)
	local LargestRatio = Largest * CameraUtilityModule.DefaultBodyMarginScale / Tangent
	local LargestRatio1 = Largest1 * CameraUtilityModule.DefaultBodyMarginScale / Tangent
	local Largest2: number = LargestRatio
	local IsXBelow = UpVector.X < Module.UPVECTOR_ORENTATION_TRESHOLD
	
	if UpVector.Y < Module.UPVECTOR_ORENTATION_TRESHOLD or IsXBelow then
		Largest2 = math.max(LargestRatio, LargestRatio1)
	end
	return CameraUtilityModule.GetCameraCFrame(NewPosition, Largest2 * CameraUtilityModule.DistanceScaleForFullBody * LookVector)
end

Module.GetCameraCFrame_ForAvatarR15Action_LookAtGoldenRatioOfTheHumanoid = Module.GetFullBodyCameraCFrame

function Module.GetHeadshotCameraCFrame(Object, Callback: () -> (), p1, p2)
	-- upvalues: Module (copy), CFrameUtilityModule (copy), CharacterUtilityModule (copy), CameraUtilityModule (copy), CameraPresetHeadshotExtentScaleHundredths (copy)
	local p3 = p2 or 30
	
	if type(Callback) == "function" then
		Callback()
	end
	if p1 then
		Object:PivotTo(Module.GetCharacterTorsoCFrame(Object) * CFrame.Angles(0, math.rad(Module.AVATAR_ROTATION_DEGREE * -1), 0))
	end
	local Head = Object:FindFirstChild("Head")
	
	if not Head then
		error("Character is missing a Head, cannot apply upper body camera preset.")
	end
	local HeadCFrame = Head.CFrame
	local FaceFrontAttachment = Head:FindFirstChild("FaceFrontAttachment")
	
	if FaceFrontAttachment then
		HeadCFrame = FaceFrontAttachment.WorldCFrame
	end
	local TargetCFrame = CFrameUtilityModule.CalculateTargetCFrame(HeadCFrame)
	local HeadExtents, HeadExtents2 = CharacterUtilityModule.CalculateHeadExtents(Object, TargetCFrame)
	CameraUtilityModule.SetupCamera(CameraUtilityModule.CreateThumbnailCamera(), {
		extentScale = CameraPresetHeadshotExtentScaleHundredths / 100,
		maxExtent = HeadExtents2,
		minExtent = HeadExtents,
		optCameraXRot = CameraUtilityModule.XRotForCloseup,
		optFieldOfView = p3,
		targetCFrame = TargetCFrame
	})
end

return Module