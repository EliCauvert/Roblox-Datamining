-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local CollectionService = game:GetService("CollectionService")
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateNoExtraTagsRequireHsrAssetsModule = require(Parent.flags.getFFlagUGCValidateNoExtraTagsRequireHsrAssets)
local List = if GetFFlagUGCValidateNoExtraTagsRequireHsrAssetsModule() then {
	ValidationEnumsModule.SharedDataMember.rootInstance,
	ValidationEnumsModule.SharedDataMember.hsrAssets
} else { ValidationEnumsModule.SharedDataMember.rootInstance }

local function collectTaggedPaths(RootInstance, List)
	-- upvalues: CollectionService (copy)
	local Descendants = RootInstance:GetDescendants()
	table.insert(Descendants, RootInstance)
	
	for _, Descendant in Descendants do
		if #CollectionService:GetTags(Descendant) > 0 then
			table.insert(List, Descendant:GetFullName())
		end
	end
end

return {
	categories = ConstantsModule.AllAssetUploadCategories,
	requiredData = List,
	expectedFailures = {
		"Asset_EF_TaggedJacket",
		"Bundle_EF_BodyWithLLLTagged.LeftLeg"
	},
	run = function(p1, p2)
		-- upvalues: collectTaggedPaths (copy), GetFFlagUGCValidateNoExtraTagsRequireHsrAssetsModule (copy), ErrorSourceStringsModule (copy)
		local List = {}
		collectTaggedPaths(p2.rootInstance, List)
		
		if GetFFlagUGCValidateNoExtraTagsRequireHsrAssetsModule() then
			for _, HsrAsset in p2.hsrAssets do
				for _, Value in HsrAsset do
					collectTaggedPaths(Value, List)
				end
			end
		else
			local HsrAssets = p2.hsrAssets
			
			if type(HsrAssets) == "table" then
				for _, HsrAsset1 in HsrAssets do
					if type(HsrAsset1) == "table" then
						for _, Value1 in HsrAsset1 do
							collectTaggedPaths(Value1, List)
						end
					end
				end
			end
		end
		if #List > 0 then
			p1:fail(ErrorSourceStringsModule.Keys.InstanceTagsFound, { ProblematicDescendantPaths = table.concat(List, ", ") })
		end
	end
}