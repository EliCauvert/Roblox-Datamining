-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule = require(Parent.flags.getEngineFeatureEngineUGCValidateInstanceTreesEquivalent)
local UGCValidationService = game:GetService("UGCValidationService")

local function deepEquals(ExpectedTree, CandidateTree, Backend)
	-- upvalues: GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule (copy), ValidationEnumsModule (copy), UGCValidationService (copy)
	if GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule() and Backend == ValidationEnumsModule.ConsumerEnv.Backend then
		return UGCValidationService:AreInstanceTreesEquivalent(ExpectedTree, CandidateTree)
	else
		return true
	end
end

local function getFoldersMapping(EntrypointInput)
	local Set = { R15ArtistIntent = true, R15Fixed = true, R6 = true }
	local Folders = {}
	
	for _, Folder in EntrypointInput do
		if Folder:IsA("Folder") and Set[Folder.Name] then
			Folders[Folder.Name] = Folder
		end
	end
	return Folders
end

return {
	categories = ConstantsModule.AllAssetUploadCategories,
	requiredData = {
		ValidationEnumsModule.SharedDataMember.entrypointInput,
		ValidationEnumsModule.SharedDataMember.consumerConfig,
		ValidationEnumsModule.SharedDataMember.uploadEnum
	},
	run = function(p1, p2)
		-- upvalues: ConstantsModule (copy), ErrorSourceStringsModule (copy), getFoldersMapping (copy), GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule (copy), ValidationEnumsModule (copy), UGCValidationService (copy)
		local EntrypointInput = p2.entrypointInput
		local ConsumerConfig = p2.consumerConfig
		
		if ConstantsModule.AssetUploadsWithFolderStructure[p2.uploadEnum.assetType] and ConsumerConfig.enforceR15FolderStructure then
			if #EntrypointInput ~= 3 then
				p1:fail(ErrorSourceStringsModule.Keys.FolderStructureMismatch)
				
				return
			end
			local FoldersMapping = getFoldersMapping(EntrypointInput)
			local Flag = false
			
			if FoldersMapping.R15ArtistIntent and FoldersMapping.R15Fixed and FoldersMapping.R6 and #FoldersMapping.R6:GetChildren() == 0 then
				local R15ArtistIntent = FoldersMapping.R15ArtistIntent
				local R15Fixed = FoldersMapping.R15Fixed
				local ConsumerEnv = ConsumerConfig.consumerEnv
				
				if GetEngineFeatureEngineUGCValidateInstanceTreesEquivalentModule() and ConsumerEnv == ValidationEnumsModule.ConsumerEnv.Backend and not UGCValidationService:AreInstanceTreesEquivalent(R15ArtistIntent, R15Fixed) then
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				p1:fail(ErrorSourceStringsModule.Keys.FolderStructureMismatch)
			end
		elseif #EntrypointInput ~= 1 then
			p1:fail(ErrorSourceStringsModule.Keys.SelectionCountNotOne)
		end
	end
}