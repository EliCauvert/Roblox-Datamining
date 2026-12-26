-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script.Parent.Parent.Parent
local PublishService = game:GetService("PublishService")
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
game:DefineFastFlag("UGCValidateEmoteAttributes", false)
local EmoteIsUGCAttributeName = ConstantsModule.EmoteIsUGCAttributeName
local EmoteMaxPartTranslationAttributeName = ConstantsModule.EmoteMaxPartTranslationAttributeName

local function toFiniteNumber(Attribute: number) --[[ Line: 18 | Recovered 2 calls inlined by the compiler ]]
	return if typeof(Attribute) == "number" and Attribute > -math.huge and Attribute < math.huge then Attribute else nil
end

return {
	categories = { ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION },
	requiredData = {},
	conditionalData = { ValidationEnumsModule.SharedDataMember.curveAnimations },
	fflag = function()
		return game:GetFastFlag("UGCValidateEmoteAttributes") and game:GetEngineFeature("EngineTagEmoteMaxPartTranslation")
	end,
	expectedFailures = {},
	prereqTests = {},
	run = function(p1, p2)
		-- upvalues: EmoteIsUGCAttributeName (copy), ErrorSourceStringsModule (copy), EmoteMaxPartTranslationAttributeName (copy), PublishService (copy), toFiniteNumber (copy)
		local FiniteNumber1 = nil
		local FiniteNumber = nil
		for _, CurveAnimation in p2.curveAnimations do
			if CurveAnimation:GetAttribute(EmoteIsUGCAttributeName) ~= true then
				p1:fail(ErrorSourceStringsModule.Keys.EmoteAnimation_InvalidUGCAttribute)
				break
			end
			local Attribute: number = CurveAnimation:GetAttribute(EmoteMaxPartTranslationAttributeName)
			FiniteNumber = toFiniteNumber(Attribute)
			
			if FiniteNumber == nil then
				p1:fail(ErrorSourceStringsModule.Keys.EmoteAnimation_InvalidMaxPartTranslationAttribute)
				break
			end
			local CurveAnimationClone = CurveAnimation:Clone()
			PublishService:TagEmoteAnimation(CurveAnimationClone)
			local Attribute1: number = CurveAnimationClone:GetAttribute(EmoteMaxPartTranslationAttributeName)
			FiniteNumber1 = toFiniteNumber(Attribute1)
			CurveAnimationClone:Destroy()
			
			if FiniteNumber1 == nil then
				p1:fail(ErrorSourceStringsModule.Keys.EmoteAnimation_MaxPartTranslationCalcFailed)
				break
			end
			if math.abs(FiniteNumber - FiniteNumber1) > 0.00001 then
				p1:fail(ErrorSourceStringsModule.Keys.EmoteAnimation_MaxPartTranslationMismatch, {
					taggedTranslation = tostring(FiniteNumber),
					calculatedTranslation = tostring(FiniteNumber1)
				})
				break
			end
		end
	end
}