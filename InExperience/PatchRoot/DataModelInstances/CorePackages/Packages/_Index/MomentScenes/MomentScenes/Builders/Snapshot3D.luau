local _ = require(script.Parent.Parent.Types)
local CameraPathModule = require(script.Parent._Utils.cameraPath)
local CreatePlayheadModule = require(script.Parent._Utils.createPlayhead)
local HideHumanoidNamesModule = require(script.Parent._Utils.hideHumanoidNames)
local LoadSnapshotModule = require(script.loadSnapshot)
local RestoreFaceExpressionsModule = require(script.restoreFaceExpressions)
local SnapshotHeaderModule = require(script.snapshotHeader)
local Subtle = CameraPathModule.resolve("subtle")

local function _(Model: Model): boolean
	return Model:IsA("Model") and Model:FindFirstChildOfClass("Humanoid") ~= nil
end

local function orbitDistanceFor(CF, List): number
	local v1 = -1e999
	local v2: number? = nil
	
	for _, Model in List do
		if Model:IsA("Model") and Model:FindFirstChildOfClass("Humanoid") ~= nil then
			local PositionDelta = Model:GetPivot().Position - CF.Position
			local DotProduct: number = PositionDelta:Dot(CF.LookVector)
			
			if DotProduct >= 2 then
				local DotProductRatio = DotProduct / PositionDelta.Magnitude
				
				if v1 < DotProductRatio then
					v1 = DotProductRatio
					v2 = DotProduct
				end
			end
		end
	end
	return if v2 == nil then 14 else math.min(v2, 40)
end

local _ = function(List)
	for _, value in List do
		value:Destroy()
	end
end

local function readRoots(List)
	-- upvalues: SnapshotHeaderModule (copy)
	local ReadResult = nil
	local List1 = {}
	
	for _, Object in List do
		if SnapshotHeaderModule.isHeader(Object) then
			if ReadResult ~= nil then
				error(`Snapshot3D: snapshot has more than one {SnapshotHeaderModule.HEADER_NAME}`)
			end
			ReadResult = SnapshotHeaderModule.read(Object)
		elseif Object:IsA("PVInstance") then
			table.insert(List1, Object)
		else
			warn(`Snapshot3D: skipping snapshot root {Object.Name}, a {Object.ClassName} with no position`)
		end
	end
	if ReadResult == nil then
		error(`Snapshot3D: snapshot has no {SnapshotHeaderModule.HEADER_NAME}`)
	end
	return ReadResult, List1
end

return function(p1)
	-- upvalues: LoadSnapshotModule (copy), readRoots (copy), HideHumanoidNamesModule (copy), RestoreFaceExpressionsModule (copy), orbitDistanceFor (copy), CreatePlayheadModule (copy), CameraPathModule (copy), Subtle (copy)
	local CapturePath = if p1 == nil then nil else p1.capturePath
	
	if typeof(CapturePath) ~= "string" or CapturePath == "" then
		error("Snapshot3D: args.capturePath (the saved screenshot's file path) is required")
	end
	local SnapshotModule = LoadSnapshotModule(CapturePath)
	local Roots = SnapshotModule.Snapshot:GetRoots()
	
	for _, extraRoot in SnapshotModule.ExtraRoots do
		extraRoot:Destroy()
	end
	local Success, Result, Result3 = pcall(readRoots, Roots)
	
	if not Success then
		for _, root in Roots do
			root:Destroy()
		end
		error(Result, 0)
	end
	local Snapshot3D = Instance.new("Model")
	Snapshot3D.Name = "Snapshot3D"
	local PresentationOrigin = Result.presentationOrigin
	
	for _, value in Result3 do
		value:PivotTo(value:GetPivot() - PresentationOrigin)
		value.Parent = Snapshot3D
	end
	for _, root1 in Roots do
		if root1.Parent ~= Snapshot3D then
			root1:Destroy()
		end
	end
	Snapshot3D.WorldPivot = CFrame.new()
	HideHumanoidNamesModule(Snapshot3D)
	RestoreFaceExpressionsModule(Snapshot3D)
	local CameraCFrameDelta = Result.cameraCFrame - PresentationOrigin
	local OrbitDistanceForResult = orbitDistanceFor(CameraCFrameDelta, Result3)
	local SceneCamera = Instance.new("Camera")
	SceneCamera.Name = "SceneCamera"
	SceneCamera.CameraType = Enum.CameraType.Scriptable
	SceneCamera.FieldOfView = Result.fieldOfView
	SceneCamera.Focus = CFrame.new(CameraCFrameDelta.Position + CameraCFrameDelta.LookVector * OrbitDistanceForResult)
	SceneCamera.Parent = Snapshot3D
	local PlayheadModule = CreatePlayheadModule({
		root = Snapshot3D,
		getDuration = function(): number
			return 12
		end,
		syncVisuals = function(p2: number)
			-- upvalues: SceneCamera (copy), CameraPathModule (upval), CameraCFrameDelta (copy), OrbitDistanceForResult (copy), Subtle (upval)
			SceneCamera.CFrame = CameraPathModule.evalAroundCamera(CameraCFrameDelta, OrbitDistanceForResult, Subtle, p2 % 12 / 12)
		end
	})
	
	return {
		root = Snapshot3D,
		camera = SceneCamera,
		playhead = PlayheadModule,
		capabilities = { canUserToggle = true, hasDuration = true },
		dispose = PlayheadModule.dispose
	}
end