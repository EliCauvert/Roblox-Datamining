-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local Parent = script.Parent.Parent
local PromiseModule = require(Parent.Parent.Promise)
local ConstantsInterfaceModule = require(Parent.ConstantsInterface)
local _ = require(Parent.util.BundlesMetadata)
local _ = require(Parent.util.Types)
local CreateEditableInstancesForContextModule = require(Parent.util.createEditableInstancesForContext)
local DestroyEditableInstancesModule = require(Parent.util.destroyEditableInstances)
local CreateUGCBodyPartFoldersModule = require(Parent.util.createUGCBodyPartFolders)
local FixUpPreValidationModule = require(Parent.util.fixUpPreValidation)
local ValidateInternalModule = require(Parent.validation.validateInternal)
local ValidateFullBodyModule = require(Parent.validation.validateFullBody)
local LegacyValidationAdapterModule = require(Parent.util.LegacyValidationAdapter)
local HttpService = game:GetService("HttpService")
local List = {
	Enum.AssetType.DynamicHead, Enum.AssetType.Torso, Enum.AssetType.LeftArm,
	Enum.AssetType.RightArm, Enum.AssetType.LeftLeg, Enum.AssetType.RightLeg,
	Enum.AssetType.HairAccessory, Enum.AssetType.EyebrowAccessory,
	Enum.AssetType.EyelashAccessory
}

return function(Model: Model, p1, p2, p3, AllowEditableInstances, BypassFlags)
	-- upvalues: PromiseModule (copy), FixUpPreValidationModule (copy), CreateUGCBodyPartFoldersModule (copy), List (copy), HttpService (copy), CreateEditableInstancesForContextModule (copy), ValidateInternalModule (copy), LegacyValidationAdapterModule (copy), DestroyEditableInstancesModule (copy), ConstantsInterfaceModule (copy), ValidateFullBodyModule (copy)
	local Callback: (any) -> () = p3 or function() end
	assert(Callback ~= nil, "Luau")
	
	if not Model:IsA("Model") then
		return PromiseModule.resolve({
			errors = {
				{
					assetType = nil,
					error = {
						type = "message",
						message = "Invalid root instance, must be a model"
					}
				}
			},
			pieces = {}
		})
	end
	local UGCBodyPartFoldersModule = CreateUGCBodyPartFoldersModule(FixUpPreValidationModule(Model), p1, p2, false)
	local Errors = {}
	local List1 = {}
	
	for i, AllowedAssetTypeSetting in p1[p2].allowedAssetTypeSettings do
		local AssetTypeNameDoesnTMapToAnEnumItem = assert(Enum.AssetType[i], "Asset type name doesn't map to an enum item")
		
		if AllowedAssetTypeSetting.isEligibleForUpload then
			assert(AllowedAssetTypeSetting.minimumQuantity == 0 or AllowedAssetTypeSetting.minimumQuantity == 1, "Invalid minimum quantity, createUGCBodyParts folder is a dictionary and will only ever give one.")
			assert(AllowedAssetTypeSetting.maximumQuantity == 0 or AllowedAssetTypeSetting.maximumQuantity == 1, "Invalid maximum quantity, createUGCBodyParts folder is a dictionary and will only ever give one.")
			local UGCBodyPartFoldersModuleEntry = UGCBodyPartFoldersModule[AssetTypeNameDoesnTMapToAnEnumItem]
			local UGCBodyPartFoldersModuleEntry1 = UGCBodyPartFoldersModuleEntry and UGCBodyPartFoldersModuleEntry[1]
			
			if AllowedAssetTypeSetting.minimumQuantity ~= 0 or UGCBodyPartFoldersModuleEntry1 ~= nil then
				table.insert(List1, {
					assetType = AssetTypeNameDoesnTMapToAnEnumItem,
					instance = UGCBodyPartFoldersModuleEntry1,
					settings = AllowedAssetTypeSetting,
					status = if UGCBodyPartFoldersModuleEntry1 == nil then "finished" else "pending"
				})
				
				if UGCBodyPartFoldersModuleEntry1 == nil then
					table.insert(Errors, {
						assetType = AssetTypeNameDoesnTMapToAnEnumItem,
						error = { type = "notFound" }
					})
				end
			end
		end
	end
	table.sort(List1, function(A, B): boolean
		-- upvalues: List (upval)
		return (table.find(List, A.assetType) or math.huge) < (table.find(List, B.assetType) or math.huge)
	end)
	local Tbl = { errors = Errors, pieces = List1 }
	Callback(Tbl)
	local Guid = HttpService:GenerateGUID()
	
	return PromiseModule.each(List1, function(p4, p5)
		-- upvalues: AllowEditableInstances (copy), BypassFlags (copy), CreateEditableInstancesForContextModule (upval), ValidateInternalModule (upval), LegacyValidationAdapterModule (upval), Guid (copy), DestroyEditableInstancesModule (upval), Tbl (ref), Callback (ref)
		if p4.status == "finished" then return end
		assert(p4.instance ~= nil, "Unfinished piece doesn't have an instnace")
		local Instances = { p4.instance }
		local Data = {
			allowUnreviewedAssets = false,
			isServer = false,
			isAsync = false,
			validateMeshPartAccessories = true,
			requireAllFolders = false,
			instances = Instances,
			assetTypeEnum = p4.assetType,
			allowEditableInstances = AllowEditableInstances,
			bypassFlags = BypassFlags
		}
		local ProcessAllResult, ProcessAllResult2 = CreateEditableInstancesForContextModule.processAll(Instances, AllowEditableInstances)
		local Enabled = nil
		local Messages = nil
		
		if ProcessAllResult then
			Data.editableMeshes = ProcessAllResult2.editableMeshes
			Data.editableImages = ProcessAllResult2.editableImages
			local ValidateInternalModuleResult, ValidateInternalModuleResult2 = ValidateInternalModule(Data)
			Enabled, Messages = LegacyValidationAdapterModule.studioRFUAssetValidation(Data, Guid, ValidateInternalModuleResult, ValidateInternalModuleResult2)
			DestroyEditableInstancesModule(Data.editableMeshes, Data.editableImages)
		else
			Messages = ProcessAllResult2
			Enabled = false
		end
		Tbl = table.clone(Tbl)
		Tbl.errors = table.clone(Tbl.errors)
		
		if not Enabled then
			assert(Messages ~= nil, "Failure without errors")
			
			for _, Message in Messages do
				table.insert(Tbl.errors, {
					assetType = p4.assetType,
					error = { type = "message", message = Message }
				})
			end
		end
		Tbl.pieces = table.clone(Tbl.pieces)
		Tbl.pieces[p5].status = "finished"
		Callback(Tbl)
	end):andThen(function()
		-- upvalues: p2 (copy), ConstantsInterfaceModule (upval), Tbl (ref), AllowEditableInstances (copy), BypassFlags (copy), CreateEditableInstancesForContextModule (upval), ValidateFullBodyModule (upval), LegacyValidationAdapterModule (upval), Guid (copy), DestroyEditableInstancesModule (upval), Callback (ref)
		if p2 == "Body" then
			local function createFullBodyData(List)
				-- upvalues: ConstantsInterfaceModule (upval)
				local List1 = {}
				
				for _, Value in List do
					if ConstantsInterfaceModule.isBodyPart(Value.assetType) then
						table.insert(List1, {
							assetTypeEnum = Value.assetType,
							allSelectedInstances = if Value.instance then { Value.instance } else {}
						})
					end
				end
				return List1
			end
			
			local FullBodyData = createFullBodyData(Tbl.pieces)
			local Data = {
				isServer = false,
				validateMeshPartAccessories = false,
				requireAllFolders = false,
				fullBodyData = FullBodyData,
				allowEditableInstances = AllowEditableInstances,
				bypassFlags = BypassFlags
			}
			local List = {}
			
			for _, Value in FullBodyData do
				for _, AllSelectedInstance in Value.allSelectedInstances do
					table.insert(List, AllSelectedInstance)
				end
			end
			local ProcessAllResult, ProcessAllResult2 = CreateEditableInstancesForContextModule.processAll(List, AllowEditableInstances)
			local Messages = nil
			local Enabled = nil
			
			if ProcessAllResult then
				Data.editableMeshes = ProcessAllResult2.editableMeshes
				Data.editableImages = ProcessAllResult2.editableImages
				local ValidateFullBodyModuleResult, ValidateFullBodyModuleResult2 = ValidateFullBodyModule(Data)
				Enabled, Messages = LegacyValidationAdapterModule.studioRFUBundleValidation(FullBodyData, Enum.BundleType.BodyParts, Data, Guid, ValidateFullBodyModuleResult, ValidateFullBodyModuleResult2)
				DestroyEditableInstancesModule(Data.editableMeshes, Data.editableImages)
			else
				Messages = ProcessAllResult2
				Enabled = false
			end
			if not Enabled then
				Tbl = table.clone(Tbl)
				Tbl.errors = table.clone(Tbl.errors)
				assert(Messages and #Messages > 0, "There should always be a reason for failure")
				
				for _, Message in Messages do
					table.insert(Tbl.errors, {
						assetType = nil,
						error = { type = "message", message = Message }
					})
				end
			end
			Callback(Tbl)
		end
	end):andThen(function()
		-- upvalues: Tbl (ref)
		return Tbl
	end)
end