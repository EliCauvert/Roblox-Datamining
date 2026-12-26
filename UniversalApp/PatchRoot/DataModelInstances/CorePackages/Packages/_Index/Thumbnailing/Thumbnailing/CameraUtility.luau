-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local CFrameUtilityModule = require(script.Parent.CFrameUtility)
local VectorUtilityModule = require(script.Parent.VectorUtility)
local CharacterUtilityModule = require(script.Parent.CharacterUtility)
local _CFrame = CFrame.fromEulerAnglesYXZ(-0.3490658503988659, 0.3490658503988659, 0)
local _CFrame1 = CFrame.fromEulerAnglesYXZ(-0.3490658503988659, -0.3490658503988659, 0)
local _CFrame2 = CFrame.Angles(0.4363323129985824, 0.4363323129985824, 0)
local _CFrame3 = CFrame.Angles(0, math.pi / 2, 0)
local _CFrame4 = CFrame.Angles(0, -(math.pi / 2), 0)
local Module = {
	DefaultHeadMarginScale = 1.1,
	DefaultBodyMarginScale = 1.1,
	DefaultBodyPartMarginScale = 1.2,
	XRotForFullBody = 15,
	XRotForCloseup = 0,
	DistanceScaleForFullBody = 1,
	GetCameraCFrame = function(AdjustTargetCFrameWithExtentsResult, Vector3FromXYRotPlusDistanceResult): CFrame
		return CFrame.lookAt(AdjustTargetCFrameWithExtentsResult * Vector3FromXYRotPlusDistanceResult, AdjustTargetCFrameWithExtentsResult.Position)
	end,
	CreateThumbnailCamera = function()
		local ThumbnailCamera = Instance.new("Camera")
		ThumbnailCamera.Name = "ThumbnailCamera"
		ThumbnailCamera.CameraType = Enum.CameraType.Scriptable
		ThumbnailCamera.Parent = workspace:GetChildren()[1]
		
		return ThumbnailCamera
	end,
	CalculateBaseDistanceToCamera = function(Radians: number, MinExtent, MaxExtent, ExtentScale)
		return math.max((MaxExtent.X - MinExtent.X) / 2, (MaxExtent.Y - MinExtent.Y) / 2) * ExtentScale / math.tan(Radians / 2)
	end
}

function Module.SetupCamera(Camera: Camera, p1)
	-- upvalues: Module (copy), CFrameUtilityModule (copy), VectorUtilityModule (copy)
	if p1.optFieldOfView then
		Camera.FieldOfView = p1.optFieldOfView
	end
	local BaseDistanceToCamera = Module.CalculateBaseDistanceToCamera(math.rad(p1.optFieldOfViewForDistanceScale or Camera.FieldOfView), p1.minExtent, p1.maxExtent, p1.extentScale)
	
	if p1.optCameraDistanceScale then
		BaseDistanceToCamera *= p1.optCameraDistanceScale
	end
	local AdjustTargetCFrameWithExtentsResult = CFrameUtilityModule.AdjustTargetCFrameWithExtents(p1.targetCFrame, p1.minExtent, p1.maxExtent)
	Camera.CFrame = Module.GetCameraCFrame(AdjustTargetCFrameWithExtentsResult, (VectorUtilityModule.Vector3FromXYRotPlusDistance(p1.optCameraXRot or 0, p1.optCameraYRot or 0, BaseDistanceToCamera)))
end

function Module.SetupBodyPartCamera(Object, p1, ChildNames, Camera)
	-- upvalues: _CFrame1 (copy), _CFrame (copy), CharacterUtilityModule (copy), Module (copy)
	local Children = {}
	
	if #ChildNames > 0 then
		for _, ChildName in pairs(ChildNames) do
			local Child = Object:FindFirstChild(ChildName, true)
			
			if Child then
				table.insert(Children, Child)
			end
		end
	end
	local TargetCFrame = (if p1 then _CFrame1 else _CFrame) * Object:FindFirstChild("HumanoidRootPart").CFrame
	local BodyPartsExtents, BodyPartsExtents2 = CharacterUtilityModule.CalculateBodyPartsExtents(TargetCFrame, Children)
	Module.SetupCamera(Camera, {
		optFieldOfView = 30,
		targetCFrame = TargetCFrame,
		minExtent = BodyPartsExtents,
		maxExtent = BodyPartsExtents2,
		extentScale = Module.DefaultBodyPartMarginScale
	})
end

function Module.SetupHeadCamera(Object, Camera)
	-- upvalues: CFrameUtilityModule (copy), CharacterUtilityModule (copy), Module (copy)
	local TargetCFrame = CFrameUtilityModule.CalculateTargetCFrame(Object:FindFirstChild("Head").CFrame)
	local ScaledTargetCFrame = CFrame.fromEulerAnglesYXZ(0.2617993877991494, math.pi / 6, 0) * TargetCFrame
	local HeadExtents, HeadExtents2 = CharacterUtilityModule.CalculateHeadExtents(Object, ScaledTargetCFrame)
	Module.SetupCamera(Camera, {
		optFieldOfView = 30,
		extentScale = 1.1,
		targetCFrame = ScaledTargetCFrame,
		minExtent = HeadExtents,
		maxExtent = HeadExtents2
	})
end

local function isLeftShoe(Object): boolean --[[ Line: 224 | Recovered 2 calls inlined by the compiler ]]
	local MeshPart = Object:FindFirstChildWhichIsA("MeshPart")
	
	if MeshPart then
		assert(MeshPart, "Assert handle is not nil to silence type checker")
		
		return MeshPart:FindFirstChild("LeftFootAttachment") ~= nil
	else
		return false
	end
end

local function isRightShoe(Object): boolean --[[ Line: 233 | Recovered 2 calls inlined by the compiler ]]
	local MeshPart = Object:FindFirstChildWhichIsA("MeshPart")
	
	if MeshPart then
		assert(MeshPart, "Assert handle is not nil to silence type checker")
		
		return MeshPart:FindFirstChild("RightFootAttachment") ~= nil
	else
		return false
	end
end

local function getAccessoryAngle(p2) --[[ Line: 242 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: _CFrame3 (copy), _CFrame4 (copy), _CFrame2 (copy), isLeftShoe (copy), isRightShoe (copy)
	local IsLeftShoe: boolean = isLeftShoe(p2)
	if IsLeftShoe then
		return _CFrame3
	end
	local IsRightShoe: boolean = isRightShoe(p2)
	return if IsRightShoe then _CFrame4 else _CFrame2
end

function Module.SetupAccessoryCamera(Object, Camera)
	-- upvalues: _CFrame3 (copy), _CFrame4 (copy), _CFrame2 (copy), CharacterUtilityModule (copy), Module (copy), isLeftShoe (copy), isRightShoe (copy), getAccessoryAngle (copy)
	local Children = Object:GetChildren()
	assert(#Children == 1, "Assert SetupMeshPartAccessoryCamera accessoryModel only has accessory as a child.")
	local Child = Children[1]
	local Handle = Child:FindFirstChild("Handle")
	assert(Handle, "Assert Accessory has handle for camera setup.")
	Handle.CFrame = CFrame.new()
	local HandleCFrame = Handle.CFrame
	local AccessoryAngle = getAccessoryAngle(Child)
	local ScaledHandleCFrame = HandleCFrame * AccessoryAngle
	local ModelExtents, ModelExtents2 = CharacterUtilityModule.CalculateModelExtents(Object, ScaledHandleCFrame)
	Module.SetupCamera(Camera, {
		optFieldOfView = 20,
		extentScale = 1.1,
		targetCFrame = ScaledHandleCFrame,
		minExtent = ModelExtents,
		maxExtent = ModelExtents2
	})
end

return Module