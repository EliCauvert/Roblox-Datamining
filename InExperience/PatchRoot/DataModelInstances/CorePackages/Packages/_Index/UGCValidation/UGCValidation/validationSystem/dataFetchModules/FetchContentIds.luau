-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local ParseContentIdsModule = require(Parent.util.ParseContentIds)
local _ = require(Parent.util.Types)
local GetFFlagUGCValidateVersionedContentIdsModule = require(Parent.flags.getFFlagUGCValidateVersionedContentIds)

return {
	getData = function(p1)
		-- upvalues: ConstantsModule (copy), GetFFlagUGCValidateVersionedContentIdsModule (copy), ParseContentIdsModule (copy)
		local RootInstance = p1.rootInstance
		local T = {}
		local Descendants = RootInstance:GetDescendants()
		table.insert(Descendants, RootInstance)
		
		for _, Descendant in Descendants do
			local ContentIdField = ConstantsModule.CONTENT_ID_FIELDS[Descendant.ClassName]
			
			if ContentIdField then
				for _, FieldName in ContentIdField do
					local DescendantEntry = Descendant[FieldName]
					
					if DescendantEntry ~= "" then
						local Version = nil
						local TryParseContentIdResult = nil
						
						if GetFFlagUGCValidateVersionedContentIdsModule() then
							TryParseContentIdResult, Version = ParseContentIdsModule.tryParseContentId(DescendantEntry)
						else
							TryParseContentIdResult = ParseContentIdsModule.tryGetAssetIdFromContentId(DescendantEntry)
						end
						if TryParseContentIdResult ~= nil then
							if T[TryParseContentIdResult] == nil then
								T[TryParseContentIdResult] = {}
							end
							table.insert(T[TryParseContentIdResult], {
								fieldName = FieldName,
								instance = Descendant,
								version = Version
							})
						end
					end
				end
				local ContentFieldsWithoutContentidEntry = ConstantsModule.CONTENT_FIELDS_WITHOUT_CONTENTID[Descendant.ClassName]
				
				if ContentFieldsWithoutContentidEntry then
					for _, FieldName in ContentFieldsWithoutContentidEntry do
						local DescendantEntry = Descendant[FieldName]
						
						if DescendantEntry.SourceType == Enum.ContentSourceType.Uri then
							local Version = nil
							local TryParseContentIdResult1 = nil
							
							if GetFFlagUGCValidateVersionedContentIdsModule() then
								TryParseContentIdResult1, Version = ParseContentIdsModule.tryParseContentId(DescendantEntry.Uri)
							else
								TryParseContentIdResult1 = ParseContentIdsModule.tryGetAssetIdFromContentId(DescendantEntry.Uri)
							end
							if TryParseContentIdResult1 ~= nil then
								if T[TryParseContentIdResult1] == nil then
									T[TryParseContentIdResult1] = {}
								end
								table.insert(T[TryParseContentIdResult1], {
									fieldName = FieldName,
									instance = Descendant,
									version = Version
								})
							end
						end
					end
				end
			end
		end
		return T
	end
}