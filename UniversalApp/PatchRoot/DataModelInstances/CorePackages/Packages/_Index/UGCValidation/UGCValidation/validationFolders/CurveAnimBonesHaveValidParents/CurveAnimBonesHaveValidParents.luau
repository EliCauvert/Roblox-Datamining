-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)
local CurveAnimBoneHierarchyUtilsModule = require(Parent.util.CurveAnimBoneHierarchyUtils)
local Categories = {
	ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION,
	ValidationEnumsModule.UploadCategory.ANIMATION
}
local RequiredData = { ValidationEnumsModule.SharedDataMember.curveAnimations }
local ConditionalData = { ValidationEnumsModule.SharedDataMember.curveAnimBoneData }
local PrereqTests = {
	ValidationEnumsModule.ValidationModule.CurveAnimDataAvailable
}
local List = {
	"Head", "UpperTorso", "LeftFoot", "RightFoot", "LeftHand", "RightHand"
}
local v1 = nil

local function getParentMap()
	-- upvalues: v1 (ref), List (copy), R15plusUtilsModule (copy)
	if v1 then
		return v1
	end
	local T = {}
	
	for _, Value in List do
		local SchemaFlatHierarchyList = R15plusUtilsModule.getSchemaFlatHierarchyList(R15plusUtilsModule.getAvatarBoneSchema(Value), { Value })
		
		for i, Bone in SchemaFlatHierarchyList do
			if Bone.ClassName == "Bone" then
				local Path = Bone.path
				local PathEntry = Path[#Path - 1]
				local SchemaFlatHierarchy = SchemaFlatHierarchyList[PathEntry]
				
				if SchemaFlatHierarchy and SchemaFlatHierarchy.ClassName == "Bone" then
					T[i] = PathEntry
				end
			end
		end
	end
	v1 = T
	
	return T
end

return {
	categories = Categories,
	requiredData = RequiredData,
	conditionalData = ConditionalData,
	expectedFailures = {},
	prereqTests = PrereqTests,
	run = function(p1, p2)
		-- upvalues: getParentMap (copy), CurveAnimBoneHierarchyUtilsModule (copy), ErrorSourceStringsModule (copy)
		local ParentMap = getParentMap()
		
		for _, CurveAnimation in p2.curveAnimations do
			local BoneNames = {}
			
			for BoneName, Folder in CurveAnimation:GetDescendants() do
				if Folder:IsA("Folder") and CurveAnimBoneHierarchyUtilsModule.isBoneFolderName(Folder.Name) then
					BoneNames[Folder.Name] = true
				end
			end
			for BoneName in BoneNames do
				local Parent = ParentMap[BoneName]
				
				if Parent ~= nil and not BoneNames[Parent] then
					p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_BoneRequiresParent, { boneName = BoneName, parentBoneName = Parent })
				end
			end
		end
	end
}