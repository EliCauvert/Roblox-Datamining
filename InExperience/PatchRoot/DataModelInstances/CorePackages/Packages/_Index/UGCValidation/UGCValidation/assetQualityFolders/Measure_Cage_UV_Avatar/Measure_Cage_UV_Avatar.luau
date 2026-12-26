-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local ConstantsModule = require(Parent.Constants)
local GetFFlagUGCValidateAQScoreWarningsModule = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)
local GetFFlagUGCValidateLCCageUVScoreCheckModule = require(Parent.flags.getFFlagUGCValidateLCCageUVScoreCheck)
local UGCValidateLCCagingIncorrectUVThresholdBodyPart = game:DefineFastInt("UGCValidateLCCagingIncorrectUVThresholdBodyPart", 7)
local UGCValidateLCCageUVAvatarMinScore = game:DefineFastInt("UGCValidateLCCageUVAvatarMinScore", 95)

return {
	categories = { ValidationEnumsModule.UploadCategory.FULL_BODY },
	run = function(p1, p2)
		-- upvalues: GetFFlagUGCValidateLCCageUVScoreCheckModule (copy), ConstantsModule (copy), UGCValidateLCCageUVAvatarMinScore (copy), ErrorSourceStringsModule (copy), GetFFlagUGCValidateAQScoreWarningsModule (copy), UGCValidateLCCagingIncorrectUVThresholdBodyPart (copy)
		local MeasureCageUvAvatar = p2.aqsSummaryData.Measure_Cage_UV_Avatar
		
		if MeasureCageUvAvatar == nil then
			error("Measure_Cage_UV_Avatar: AQS summary data is nil")
		end
		local FFlagUGCValidateLCCageUVScoreCheckModule = GetFFlagUGCValidateLCCageUVScoreCheckModule()
		
		for _, R15CagePart in ConstantsModule.R15_CAGE_PARTS do
			if MeasureCageUvAvatar[R15CagePart] == nil or MeasureCageUvAvatar[R15CagePart].incorrect_uv_count == nil then
				error("Measure_Cage_UV_Avatar: AQS summary missing required fields for cage " .. R15CagePart)
				continue
			end
			local Score = MeasureCageUvAvatar[R15CagePart].score
			local Number = if Score == nil then nil else tonumber(Score)
			local Number1: number = tonumber(MeasureCageUvAvatar[R15CagePart].incorrect_uv_count) or 0
			local UnreferencedVertexCount = MeasureCageUvAvatar[R15CagePart].unreferenced_vertex_count or "0"
			local NonTemplateUvCount = MeasureCageUvAvatar[R15CagePart].non_template_uv_count or "0"
			local UnmatchedTemplateCount = MeasureCageUvAvatar[R15CagePart].unmatched_template_count or "0"
			local DuplicateMappingCount = MeasureCageUvAvatar[R15CagePart].duplicate_mapping_count or "0"
			
			if not FFlagUGCValidateLCCageUVScoreCheckModule then
				if UGCValidateLCCagingIncorrectUVThresholdBodyPart < Number1 then
					p1:fail(ErrorSourceStringsModule.Keys.MeasureCageUV, { cage_name = R15CagePart, incorrect_uv_count = Number1 })
				end
				if GetFFlagUGCValidateAQScoreWarningsModule() and Number ~= nil and Number ~= 100 then
					p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_CageUV, {
						cage_name = R15CagePart,
						incorrect_uv_count = tostring(Number1),
						unreferenced_vertex_count = UnreferencedVertexCount,
						non_template_uv_count = NonTemplateUvCount,
						unmatched_template_count = UnmatchedTemplateCount,
						duplicate_mapping_count = DuplicateMappingCount
					})
				end
			elseif Number == nil then
				error("Measure_Cage_UV_Avatar: AQS summary missing score for cage " .. R15CagePart)
			elseif Number < UGCValidateLCCageUVAvatarMinScore then
				p1:fail(ErrorSourceStringsModule.Keys.AQSFail_CageUV, {
					cage_name = R15CagePart,
					incorrect_uv_count = tostring(Number1),
					unreferenced_vertex_count = UnreferencedVertexCount,
					non_template_uv_count = NonTemplateUvCount,
					unmatched_template_count = UnmatchedTemplateCount,
					duplicate_mapping_count = DuplicateMappingCount
				})
			elseif GetFFlagUGCValidateAQScoreWarningsModule() and Number ~= 100 then
				p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_CageUV, {
					cage_name = R15CagePart,
					incorrect_uv_count = tostring(Number1),
					unreferenced_vertex_count = UnreferencedVertexCount,
					non_template_uv_count = NonTemplateUvCount,
					unmatched_template_count = UnmatchedTemplateCount,
					duplicate_mapping_count = DuplicateMappingCount
				})
			end
		end
	end
}