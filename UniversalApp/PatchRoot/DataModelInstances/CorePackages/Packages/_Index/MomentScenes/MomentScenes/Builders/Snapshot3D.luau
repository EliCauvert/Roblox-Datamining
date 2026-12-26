-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local _ = require(script.Parent.Parent.Types)
local CameraPathModule = require(script.Parent._Utils.cameraPath)
local CreatePlayheadModule = require(script.Parent._Utils.createPlayhead)
local HideHumanoidNamesModule = require(script.Parent._Utils.hideHumanoidNames)
local LoadSnapshotModule = require(script.loadSnapshot)
local RestoreFaceExpressionsModule = require(script.restoreFaceExpressions)
local SnapshotHeaderModule = require(script.snapshotHeader)
local Subtle = CameraPathModule.resolve("subtle")

local function isCharacter(Model: Model): boolean --[[ Line: 62 | Recovered 1 call inlined by the compiler ]]
	return Model:IsA("Model") and Model:FindFirstChildOfClass("Humanoid") ~= nil
end

local function orbitDistanceFor(CF, List): number
	-- upvalues: isCharacter (copy)
	local Best = -math.huge
	local BestDotProduct: number? = nil
	
	for _, Model in List do
		if isCharacter(Model) then
			local PositionDelta = Model:GetPivot().Position - CF.Position
			local DotProduct: number = PositionDelta:Dot(CF.LookVector)
			
			if DotProduct >= 2 then
				local DotProductRatio = DotProduct / PositionDelta.Magnitude
				
				if Best < DotProductRatio then
					Best = DotProductRatio
					BestDotProduct = DotProduct
				end
			end
		end
	end
	return if BestDotProduct == nil then 14 else math.min(BestDotProduct, 40)
end

local function destroyAll(ExtraRoots) --[[ Line: 92 | Recovered 2 calls inlined by the compiler ]]
	for _, ExtraRoot in ExtraRoots do
		ExtraRoot:Destroy()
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
		else
			if Object:IsA("PVInstance") then
				table.insert(List1, Object)
			else
				warn(`Snapshot3D: skipping snapshot root {Object.Name}, a {Object.ClassName} with no position`)
			end
		end
	end
	if ReadResult == nil then
		error(`Snapshot3D: snapshot has no {SnapshotHeaderModule.HEADER_NAME}`)
	end
	return ReadResult, List1
end

return function(p1)
	-- upvalues: LoadSnapshotModule (copy), readRoots (copy), HideHumanoidNamesModule (copy), RestoreFaceExpressionsModule (copy), orbitDistanceFor (copy), CreatePlayheadModule (copy), CameraPathModule (copy), Subtle (copy), destroyAll (copy)
	local CapturePath = if p1 == nil then nil else p1.capturePath
	
	if typeof(CapturePath) ~= "string" or CapturePath == "" then
		error("Snapshot3D: args.capturePath (the saved screenshot's file path) is required")
	end
	local SnapshotModule = LoadSnapshotModule(CapturePath)
	local Roots = SnapshotModule.Snapshot:GetRoots()
	destroyAll(SnapshotModule.ExtraRoots)
	local Success, Result, Result3 = pcall(readRoots, Roots)
	
	if not Success then
		destroyAll(Roots)
		error(Result, 0)
	end
	local Snapshot3D = Instance.new("Model")
	Snapshot3D.Name = "Snapshot3D"
	local PresentationOrigin = Result.presentationOrigin
	
	for _, Value in Result3 do
		Value:PivotTo(Value:GetPivot() - PresentationOrigin)
		Value.Parent = Snapshot3D
	end
	for _, Root in Roots do
		if Root.Parent ~= Snapshot3D then
			Root:Destroy()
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
		syncVisuals = function(A: number)
			-- upvalues: SceneCamera (copy), CameraPathModule (upval), CameraCFrameDelta (copy), OrbitDistanceForResult (copy), Subtle (upval)
			SceneCamera.CFrame = CameraPathModule.evalAroundCamera(CameraCFrameDelta, OrbitDistanceForResult, Subtle, A % 12 / 12)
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