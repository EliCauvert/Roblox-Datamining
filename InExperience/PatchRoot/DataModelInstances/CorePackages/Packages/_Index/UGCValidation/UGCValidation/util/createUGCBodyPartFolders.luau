-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.BundlesMetadata)
local ConstantsModule = require(Parent.Constants)

local function getUGCBodyPartsAssetTypeMap(Model: Model, p1, p2)
	-- upvalues: ConstantsModule (copy)
	assert(Model:IsA("Model"))
	local v1 = p1[p2]
	
	if v1 == nil then
		return {}
	end
	local T = {}
	
	for _, UgcBodyPart in ConstantsModule.UGC_BODY_PARTS do
		local Child = Model:FindFirstChild(UgcBodyPart)
		
		if Child ~= nil then
			local UgcBodyPartNamesToAssetTypeEntry = ConstantsModule.UGC_BODY_PART_NAMES_TO_ASSET_TYPE[UgcBodyPart]
			assert(UgcBodyPartNamesToAssetTypeEntry ~= nil, "Body part doesn't map to an asset type")
			
			if v1.allowedAssetTypeSettings[UgcBodyPartNamesToAssetTypeEntry.Name] ~= nil then
				if T[UgcBodyPartNamesToAssetTypeEntry] == nil then
					T[UgcBodyPartNamesToAssetTypeEntry] = { Child }
				else
					table.insert(T[UgcBodyPartNamesToAssetTypeEntry], Child)
				end
			end
		end
	end
	return T
end

return function(Model: Model, p3, p4, p5)
	-- upvalues: getUGCBodyPartsAssetTypeMap (copy), ConstantsModule (copy)
	assert(Model:IsA("Model"), "Invalid root instance, must be a model")
	local T = {}
	
	for i, Value in getUGCBodyPartsAssetTypeMap(Model, p3, p4) do
		if table.find(ConstantsModule.ASSET_TYPES_THAT_SKIP_FOLDER, i) ~= nil then
			T[i] = Value
			continue
		end
		local Folder = Instance.new("Folder")
		Folder.Name = ConstantsModule.FOLDER_NAMES.R15ArtistIntent
		
		for _, Value1 in Value do
			Value1.Parent = Folder
		end
		T[i] = { Folder }
		
		if p5 then
			local FolderClone = Folder:Clone()
			FolderClone.Name = ConstantsModule.FOLDER_NAMES.R15Fixed
			table.insert(T[i], FolderClone)
			local Folder1 = Instance.new("Folder")
			Folder1.Name = ConstantsModule.FOLDER_NAMES.R6
			table.insert(T[i], Folder1)
		end
	end
	return T
end