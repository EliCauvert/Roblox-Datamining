-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local ParseContentIdsModule = require(Parent.util.ParseContentIds)
local _ = require(Parent.util.Types)
local UnpublishedDependenciesModule = require(Parent.util.UnpublishedDependencies)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local GetFFlagUGCValidateDescendantIdsPublishedModule = require(Parent.flags.getFFlagUGCValidateDescendantIdsPublished)
local GetFFlagUGCValidateDescendantIdsPublishedShadowModule = require(Parent.flags.getFFlagUGCValidateDescendantIdsPublishedShadow)
local Set = {
	AnimationId = true,
	TexturePack = true,
	HSRAssetId = true
}
local Set1 = { MODERATION_STATE_REJECTED = true, Rejected = true }

return {
	categories = ConstantsModule.AllUploadCategories,
	requiredData = {
		ValidationEnumsModule.SharedDataMember.consumerConfig,
		ValidationEnumsModule.SharedDataMember.contentIds
	},
	fflag = GetFFlagUGCValidateDescendantIdsPublishedModule,
	shadowFlag = GetFFlagUGCValidateDescendantIdsPublishedShadowModule,
	run = function(p1, p2)
		-- upvalues: ValidationEnumsModule (copy), ParseContentIdsModule (copy), Set (copy), UnpublishedDependenciesModule (copy), Set1 (copy), ErrorSourceStringsModule (copy)
		if p2.consumerConfig.validationEnv ~= ValidationEnumsModule.ValidationEnv.Backend then return end
		for _, Value in ParseContentIdsModule.getDistinctReferences(p2.contentIds) do
			local Entry = Value.entry
			
			if not Set[Entry.fieldName] then
				local Success, Result = pcall(UnpublishedDependenciesModule.getVersion, Value.assetId, Entry.version)
				
				if not Success then
					p1:fetchError(`Failed to read asset {Value.key}: {Result}`)
				end
				if not Result.published then
					local FullName = Entry.instance:GetFullName()
					local ModerationState = if Result.moderationResult then Result.moderationResult.moderationState else nil
					
					if ModerationState == nil or not Set1[ModerationState] then
						p1:fail(ErrorSourceStringsModule.Keys.DescendantIdNotPublished, {
							AssetId = Value.key,
							InstanceFullName = FullName,
							FieldName = Entry.fieldName
						}, Entry.instance)
					else
						p1:fail(ErrorSourceStringsModule.Keys.DescendantIdNotApproved, {
							ModerationMessages = `{FullName}.{Entry.fieldName} ( {Value.key} )`
						}, Entry.instance)
					end
				end
			end
		end
	end
}