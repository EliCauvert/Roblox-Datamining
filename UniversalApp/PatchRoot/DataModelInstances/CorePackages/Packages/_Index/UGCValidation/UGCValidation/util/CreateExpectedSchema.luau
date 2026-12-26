-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local ConstantsModule = require(Parent.Constants)
local CreateIndividualBodyPartSchemaModule = require(Parent.util.createIndividualBodyPartSchema)
local CreateLayeredClothingSchemaModule = require(Parent.util.createLayeredClothingSchema)
local CreateEyebrowEyelashSchemaModule = require(Parent.util.createEyebrowEyelashSchema)
local CreateMeshPartAccessorySchemaModule = require(Parent.util.createMeshPartAccessorySchema)
local CreateMakeupSchemaModule = require(Parent.util.createMakeupSchema)
local CreateDynamicHeadMeshPartSchemaModule = require(Parent.util.createDynamicHeadMeshPartSchema)
local CreateAccessorySchemaModule = require(Parent.util.createAccessorySchema)
local CreateEmoteSchemaModule = require(Parent.util.createEmoteSchema)
local CreateAnimationSchemaModule = require(Parent.util.createAnimationSchema)
local GetUploadCategoryModule = require(Parent.util.getUploadCategory)
local GetFFlagUGCValidationEyebrowEyelashCategoryModule = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashCategory)
local Module = {}

local function getRootInstance(Entry)
	-- upvalues: ConstantsModule (copy)
	for _, Value in Entry do
		if Value.Name == ConstantsModule.FOLDER_NAMES.R15ArtistIntent then
			return Value
		end
	end
	return Entry[1]
end

function Module.generateBundleSchema(List)
	-- upvalues: ConstantsModule (copy), GetUploadCategoryModule (copy), Module (copy)
	local Config = { ClassName = "Folder", _children = {} }
	local AllSelectedInstance1 = nil
	local Flag = nil
	
	for _, Value in List do
		local AllSelectedInstances = Value.allSelectedInstances
		Flag = false
		
		for _, AllSelectedInstance in AllSelectedInstances do
			if AllSelectedInstance.Name == ConstantsModule.FOLDER_NAMES.R15ArtistIntent then
				AllSelectedInstance1 = AllSelectedInstance
				Flag = true
				break
			end
		end
		if not Flag then
			AllSelectedInstance1 = AllSelectedInstances[1]
		end
		local AssetSchema = Module.generateAssetSchema(GetUploadCategoryModule(AllSelectedInstance1, Value.assetTypeEnum, nil), Value.assetTypeEnum, AllSelectedInstance1)
		
		if AssetSchema.ClassName == "Folder" then
			for _, Child in AssetSchema._children do
				table.insert(Config._children, Child)
			end
		else
			table.insert(Config._children, AssetSchema)
		end
	end
	return Config
end

local function createBodyPartSchema(p1)
	-- upvalues: ConstantsModule (copy), CreateIndividualBodyPartSchemaModule (copy)
	local Config = { ClassName = "Folder", _children = {} }
	
	for SubPart in pairs(ConstantsModule.ASSET_TYPE_INFO[p1].subParts) do
		table.insert(Config._children, (CreateIndividualBodyPartSchemaModule(p1, SubPart)))
	end
	return Config
end

local Methods = {
	EMOTE_ANIMATION = function(_, _)
		-- upvalues: CreateEmoteSchemaModule (copy)
		return CreateEmoteSchemaModule()
	end,
	DYNAMIC_HEAD = function(_, _)
		-- upvalues: CreateDynamicHeadMeshPartSchemaModule (copy)
		return CreateDynamicHeadMeshPartSchemaModule()
	end,
	TORSO_AND_LIMBS = function(p2, _)
		-- upvalues: createBodyPartSchema (copy)
		return (createBodyPartSchema(p2))
	end,
	LAYERED_CLOTHING = function(AssetType, _)
		-- upvalues: GetFFlagUGCValidationEyebrowEyelashCategoryModule (copy), CreateEyebrowEyelashSchemaModule (copy), ConstantsModule (copy), CreateLayeredClothingSchemaModule (copy)
		if GetFFlagUGCValidationEyebrowEyelashCategoryModule() or AssetType ~= Enum.AssetType.EyebrowAccessory and AssetType ~= Enum.AssetType.EyelashAccessory then
			return CreateLayeredClothingSchemaModule(ConstantsModule.ASSET_TYPE_INFO[AssetType].attachmentNames)
		else
			return CreateEyebrowEyelashSchemaModule(ConstantsModule.ASSET_TYPE_INFO[AssetType].attachmentNames)
		end
	end,
	EYEBROW_EYELASH = function(p2, _)
		-- upvalues: CreateEyebrowEyelashSchemaModule (copy), ConstantsModule (copy)
		return CreateEyebrowEyelashSchemaModule(ConstantsModule.ASSET_TYPE_INFO[p2].attachmentNames)
	end,
	RIGID_ACCESSORY = function(p2, Object)
		-- upvalues: ConstantsModule (copy), CreateMeshPartAccessorySchemaModule (copy), CreateAccessorySchemaModule (copy)
		local AssetType = ConstantsModule.ASSET_TYPE_INFO[p2]
		
		if Object:FindFirstChildOfClass("MeshPart") then
			return CreateMeshPartAccessorySchemaModule(AssetType.attachmentNames)
		else
			return CreateAccessorySchemaModule(AssetType.attachmentNames)
		end
	end,
	MAKEUP = function(_, _)
		-- upvalues: CreateMakeupSchemaModule (copy)
		return CreateMakeupSchemaModule()
	end,
	ANIMATION = function(p2, _)
		-- upvalues: CreateAnimationSchemaModule (copy)
		return CreateAnimationSchemaModule(p2)
	end
}

function Module.generateAssetSchema(p2, AssetTypeEnum, p3)
	-- upvalues: Methods (copy)
	return Methods[p2](AssetTypeEnum, p3)
end

function Module.generateAnimationPackBundleSchema()
	-- upvalues: ConstantsModule (copy)
	local Config = { ClassName = "Model", _children = {} }
	
	for _ in ConstantsModule.ANIMATION_ASSET_INFO do
		table.insert(Config._children, {
			ClassName = "Folder",
			Name = "R15Anim",
			_ignoreDescendants = true
		})
	end
	return Config
end

return Module