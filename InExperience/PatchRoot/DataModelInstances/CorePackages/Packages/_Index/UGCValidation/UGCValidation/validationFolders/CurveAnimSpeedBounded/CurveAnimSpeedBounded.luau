-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidationMaxAnimationDeltasModule = require(Parent.flags.GetFStringUGCValidationMaxAnimationDeltas)
local GetFIntUGCValidateMaxAnimationFPSModule = require(Parent.flags.getFIntUGCValidateMaxAnimationFPS)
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
	-- upvalues: GetFIntUGCValidateMaxAnimationFPSModule (copy), GetFStringUGCValidationMaxAnimationDeltasModule (copy), ErrorSourceStringsModule (copy)
	local FullName = p2.animation and p2.animation:GetFullName()
	local AnimFrames = p2.animFrames
	local A = 1 / GetFIntUGCValidateMaxAnimationFPSModule()
	local B = A / 1 / 30
	local ScaledAsNumberResult = GetFStringUGCValidationMaxAnimationDeltasModule.asNumber() * B
	local ScaledAsNumberResult1 = GetFStringUGCValidationMaxAnimationDeltasModule.asNumber() * 30
	local T = {}
	local Distance = nil
	
	for i, AnimFrame in AnimFrames do
		for BodyPart, Value in AnimFrame do
			local Entry = T[BodyPart]
			
			if Entry then
				Distance = (Value.Position - Entry.Position).Magnitude
				
				if ScaledAsNumberResult < Distance then
					local Data = {
						time = string.format("%.2f", (i - 1) * A),
						bodyPart = BodyPart,
						speed = string.format("%.2f", Distance / B * 30),
						maxSpeed = string.format("%.2f", ScaledAsNumberResult1)
					}
					
					if FullName then
						Data.animationName = FullName
					end
					p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_SpeedTooFast, Data, p2.animation)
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