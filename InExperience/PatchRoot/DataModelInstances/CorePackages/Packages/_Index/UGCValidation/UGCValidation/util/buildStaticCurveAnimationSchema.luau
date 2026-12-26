-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Parent = script.Parent.Parent
local AssetCalculatorModule = require(Parent.util.AssetCalculator)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)
local Names = {
	"ChinRaiserUpperLip", "ChinRaiser", "FlatPucker", "Funneler", "LowerLipSuck",
	"LipPresser", "LipsTogether", "MouthLeft", "MouthRight", "Pucker",
	"UpperLipSuck", "LeftCheekPuff", "LeftDimpler", "LeftLipCornerDown",
	"LeftLowerLipDepressor", "LeftLipCornerPuller", "LeftLipStretcher",
	"LeftUpperLipRaiser", "RightCheekPuff", "RightDimpler", "RightLipCornerDown",
	"RightLowerLipDepressor", "RightLipCornerPuller", "RightLipStretcher",
	"RightUpperLipRaiser", "JawDrop", "JawLeft", "JawRight", "Corrugator",
	"LeftBrowLowerer", "LeftOuterBrowRaiser", "LeftNoseWrinkler",
	"LeftInnerBrowRaiser", "RightBrowLowerer", "RightOuterBrowRaiser",
	"RightInnerBrowRaiser", "RightNoseWrinkler", "EyesLookDown", "EyesLookLeft",
	"EyesLookUp", "EyesLookRight", "LeftCheekRaiser", "LeftEyeUpperLidRaiser",
	"LeftEyeClosed", "RightCheekRaiser", "RightEyeUpperLidRaiser",
	"RightEyeClosed", "TongueDown", "TongueOut", "TongueUp"
}
local Config = {
	Head = { "Spine", "Chest" },
	LeftUpperArm = { "Spine", "Chest", "LeftClavicle" },
	RightUpperArm = { "Spine", "Chest", "RightClavicle" }
}

local function buildPositionCurveSchema()
	return {
		ClassName = "Vector3Curve",
		Name = "Position",
		_optional = true,
		_children = {
			{ ClassName = "FloatCurve", Name = "X", _optional = true },
			{ ClassName = "FloatCurve", Name = "Y", _optional = true },
			{ ClassName = "FloatCurve", Name = "Z", _optional = true }
		}
	}
end

local function buildRotationCurveSchema()
	return {
		ClassName = "EulerRotationCurve",
		Name = "Rotation",
		_optional = true,
		_children = {
			{ ClassName = "FloatCurve", Name = "X", _optional = true },
			{ ClassName = "FloatCurve", Name = "Y", _optional = true },
			{ ClassName = "FloatCurve", Name = "Z", _optional = true }
		}
	}
end

local function buildFaceControlsSchema()
	-- upvalues: Names (copy)
	local _children = {}
	
	for _, Name in Names do
		table.insert(_children, { ClassName = "FloatCurve", _optional = true, Name = Name })
	end
	return {
		ClassName = "Folder",
		Name = "FaceControls",
		_optional = true,
		_children = _children
	}
end

local function convertBoneSchemaToChildren(AvatarBoneSchema, p1)
	-- upvalues: buildPositionCurveSchema (copy), buildRotationCurveSchema (copy), convertBoneSchemaToChildren (copy)
	local List = {}
	
	for Name, Bone in AvatarBoneSchema do
		if Bone.ClassName == "Bone" then
			local List1 = {}
			table.insert(List1, (buildPositionCurveSchema()))
			table.insert(List1, (buildRotationCurveSchema()))
			
			if Bone._children then
				for _, Value in convertBoneSchemaToChildren(Bone._children, p1) do
					table.insert(List1, Value)
				end
			end
			if p1 and p1[Name] then
				for _, Value1 in p1[Name] do
					table.insert(List1, Value1)
				end
			end
			table.insert(List, {
				ClassName = "Folder",
				_optional = true,
				Name = Name,
				_children = List1
			})
		end
	end
	return List
end

local _ = nil

local function v10(Name, List)
	-- upvalues: buildPositionCurveSchema (copy), buildRotationCurveSchema (copy), AssetCalculatorModule (copy), v10 (ref), R15plusUtilsModule (copy), Config (copy), convertBoneSchemaToChildren (copy), buildFaceControlsSchema (copy)
	local List1 = {}
	table.insert(List1, (buildPositionCurveSchema()))
	table.insert(List1, (buildRotationCurveSchema()))
	local BodyPartsToParents = AssetCalculatorModule.getBodyPartsToParents()
	local T = {}
	
	for _, Value in List do
		local List2 = {}
		
		for i, BodyPartsToParent in BodyPartsToParents do
			if BodyPartsToParent == Value then
				table.insert(List2, i)
			end
		end
		T[Value] = v10(Value, List2)
	end
	for _, Value in List do
		table.insert(List1, T[Value])
	end
	local AvatarBoneSchema = R15plusUtilsModule.getAvatarBoneSchema(Name)
	
	if next(AvatarBoneSchema) ~= nil then
		local T1 = {}
		
		if Name == "UpperTorso" then
			for i, Value1 in Config do
				if T[i] then
					for _, Value2 in Value1 do
						if not T1[Value2] then
							T1[Value2] = {}
						end
						table.insert(T1[Value2], T[i])
					end
				end
			end
		end
		for _, Value3 in convertBoneSchemaToChildren(AvatarBoneSchema, T1) do
			table.insert(List1, Value3)
		end
	end
	if Name == "Head" then
		table.insert(List1, (buildFaceControlsSchema()))
	end
	return {
		ClassName = "Folder",
		_optional = true,
		Name = Name,
		_children = List1
	}
end

local function buildSchema()
	-- upvalues: AssetCalculatorModule (copy), v10 (ref)
	local List = {}
	
	for i, Value in AssetCalculatorModule.getBodyPartsToParents() do
		if Value == "LowerTorso" then
			table.insert(List, i)
		end
	end
	return {
		ClassName = "CurveAnimation",
		_children = {
			{ ClassName = "AnimationRigData" },
			{ ClassName = "MarkerCurve", _optional = true },
			{
				ClassName = "Folder",
				Name = "HumanoidRootPart",
				_children = { (v10("LowerTorso", List)) }
			}
		}
	}
end

return (buildSchema())