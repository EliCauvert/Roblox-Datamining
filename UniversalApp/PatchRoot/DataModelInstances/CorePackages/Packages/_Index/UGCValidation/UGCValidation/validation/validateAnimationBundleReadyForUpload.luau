-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.4ms ]]

local Parent = script.Parent.Parent
local PromiseModule = require(Parent.Parent.Promise)
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.BundlesMetadata)
local _ = require(Parent.util.Types)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local CreateEditableInstancesForContextModule = require(Parent.util.createEditableInstancesForContext)
local DestroyEditableInstancesModule = require(Parent.util.destroyEditableInstances)
local _ = require(Parent.validation.validateBundleReadyForUpload)
local LegacyValidationAdapterModule = require(Parent.util.LegacyValidationAdapter)
local HttpService = game:GetService("HttpService")

local function hasExactStringValueNames(Folder, List): boolean
	local T = {}
	
	for _, Value in List do
		T[Value] = true
	end
	local T1 = {}
	
	for _, StringValue in Folder:GetChildren() do
		if StringValue:IsA("StringValue") then
			if not T[StringValue.Name] or T1[StringValue.Name] then
				return false
			end
			T1[StringValue.Name] = true
		end
	end
	for _, Value1 in List do
		if not T1[Value1] then
			return false
		end
	end
	return true
end

return function(Model: Model, p1, p2, p3, AllowEditableInstances, BypassFlags)
	-- upvalues: PromiseModule (copy), ConstantsModule (copy), hasExactStringValueNames (copy), ErrorSourceStringsModule (copy), HttpService (copy), CreateEditableInstancesForContextModule (copy), LegacyValidationAdapterModule (copy), DestroyEditableInstancesModule (copy)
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
	local T = {}
	
	if ConstantsModule.ANIMATION_ASSET_INFO then
		local List = {}
		local List1 = {}
		local T1 = {}
		local Flag = nil
		
		for i, Value in ConstantsModule.ANIMATION_ASSET_INFO do
			Flag = false
			
			for _, Folder in Model:GetChildren() do
				local HasExactStringValueNames = Folder.Name == "R15Anim" and (Folder:IsA("Folder") and hasExactStringValueNames(Folder, Value.stringValueNames))
				
				if not T1[Folder] and HasExactStringValueNames then
					T[i] = { Folder }
					T1[Folder] = true
					Flag = true
					break
				end
			end
			if not Flag then
				table.insert(List1, i.Name)
			end
		end
		for _, Child in Model:GetChildren() do
			if not T1[Child] and Child.Name ~= "R15Anim" then
				table.insert(List, Child.Name)
			end
		end
		if #List1 > 0 then
			return PromiseModule.resolve({
				errors = {
					{
						assetType = nil,
						error = {
							type = "message",
							message = string.gsub(ErrorSourceStringsModule.Values.AnimationPack_InvalidR15AnimChildren, "{missingAnimationTypes}", table.concat(List1, ", "))
						}
					}
				},
				pieces = {}
			})
		end
		if #List > 0 then
			return PromiseModule.resolve({
				errors = {
					{
						assetType = nil,
						error = {
							type = "message",
							message = string.gsub(ErrorSourceStringsModule.Values.AnimationPack_UnexpectedBundleChildren, "{unexpectedNames}", table.concat(List, ", "))
						}
					}
				},
				pieces = {}
			})
		end
	end
	local T2 = {}
	local Errors = {}
	local Pieces = {}
	
	for i, AllowedAssetTypeSetting in p1[p2].allowedAssetTypeSettings do
		local AssetTypeNameDoesnTMapToAnEnumItem = assert(Enum.AssetType[i], "Asset type name doesn't map to an enum item")
		
		if AllowedAssetTypeSetting.isEligibleForUpload then
			local Entry = T[AssetTypeNameDoesnTMapToAnEnumItem]
			local Entry1 = Entry and Entry[1]
			T2[AssetTypeNameDoesnTMapToAnEnumItem] = {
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
	if ConstantsModule.ANIMATION_ASSET_INFO then
		for i, _ in ConstantsModule.ANIMATION_ASSET_INFO do
			if T2[i] then
				table.insert(Pieces, T2[i])
			end
		end
	end
	local Tbl = { errors = Errors, pieces = Pieces }
	Callback(Tbl)
	local Guid = HttpService:GenerateGUID()
	
	return PromiseModule.each(Pieces, function(p4, p5)
		-- upvalues: AllowEditableInstances (copy), BypassFlags (copy), CreateEditableInstancesForContextModule (upval), LegacyValidationAdapterModule (upval), Guid (copy), DestroyEditableInstancesModule (upval), Tbl (ref), Callback (ref)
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
			Enabled, Messages = LegacyValidationAdapterModule.studioRFUAssetValidation(Data, Guid, true, nil)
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
		-- upvalues: Tbl (ref), AllowEditableInstances (copy), BypassFlags (copy), CreateEditableInstancesForContextModule (upval), LegacyValidationAdapterModule (upval), Guid (copy), DestroyEditableInstancesModule (upval), Callback (ref)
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
		local Enabled = nil
		local Messages = nil
		
		if ProcessAllResult then
			Data.editableMeshes = ProcessAllResult2.editableMeshes
			Data.editableImages = ProcessAllResult2.editableImages
			Enabled, Messages = LegacyValidationAdapterModule.studioRFUBundleValidation(FullBodyData, Enum.BundleType.Animations, Data, Guid, true, nil)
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
	end):andThen(function()
		-- upvalues: Tbl (ref)
		return Tbl
	end)
end