-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateCurveAnimAttributesModule = require(Parent.flags.getFFlagUGCValidateCurveAnimAttributes)
local GetFFlagUGCValidateMakeupCategoryParityModule = require(Parent.flags.getFFlagUGCValidateMakeupCategoryParity)
local GetFFlagUGCValidateR15FixedAttributesModule = require(Parent.flags.getFFlagUGCValidateR15FixedAttributes)
game:DefineFastFlag("UGCValidateAllowEmoteAttributes", false)
local Set = {
	[ConstantsModule.EmoteIsUGCAttributeName] = true,
	[ConstantsModule.EmoteMaxPartTranslationAttributeName] = true
}
local Module = {
	categories = if GetFFlagUGCValidateMakeupCategoryParityModule() then ConstantsModule.AllAssetUploadCategories else ConstantsModule.AllAssetUploadCategoriesIncludingMakeup,
	requiredData = {
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.consumerConfig,
		ValidationEnumsModule.SharedDataMember.hsrAssets
	}
}

if GetFFlagUGCValidateCurveAnimAttributesModule() then
	table.insert(Module.requiredData, ValidationEnumsModule.SharedDataMember.curveAnimations)
end
Module.expectedFailures = {}

local function hasOnlyAllowedAttribute(Attributes, p1, p2): boolean
	-- upvalues: ConstantsModule (copy)
	for i, Attribute in Attributes do
		if (not p1 or i ~= ConstantsModule.AlternateMeshIdAttributeName) and (not p2 or not p2[i]) then
			if i ~= ConstantsModule.GUIDAttributeName then
				return false
			end
			if typeof(Attribute) ~= "string" then
				return false
			elseif ConstantsModule.GUIDAttributeMaxLength < string.len(Attribute) then
				return false
			end
			continue
		end
	end
	return true
end

local function reportInstanceWithDisallowedAttributes(p3, Object) --[[ Line: 69 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ErrorSourceStringsModule (copy)
	p3:fail(ErrorSourceStringsModule.Keys.NoAttributes, {
		RootInstanceName = Object.Name,
		InstanceNameList = Object:GetFullName()
	})
end

local function walkInstanceTree(p3, Object, IsConsumerEnvMatch, p4)
	-- upvalues: hasOnlyAllowedAttribute (copy), ErrorSourceStringsModule (copy), ConstantsModule (copy), reportInstanceWithDisallowedAttributes (copy)
	if not hasOnlyAllowedAttribute(Object:GetAttributes(), IsConsumerEnvMatch, p4) then
		reportInstanceWithDisallowedAttributes(p3, Object)
	end
	for _, Descendant in Object:GetDescendants() do
		if (not IsConsumerEnvMatch or not Descendant:GetAttribute(ConstantsModule.AlternateMeshIdAttributeName)) and next(Descendant:GetAttributes()) ~= nil then
			reportInstanceWithDisallowedAttributes(p3, Descendant)
		end
	end
end

function Module.run(p5, p6)
	-- upvalues: ValidationEnumsModule (copy), walkInstanceTree (copy), GetFFlagUGCValidateR15FixedAttributesModule (copy), GetFFlagUGCValidateCurveAnimAttributesModule (copy), Set (copy)
	local IsConsumerEnvMatch = p6.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.IEC
	walkInstanceTree(p5, p6.rootInstance, IsConsumerEnvMatch)
	
	if GetFFlagUGCValidateR15FixedAttributesModule() and p6.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.Backend and p6.r15LegacyDuplicateRoot ~= nil then
		walkInstanceTree(p5, p6.r15LegacyDuplicateRoot, IsConsumerEnvMatch)
	end
	for _, HsrAsset in p6.hsrAssets do
		for _, Value in HsrAsset do
			walkInstanceTree(p5, Value, IsConsumerEnvMatch)
		end
	end
	if GetFFlagUGCValidateCurveAnimAttributesModule() then
		local Set1 = if game:GetFastFlag("UGCValidateAllowEmoteAttributes") and p6.uploadCategory == ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION then Set else nil
		
		for _, CurveAnimation in p6.curveAnimations do
			walkInstanceTree(p5, CurveAnimation, IsConsumerEnvMatch, Set1)
		end
	end
end

return Module