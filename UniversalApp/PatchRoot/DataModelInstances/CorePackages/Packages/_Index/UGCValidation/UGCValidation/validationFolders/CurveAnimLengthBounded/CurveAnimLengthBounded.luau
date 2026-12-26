-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidateCurveAnimationMinLengthModule = require(Parent.flags.GetFStringUGCValidateCurveAnimationMinLength)
local GetFStringUGCValidationMaxAnimationLengthModule = require(Parent.flags.GetFStringUGCValidationMaxAnimationLength)
local GetEngineFeatureEngineUGCValidateEmoteAnimationExportModule = require(Parent.flags.getEngineFeatureEngineUGCValidateEmoteAnimationExport)
local GetFFlagUGCValidateAQEmoteDurationModule = require(Parent.flags.getFFlagUGCValidateAQEmoteDuration)
local Module = { categories = {} }

if not GetEngineFeatureEngineUGCValidateEmoteAnimationExportModule() or not GetFFlagUGCValidateAQEmoteDurationModule() then
	table.insert(Module.categories, ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION)
end
table.insert(Module.categories, ValidationEnumsModule.UploadCategory.ANIMATION)
Module.requiredData = {
	ValidationEnumsModule.SharedDataMember.curveAnimations,
	ValidationEnumsModule.SharedDataMember.curveAnimComputedFrames
}
Module.expectedFailures = {}
Module.prereqTests = {
	ValidationEnumsModule.ValidationModule.CurveAnimDataAvailable
}

local function validateCurveAnimClip(p1, p2)
	-- upvalues: GetFStringUGCValidateCurveAnimationMinLengthModule (copy), GetFStringUGCValidationMaxAnimationLengthModule (copy), ErrorSourceStringsModule (copy)
	local FullName = p2.animation and p2.animation:GetFullName()
	local AnimLength = p2.animLength
	local AsNumberResult = GetFStringUGCValidateCurveAnimationMinLengthModule.asNumber()
	
	if AnimLength <= AsNumberResult or GetFStringUGCValidationMaxAnimationLengthModule.asNumber() < AnimLength then
		local Data = {
			minLength = tostring(AsNumberResult),
			maxLength = GetFStringUGCValidationMaxAnimationLengthModule.asString()
		}
		
		if FullName then
			Data.animationName = FullName
		end
		p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_InvalidLength, Data, p2.animation)
	end
end

function Module.run(p1, p2)
	-- upvalues: validateCurveAnimClip (copy)
	for _, CurveAnimComputedFrame in p2.curveAnimComputedFrames do
		validateCurveAnimClip(p1, CurveAnimComputedFrame)
	end
end

return Module