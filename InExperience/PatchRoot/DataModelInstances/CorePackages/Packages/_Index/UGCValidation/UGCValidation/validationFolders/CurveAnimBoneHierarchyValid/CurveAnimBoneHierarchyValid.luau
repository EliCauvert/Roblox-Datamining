-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local CurveAnimationHierarchyUtilsModule = require(Parent.util.CurveAnimationHierarchyUtils)
local CurveAnimBoneHierarchyUtilsModule = require(Parent.util.CurveAnimBoneHierarchyUtils)
local GetFFlagUGCValidateRestrictNumFaceControlsModule = require(Parent.flags.getFFlagUGCValidateRestrictNumFaceControls)
local GetFIntUGCValidateMaxTotalFaceControlsModule = require(Parent.flags.getFIntUGCValidateMaxTotalFaceControls)
local Categories = {
	ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION,
	ValidationEnumsModule.UploadCategory.ANIMATION
}
local RequiredData = { ValidationEnumsModule.SharedDataMember.curveAnimations }
local ConditionalData = { ValidationEnumsModule.SharedDataMember.curveAnimBoneData }
local PrereqTests = {
	ValidationEnumsModule.ValidationModule.CurveAnimDataAvailable
}

local function buildAcceptableForFolder(Object, p1)
	-- upvalues: CurveAnimBoneHierarchyUtilsModule (copy), CurveAnimationHierarchyUtilsModule (copy)
	if CurveAnimBoneHierarchyUtilsModule.isBoneFolderName(Object.Name) then
		local List = {}
		local ChildBoneNames = CurveAnimBoneHierarchyUtilsModule.getChildBoneNames(Object.Name)
		
		for _, ChildBoneName in ChildBoneNames do
			table.insert(List, { ClassName = "Folder", Name = ChildBoneName })
		end
		local Flag = false
		
		if #ChildBoneNames == 1 then
			local ChildBoneName1 = ChildBoneNames[1]
			
			for _, Folder in Object:GetChildren() do
				if Folder:IsA("Folder") and Folder.Name == ChildBoneName1 then
					Flag = true
					break
				end
			end
		end
		if not Flag then
			for _, Value in CurveAnimationHierarchyUtilsModule.calculateAcceptableChildBodyPartFolders(p1) do
				table.insert(List, Value)
			end
		end
		table.insert(List, { ClassName = "Vector3Curve", Name = "Position" })
		table.insert(List, { ClassName = "EulerRotationCurve", Name = "Rotation" })
		
		return List
	else
		local AcceptableChildBodyPartFolders = CurveAnimationHierarchyUtilsModule.calculateAcceptableChildBodyPartFolders(Object.Name)
		
		for _, Name in CurveAnimBoneHierarchyUtilsModule.getRootBoneNamesForBodyPart(Object.Name) do
			table.insert(AcceptableChildBodyPartFolders, { ClassName = "Folder", Name = Name })
		end
		if Object.Name == CurveAnimationHierarchyUtilsModule.humanoidRootPartName then
			return AcceptableChildBodyPartFolders
		end
		table.insert(AcceptableChildBodyPartFolders, { ClassName = "Vector3Curve", Name = "Position" })
		table.insert(AcceptableChildBodyPartFolders, { ClassName = "EulerRotationCurve", Name = "Rotation" })
		
		if Object.Name == "Head" then
			table.insert(AcceptableChildBodyPartFolders, {
				ClassName = "Folder",
				Name = CurveAnimationHierarchyUtilsModule.FaceControlsName
			})
		end
		return AcceptableChildBodyPartFolders
	end
end

local function getFirstUnacceptableChildDetail(Object, List): string?
	if not Object then
		return nil
	end
	local Flag = nil
	for _, Child in Object:GetChildren() do
		Flag = false
		
		for i, Value in List do
			if Value.ClassName == Child.ClassName and Value.Name == Child.Name then
				table.remove(List, i)
				Flag = true
				break
			end
		end
		if not Flag then
			return `unexpected {Child.ClassName} '{Child.Name}'`
		end
	end
	return nil
end

local function validateFolderStructure(Object, p2, p3)
	-- upvalues: buildAcceptableForFolder (copy), getFirstUnacceptableChildDetail (copy), CurveAnimationHierarchyUtilsModule (copy), GetFFlagUGCValidateRestrictNumFaceControlsModule (copy), GetFIntUGCValidateMaxTotalFaceControlsModule (copy)
	local FirstUnacceptableChildDetail = getFirstUnacceptableChildDetail(Object, (buildAcceptableForFolder(Object, p3)))
	
	if FirstUnacceptableChildDetail then
		return `{FirstUnacceptableChildDetail} under '{p4}'`
	end
	local AcceptableCurveChildrenArray = CurveAnimationHierarchyUtilsModule.calculateAcceptableCurveChildrenArray()
	local Position = Object:FindFirstChild("Position")
	
	if not CurveAnimationHierarchyUtilsModule.areChildrenAcceptable(Position, AcceptableCurveChildrenArray) then
		return `unexpected child under '{p4}/Position'`
	end
	local AcceptableCurveChildrenArray1 = CurveAnimationHierarchyUtilsModule.calculateAcceptableCurveChildrenArray()
	local Rotation = Object:FindFirstChild("Rotation")
	
	if not CurveAnimationHierarchyUtilsModule.areChildrenAcceptable(Rotation, AcceptableCurveChildrenArray1) then
		return `unexpected child under '{p4}/Rotation'`
	end
	local FaceControlsName = Object:FindFirstChild(CurveAnimationHierarchyUtilsModule.FaceControlsName)
	
	if FaceControlsName then
		local Children = FaceControlsName:GetChildren()
		
		if GetFFlagUGCValidateRestrictNumFaceControlsModule() and GetFIntUGCValidateMaxTotalFaceControlsModule() < #Children then
			return `FaceControls under '{p4}' exceeds max count ({#Children})`
		end
		for _, FloatCurve in Children do
			if not FloatCurve:IsA("FloatCurve") then
				return `unexpected {FloatCurve.ClassName} '{FloatCurve.Name}' under '{p4}/FaceControls'`
			end
		end
	end
	return if CurveAnimationHierarchyUtilsModule.containsGrandChildren(Position) then `'{p4}/Position' contains unexpected grandchildren` elseif CurveAnimationHierarchyUtilsModule.containsGrandChildren(Rotation) then `'{p4}/Rotation' contains unexpected grandchildren` elseif CurveAnimationHierarchyUtilsModule.containsGrandChildren(FaceControlsName) then `'{p4}/FaceControls' contains unexpected grandchildren` else nil
end

local function validateHierarchyTree(Folder, Name, Name1, p4)
	-- upvalues: validateFolderStructure (copy), ErrorSourceStringsModule (copy), CurveAnimationHierarchyUtilsModule (copy), CurveAnimBoneHierarchyUtilsModule (copy), validateHierarchyTree (copy)
	local ValidateFolderStructureResult = validateFolderStructure(Folder, Name, Name1)
	
	if ValidateFolderStructureResult then
		p4:fail(ErrorSourceStringsModule.Keys.CurveAnim_InvalidBodyPartHierarchyDetail, {
			folderName = Folder.Name,
			detail = ValidateFolderStructureResult
		})
		
		return
	end
	for _, Folder1 in Folder:GetChildren() do
		if Folder1:IsA("Folder") and Folder1.Name ~= CurveAnimationHierarchyUtilsModule.FaceControlsName then
			local Name2 = if CurveAnimBoneHierarchyUtilsModule.isBoneFolderName(Folder1.Name) then Name1 else Folder1.Name
			validateHierarchyTree(Folder1, `{Name}/{Folder1.Name}`, Name2, p4)
		end
	end
end

return {
	categories = Categories,
	requiredData = RequiredData,
	conditionalData = ConditionalData,
	expectedFailures = {},
	prereqTests = PrereqTests,
	run = function(p5, p6)
		-- upvalues: CurveAnimationHierarchyUtilsModule (copy), validateHierarchyTree (copy)
		for _, CurveAnimation in p6.curveAnimations do
			local BodyPartFolderRoots = {}
			local BodyPartFolderRoot = CurveAnimationHierarchyUtilsModule.getBodyPartFolderRoot(CurveAnimation)
			
			if BodyPartFolderRoot then
				table.insert(BodyPartFolderRoots, BodyPartFolderRoot)
			end
			for _, BodyPartFolderRoot1 in BodyPartFolderRoots do
				if CurveAnimationHierarchyUtilsModule.isBodyPartFolderNameValid(BodyPartFolderRoot1.Name) then
					validateHierarchyTree(BodyPartFolderRoot1, BodyPartFolderRoot1.Name, BodyPartFolderRoot1.Name, p5)
				end
			end
		end
	end
}