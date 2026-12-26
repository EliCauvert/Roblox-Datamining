-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local AssetCalculatorModule = require(Parent.util.AssetCalculator)
local CurveAnimationHierarchyUtilsModule = require(Parent.util.CurveAnimationHierarchyUtils)
local RigBuilderModule = require(Parent.util.RigBuilder)
local GetFIntUGCValidateMaxAnimationFPSModule = require(Parent.flags.getFIntUGCValidateMaxAnimationFPS)
local FaceControlsName = CurveAnimationHierarchyUtilsModule.FaceControlsName

local function hasFloatCurveKeys(Object)
	local X = Object:FindFirstChild("X")
	local Y = Object:FindFirstChild("Y")
	local Z = Object:FindFirstChild("Z")
	local IsFloatCurve = if X then X:IsA("FloatCurve") and #X:GetKeys() > 0 else false
	
	if not IsFloatCurve then
		IsFloatCurve = if Y then Y:IsA("FloatCurve") and #Y:GetKeys() > 0 else false
		
		if not IsFloatCurve then
			if Z then
				IsFloatCurve = Z:IsA("FloatCurve")
				
				if IsFloatCurve then
					return #Z:GetKeys() > 0
				end
			else
				IsFloatCurve = false
			end
		end
	end
	return IsFloatCurve
end

local function hasPositionKeys(Vector3Curve) --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: hasFloatCurveKeys (copy)
	return if Vector3Curve and Vector3Curve:IsA("Vector3Curve") then hasFloatCurveKeys(Vector3Curve) else false
end

local function hasRotationKeys(EulerRotationCurve) --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: hasFloatCurveKeys (copy)
	return if EulerRotationCurve and EulerRotationCurve:IsA("EulerRotationCurve") then hasFloatCurveKeys(EulerRotationCurve) else false
end

return {
	calculateAnimFramesAtOrigin = function(p1)
		-- upvalues: GetFIntUGCValidateMaxAnimationFPSModule (copy), CurveAnimationHierarchyUtilsModule (copy), hasFloatCurveKeys (copy), ConstantsModule (copy), FaceControlsName (copy), RigBuilderModule (copy), AssetCalculatorModule (copy), hasPositionKeys (copy), hasRotationKeys (copy)
		local A = 1 / GetFIntUGCValidateMaxAnimationFPSModule()
		
		local function getCurveTracks()
			-- upvalues: CurveAnimationHierarchyUtilsModule (upval), p1 (copy), hasFloatCurveKeys (upval), ConstantsModule (upval), FaceControlsName (upval), hasPositionKeys (upval), hasRotationKeys (upval)
			local T = {}
			local BodyPartFolderRoot = CurveAnimationHierarchyUtilsModule.getBodyPartFolderRoot(p1)
			assert(BodyPartFolderRoot, "CurveAnimation must have one and only one body part Folder child or HumanoidRootPart child.")
			local Descendants = BodyPartFolderRoot:GetDescendants()
			table.insert(Descendants, BodyPartFolderRoot)
			
			for _, Folder in Descendants do
				if Folder:IsA("Folder") and CurveAnimationHierarchyUtilsModule.getBodyPartToParentMap()[Folder.Name] then
					local Position = Folder:FindFirstChild("Position")
					local Rotation = Folder:FindFirstChild("Rotation")
					local Name = Folder.Name
					local HasPositionKeys = hasPositionKeys(Position)
					local Position1 = if HasPositionKeys then Position else nil
					local HasRotationKeys = hasRotationKeys(Rotation)
					T[Name] = {
						pos = Position1,
						rot = if HasRotationKeys then Rotation else nil,
						faceControls = if Folder.Name == ConstantsModule.NAMED_R15_BODY_PARTS.Head then Folder:FindFirstChild(FaceControlsName) else nil
					}
				end
			end
			return T
		end
		
		local function calculateCurveAnimLength(List): number
			local Largest = -1
			
			local function getMaxTimeFromFloatCurveChildren(FaceControls)
				-- upvalues: Largest (ref)
				if not FaceControls then return end
				for _, FloatCurve in FaceControls:GetChildren() do
					if FloatCurve:IsA("FloatCurve") then
						for _, Key in FloatCurve:GetKeys() do
							Largest = math.max(Largest, Key.Time)
						end
					end
				end
			end
			
			for _, Value in List do
				getMaxTimeFromFloatCurveChildren(Value.pos)
				getMaxTimeFromFloatCurveChildren(Value.rot)
				getMaxTimeFromFloatCurveChildren(Value.faceControls)
			end
			return Largest
		end
		
		local function calculateTransformsAtTime(p2, List)
			local T = {}
			
			for i, Value in List do
				local _Vector3 = if Value.pos then Vector3.new(unpack(Value.pos:GetValueAtTime(p2))) else Vector3.new(0, 0, 0)
				T[i] = (if Value.rot then Value.rot:GetRotationAtTime(p2) else CFrame.new()) + _Vector3
			end
			return T
		end
		
		local function calculatePositionMagnitudeResultsAtTime(p3, List)
			local Magnitudes = {}
			
			for i, Value in List do
				if Value.pos then
					Magnitudes[i] = Vector3.new(unpack(Value.pos:GetValueAtTime(p3))).Magnitude
				end
			end
			return Magnitudes
		end
		
		local DefaultCharacter = RigBuilderModule.createDefaultCharacter(false)
		local T = {}
		
		for _, Child in DefaultCharacter:GetChildren() do
			if CurveAnimationHierarchyUtilsModule.isBodyPartFolderNameValid(Child.Name) then
				T[Child.Name] = Child
			end
		end
		local CurveTracks = getCurveTracks()
		local CurveAnimLength: number = calculateCurveAnimLength(CurveTracks)
		local AllTransformsForFullBodies = {}
		local List = {}
		
		local function addData(Total) --[[ Line: 149 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: calculateTransformsAtTime (copy), CurveTracks (copy), AssetCalculatorModule (upval), T (copy), AllTransformsForFullBodies (copy), List (copy), calculatePositionMagnitudeResultsAtTime (copy)
			table.insert(AllTransformsForFullBodies, (AssetCalculatorModule.calculateAllTransformsForFullBody(T, (calculateTransformsAtTime(Total, CurveTracks)))))
			table.insert(List, (calculatePositionMagnitudeResultsAtTime(Total, CurveTracks)))
		end
		
		local Total = 0
		while Total <= CurveAnimLength do
			addData(Total)
			Total += A
		end
		if CurveAnimLength >= 0 then
			addData(CurveAnimLength)
		end
		DefaultCharacter:Destroy()
		
		return AllTransformsForFullBodies, CurveAnimLength, List, CurveTracks
	end
}