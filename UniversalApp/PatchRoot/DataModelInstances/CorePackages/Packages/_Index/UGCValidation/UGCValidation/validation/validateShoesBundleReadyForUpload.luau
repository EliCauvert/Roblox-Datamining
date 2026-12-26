-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local Parent = script.Parent.Parent
local PromiseModule = require(Parent.Parent.Promise)
local _ = require(Parent.util.BundlesMetadata)
local _ = require(Parent.util.Types)
local CreateEditableInstancesForContextModule = require(Parent.util.createEditableInstancesForContext)
local DestroyEditableInstancesModule = require(Parent.util.destroyEditableInstances)
local _ = require(Parent.util.createUGCBodyPartFolders)
local FixUpPreValidationModule = require(Parent.util.fixUpPreValidation)
local ValidateInternalModule = require(Parent.validation.validateInternal)
local ValidateShoesModule = require(Parent.validation.validateShoes)
local _ = require(Parent.validation.validateBundleReadyForUpload)
local ValidateFullShoesBundleStudio = game:DefineFastFlag("ValidateFullShoesBundleStudio", false)
local LegacyValidationAdapterModule = require(Parent.util.LegacyValidationAdapter)
local HttpService = game:GetService("HttpService")

return function(Model: Model, p1, p2, p3, AllowEditableInstances, BypassFlags)
	-- upvalues: PromiseModule (copy), FixUpPreValidationModule (copy), HttpService (copy), CreateEditableInstancesForContextModule (copy), ValidateInternalModule (copy), LegacyValidationAdapterModule (copy), DestroyEditableInstancesModule (copy), ValidateFullShoesBundleStudio (copy), ValidateShoesModule (copy)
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
	local LeftShoeAccessory = Model:FindFirstChild("LeftShoeAccessory")
	local RightShoeAccessory = Model:FindFirstChild("RightShoeAccessory")
	
	if not LeftShoeAccessory or not LeftShoeAccessory:IsA("Accessory") or not RightShoeAccessory or not RightShoeAccessory:IsA("Accessory") then
		return PromiseModule.resolve({
			errors = {
				{
					assetType = nil,
					error = {
						type = "message",
						message = "Shoes must of type 'Accessory' and names must be 'LeftShoeAccessory' and 'RightShoeAccessory'"
					}
				}
			},
			pieces = {}
		})
	end
	local Map = {
		[Enum.AssetType.LeftShoeAccessory] = { FixUpPreValidationModule(LeftShoeAccessory) },
		[Enum.AssetType.RightShoeAccessory] = { FixUpPreValidationModule(RightShoeAccessory) }
	}
	local T = {}
	local Errors = {}
	local List = {}
	
	for i, AllowedAssetTypeSetting in p1[p2].allowedAssetTypeSettings do
		local AssetTypeNameDoesnTMapToAnEnumItem = assert(Enum.AssetType[i], "Asset type name doesn't map to an enum item")
		
		if AllowedAssetTypeSetting.isEligibleForUpload then
			local Entry = Map[AssetTypeNameDoesnTMapToAnEnumItem]
			local Entry1 = Entry and Entry[1]
			T[AssetTypeNameDoesnTMapToAnEnumItem] = {
				assetType = AssetTypeNameDoesnTMapToAnEnumItem,
				instance = Entry1,
				settings = AllowedAssetTypeSetting,
				status = if Entry1 == nil then "finished" else "pending"
			}
			
			if Entry1 == nil then
				table.insert(Errors, {
					assetType = AssetTypeNameDoesnTMapToAnEnumItem,
					error = { type = "notFound" }
				})
			end
		end
	end
	table.insert(List, T[Enum.AssetType.LeftShoeAccessory])
	table.insert(List, T[Enum.AssetType.RightShoeAccessory])
	local Tbl = { errors = Errors, pieces = List }
	Callback(Tbl)
	local Guid = HttpService:GenerateGUID()
	
	return PromiseModule.each(List, function(p4, p5)
		-- upvalues: AllowEditableInstances (copy), BypassFlags (copy), CreateEditableInstancesForContextModule (upval), ValidateInternalModule (upval), LegacyValidationAdapterModule (upval), Guid (copy), DestroyEditableInstancesModule (upval), Tbl (ref), Callback (ref)
		if p4.status == "finished" then return end
		assert(p4.instance ~= nil, "Unfinished piece doesn't have an instance")
		local Instances = { p4.instance }
		local Data = {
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
		-- upvalues: ValidateFullShoesBundleStudio (upval), Tbl (ref), AllowEditableInstances (copy), BypassFlags (copy), CreateEditableInstancesForContextModule (upval), ValidateShoesModule (upval), LegacyValidationAdapterModule (upval), Guid (copy), DestroyEditableInstancesModule (upval), Callback (ref)
		if ValidateFullShoesBundleStudio then
			local function createFullBodyData(List)
				local List1 = {}
				
				for _, Value in List do
					table.insert(List1, {
						assetTypeEnum = Value.assetType,
						allSelectedInstances = if Value.instance then { Value.instance } else {}
					})
				end
				return List1
			end
			
			local FullBodyData = createFullBodyData(Tbl.pieces)
			local Data = {
				isServer = false,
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
				local ValidateShoesModuleResult, ValidateShoesModuleResult2 = ValidateShoesModule(Data)
				Enabled, Messages = LegacyValidationAdapterModule.studioRFUBundleValidation(FullBodyData, Enum.BundleType.Shoes, Data, Guid, ValidateShoesModuleResult, ValidateShoesModuleResult2)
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
		end
		Callback(Tbl)
	end):andThen(function()
		-- upvalues: Tbl (ref)
		return Tbl
	end)
end