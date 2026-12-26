-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local ParseContentIdsModule = require(Parent.util.ParseContentIds)
local _ = require(Parent.util.Types)
local UnpublishedDependenciesModule = require(Parent.util.UnpublishedDependencies)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local GetFFlagUGCValidateAllowAnimationVersionPinsModule = require(Parent.flags.getFFlagUGCValidateAllowAnimationVersionPins)
local GetFFlagUGCValidateCheckDescendantIdsLoadableModule = require(Parent.flags.getFFlagUGCValidateCheckDescendantIdsLoadable)
local GetFFlagUGCValidateVersionedContentIdsModule = require(Parent.flags.getFFlagUGCValidateVersionedContentIds)

local function hasEditableBacking(p1, FieldName): boolean --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	local ContentIdEditablePropertyEntry = ConstantsModule.CONTENT_ID_EDITABLE_PROPERTY[p1.ClassName]
	local ContentIdEditablePropertyEntry1 = ContentIdEditablePropertyEntry and ContentIdEditablePropertyEntry[FieldName]
	
	return if ContentIdEditablePropertyEntry1 then p1[ContentIdEditablePropertyEntry1].SourceType == Enum.ContentSourceType.Object else false
end

local function canLoadAsset(p1)
	-- upvalues: UGCValidationService (copy)
	local Success, Result = pcall(function()
		-- upvalues: UGCValidationService (upval), p1 (copy)
		return UGCValidationService:CanLoadAsset(p1)
	end)
	
	return Success and Result
end

local function reportUnloadable(p1, IsValidationEnvMatch, AssetId, p2)
	-- upvalues: ErrorSourceStringsModule (copy)
	if IsValidationEnvMatch then
		p1:fetchError(string.format("Failed to load asset referenced by %s.%s. Make sure the asset exists and try again.", p2.instance:GetFullName(), p2.fieldName))
	else
		p1:fail(ErrorSourceStringsModule.Keys.AssetDoesNotExist, {
			AssetId = AssetId,
			InstancePath = p2.instance:GetFullName()
		})
	end
end

return {
	categories = ConstantsModule.AllAssetUploadCategories,
	requiredData = {
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.consumerConfig,
		ValidationEnumsModule.SharedDataMember.contentIds
	},
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: ValidationEnumsModule (copy), ConstantsModule (copy), ErrorSourceStringsModule (copy), GetFFlagUGCValidateVersionedContentIdsModule (copy), GetFFlagUGCValidateAllowAnimationVersionPinsModule (copy), UnpublishedDependenciesModule (copy), GetFFlagUGCValidateCheckDescendantIdsLoadableModule (copy), ParseContentIdsModule (copy), UGCValidationService (copy), reportUnloadable (copy), hasEditableBacking (copy)
		local IsConsumerEnvMatch = p2.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.IEC
		local T = {}
		
		for _, ContentId in p2.contentIds do
			for _, Value in ContentId do
				local Entry = T[Value.instance]
				
				if not Entry then
					Entry = {}
					T[Value.instance] = Entry
				end
				Entry[Value.fieldName] = true
			end
		end
		local Descendants = p2.rootInstance:GetDescendants()
		table.insert(Descendants, p2.rootInstance)
		
		for _, Descendant in Descendants do
			local ContentIdField = ConstantsModule.CONTENT_ID_FIELDS[Descendant.ClassName]
			
			if ContentIdField then
				local ContentIdRequiredField = ConstantsModule.CONTENT_ID_REQUIRED_FIELDS[Descendant.ClassName]
				local Entry = T[Descendant]
				
				for _, FieldName in ContentIdField do
					local IsContentIdRequiredFieldEntry: boolean = ContentIdRequiredField ~= nil and ContentIdRequiredField[FieldName] == true
					
					if Descendant[FieldName] == "" then
						if IsContentIdRequiredFieldEntry then
							if IsConsumerEnvMatch then
								if hasEditableBacking(Descendant, FieldName) then
									continue
								end
							end
							p1:fail(ErrorSourceStringsModule.Keys.DescendantIdMissing, {
								InstanceFullName = Descendant:GetFullName(),
								FieldName = FieldName
							})
						end
					elseif not Entry or not Entry[FieldName] then
						p1:fail(ErrorSourceStringsModule.Keys.DescendantIdMalformed, {
							InstanceFullName = Descendant:GetFullName(),
							FieldName = FieldName
						})
					end
				end
				local ContentFieldsWithoutContentidEntry = ConstantsModule.CONTENT_FIELDS_WITHOUT_CONTENTID[Descendant.ClassName]
				
				if ContentFieldsWithoutContentidEntry then
					for _, FieldName in ContentFieldsWithoutContentidEntry do
						local DescendantEntry = Descendant[FieldName]
						
						if DescendantEntry.SourceType == Enum.ContentSourceType.Uri and DescendantEntry.Uri ~= "" and (not Entry or not Entry[FieldName]) then
							p1:fail(ErrorSourceStringsModule.Keys.DescendantIdMalformed, {
								InstanceFullName = Descendant:GetFullName(),
								FieldName = FieldName
							})
						end
					end
				end
			end
		end
		local IsValidationEnvMatch = p2.consumerConfig.validationEnv == ValidationEnumsModule.ValidationEnv.Backend
		
		if GetFFlagUGCValidateVersionedContentIdsModule() and IsValidationEnvMatch then
			local T1 = {}
			
			for AssetId, ContentId1 in p2.contentIds do
				for _, Value1 in ContentId1 do
					local Version = Value1.version
					
					if Version ~= nil then
						local Data = {
							InstanceFullName = Value1.instance:GetFullName(),
							FieldName = Value1.fieldName,
							Version = tostring(Version),
							AssetId = AssetId
						}
						
						if Value1.fieldName == "AnimationId" and not GetFFlagUGCValidateAllowAnimationVersionPinsModule() then
							p1:fail(ErrorSourceStringsModule.Keys.DescendantIdAnimationVersionNotSupported, Data)
						else
							local Version1 = T1[AssetId]
							
							if Version1 == nil then
								local Success2, Result2 = pcall(UnpublishedDependenciesModule.getLatestVersionNumber, AssetId)
								
								if not Success2 then
									p1:fetchError(`Failed to read asset {AssetId}: {Result2}`)
								end
								Version1 = Result2
								T1[AssetId] = Result2
							end
							if Version ~= Version1 then
								Data.LatestVersion = tostring(Version1)
								p1:fail(ErrorSourceStringsModule.Keys.DescendantIdVersionNotLatest, Data)
							end
						end
					end
				end
			end
		end
		if IsValidationEnvMatch or GetFFlagUGCValidateCheckDescendantIdsLoadableModule() then
			if GetFFlagUGCValidateVersionedContentIdsModule() then
				for _, Value in ParseContentIdsModule.getDistinctReferences(p2.contentIds) do
					local Uri = Value.uri
					local Success, Result = pcall(function()
						-- upvalues: UGCValidationService (upval), Uri (copy)
						return UGCValidationService:CanLoadAsset(Uri)
					end)
					
					if not Success or not Result then
						reportUnloadable(p1, IsValidationEnvMatch, Value.key, Value.entry)
					end
				end
			else
				for i, ContentId2 in p2.contentIds do
					local Text = "rbxassetid://" .. i
					local Success1, Result1 = pcall(function()
						-- upvalues: UGCValidationService (upval), Text (copy)
						return UGCValidationService:CanLoadAsset(Text)
					end)
					
					if not Success1 or not Result1 then
						reportUnloadable(p1, IsValidationEnvMatch, i, ContentId2[1])
					end
				end
			end
		end
	end
}