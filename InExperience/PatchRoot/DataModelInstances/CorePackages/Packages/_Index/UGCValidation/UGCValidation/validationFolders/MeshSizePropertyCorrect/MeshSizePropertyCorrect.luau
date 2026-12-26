-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local FloatEqualsModule = require(Parent.util.floatEquals)
local GetMeshSizeModule = require(Parent.util.getMeshSize)
local GetEditableMeshFromContextModule = require(Parent.util.getEditableMeshFromContext)

local function vector3Equals(Vector, Vector1)
	-- upvalues: FloatEqualsModule (copy)
	return FloatEqualsModule(Vector.X, Vector1.X, 0.00001) and (FloatEqualsModule(Vector.Y, Vector1.Y, 0.00001) and FloatEqualsModule(Vector.Z, Vector1.Z, 0.00001))
end

local function validateSingleMeshPart(RootInstance, p1, p2)
	-- upvalues: GetEditableMeshFromContextModule (copy), ErrorSourceStringsModule (copy), GetMeshSizeModule (copy), FloatEqualsModule (copy)
	local Data = {
		fieldName = "MeshId",
		fullName = RootInstance:GetFullName(),
		contentId = RootInstance.MeshId,
		context = RootInstance.Name
	}
	local MeshId, MeshId2 = GetEditableMeshFromContextModule(RootInstance, "MeshId", p1)
	
	if not MeshId then
		p2:fail(ErrorSourceStringsModule.Keys.MeshSize_LoadFailed, { meshName = RootInstance.Name }, RootInstance)
		
		return
	end
	Data.editableMesh = MeshId2
	local MeshSizeModule = GetMeshSizeModule(Data)
	local MeshSize = RootInstance.MeshSize
	
	if not FloatEqualsModule(MeshSize.X, MeshSizeModule.X, 0.00001) or (not FloatEqualsModule(MeshSize.Y, MeshSizeModule.Y, 0.00001) or not FloatEqualsModule(MeshSize.Z, MeshSizeModule.Z, 0.00001)) then
		p2:fail(ErrorSourceStringsModule.Keys.MeshSize_Mismatch, { meshName = RootInstance.Name }, RootInstance)
	end
end

return {
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	requiredData = {
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.uploadEnum,
		ValidationEnumsModule.SharedDataMember.consumerConfig
	},
	conditionalData = { ValidationEnumsModule.SharedDataMember.renderMeshesData },
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: ValidationEnumsModule (copy), validateSingleMeshPart (copy), ConstantsModule (copy)
		local RootInstance = p2.rootInstance
		local AssetType = p2.uploadEnum.assetType
		local IsValidationEnvMatch = p2.consumerConfig.validationEnv == ValidationEnumsModule.ValidationEnv.Backend
		
		if p2.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.IEC then return end
		local EditableMeshes = {}
		
		if p2.renderMeshesData then
			local Descendants = RootInstance:GetDescendants()
			table.insert(Descendants, RootInstance)
			
			for _, Descendant in Descendants do
				local RenderMeshes = p2.renderMeshesData[Descendant.Name]
				
				if RenderMeshes and RenderMeshes.editable then
					EditableMeshes[Descendant] = {
						MeshId = { created = false, instance = RenderMeshes.editable }
					}
				end
			end
		end
		local Data = {
			assetTypeEnum = AssetType,
			isServer = IsValidationEnvMatch,
			editableMeshes = EditableMeshes
		}
		
		if Enum.AssetType.DynamicHead == AssetType then
			validateSingleMeshPart(RootInstance, Data, p1)
			
			return
		end
		local AssetType1 = ConstantsModule.ASSET_TYPE_INFO[AssetType]
		
		if not AssetType1 then return end
		for SubPart in pairs(AssetType1.subParts) do
			local Child = RootInstance:FindFirstChild(SubPart)
			
			if Child then
				validateSingleMeshPart(Child, Data, p1)
			end
		end
	end
}