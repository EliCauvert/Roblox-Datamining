-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateCurveAnimRotationSpeedModule = require(Parent.flags.getFFlagUGCValidateCurveAnimRotationSpeed)
local GetFIntUGCValidateMaxAnimationFPSModule = require(Parent.flags.getFIntUGCValidateMaxAnimationFPS)
local GetFIntUGCValidationMaxAnimationRotationSpeedPerSecondModule = require(Parent.flags.getFIntUGCValidationMaxAnimationRotationSpeedPerSecond)
local Categories = {
	ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION,
	ValidationEnumsModule.UploadCategory.ANIMATION
}
local RequiredData = {
	ValidationEnumsModule.SharedDataMember.curveAnimations,
	ValidationEnumsModule.SharedDataMember.curveAnimComputedFrames
}
local PrereqTests = {
	ValidationEnumsModule.ValidationModule.CurveAnimDataAvailable
}

local function validateCurveAnimClip(p1, p2)
	-- upvalues: GetFFlagUGCValidateCurveAnimRotationSpeedModule (copy), GetFIntUGCValidateMaxAnimationFPSModule (copy), GetFIntUGCValidationMaxAnimationRotationSpeedPerSecondModule (copy), ErrorSourceStringsModule (copy)
	local FullName = p2.animation and p2.animation:GetFullName()
	
	if not GetFFlagUGCValidateCurveAnimRotationSpeedModule() then return end
	local AnimFrames = p2.animFrames
	local v1 = 1 / GetFIntUGCValidateMaxAnimationFPSModule()
	local FIntUGCValidationMaxAnimationRotationSpeedPerSecondModule = GetFIntUGCValidationMaxAnimationRotationSpeedPerSecondModule()
	local FIntUGCValidationMaxAnimationRotationSpeedPerSecondModuleRatio = FIntUGCValidationMaxAnimationRotationSpeedPerSecondModule / GetFIntUGCValidateMaxAnimationFPSModule()
	local T = {}
	local Degrees = nil
	
	for i, AnimFrame in AnimFrames do
		for BodyPart, Value in AnimFrame do
			local Entry = T[BodyPart]
			
			if Entry then
				Degrees = math.deg((math.abs((Value:AngleBetween(Entry)))))
				
				if FIntUGCValidationMaxAnimationRotationSpeedPerSecondModuleRatio < Degrees then
					local Data = {
						time = string.format("%.2f", (i - 1) * v1),
						bodyPart = BodyPart,
						speed = string.format("%.2f", Degrees * GetFIntUGCValidateMaxAnimationFPSModule()),
						maxSpeed = tostring(FIntUGCValidationMaxAnimationRotationSpeedPerSecondModule)
					}
					
					if FullName then
						Data.animationName = FullName
					end
					p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_RotationTooFast, Data, p2.animation)
					break
				end
			end
		end
		T = AnimFrame
	end
end

return {
	categories = Categories,
	requiredData = RequiredData,
	expectedFailures = {},
	prereqTests = PrereqTests,
	run = function(p3, p4)
		-- upvalues: validateCurveAnimClip (copy)
		for _, CurveAnimComputedFrame in p4.curveAnimComputedFrames do
			validateCurveAnimClip(p3, CurveAnimComputedFrame)
		end
	end
}