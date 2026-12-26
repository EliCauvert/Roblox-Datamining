-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidateAnimationHeightTolModule = require(Parent.flags.GetFStringUGCValidateAnimationHeightTol)
local GetFStringUGCValidationMaxAnimationBoundsModule = require(Parent.flags.GetFStringUGCValidationMaxAnimationBounds)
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
	-- upvalues: GetFIntUGCValidateMaxAnimationFPSModule (copy), GetFStringUGCValidateAnimationHeightTolModule (copy), GetFStringUGCValidationMaxAnimationBoundsModule (copy), ErrorSourceStringsModule (copy)
	local FullName = p2.animation and p2.animation:GetFullName()
	local AnimFrames = p2.animFrames
	local AnimLength: number = p2.animLength
	local v1 = 1 / GetFIntUGCValidateMaxAnimationFPSModule()
	local AsNumberResult = GetFStringUGCValidateAnimationHeightTolModule.asNumber()
	local AsNumberResult1 = GetFStringUGCValidationMaxAnimationBoundsModule.asNumber()
	
	for i, AnimFrame in AnimFrames do
		for BodyPart, Value in AnimFrame do
			if Value.Position.Y < AsNumberResult then
				local Data = {
					time = string.format("%.2f", (math.min(AnimLength, (i - 1) * v1))),
					bodyPart = BodyPart,
					height = string.format("%.2f", Value.Position.Y),
					minHeight = GetFStringUGCValidateAnimationHeightTolModule.asString()
				}
				
				if FullName then
					Data.animationName = FullName
				end
				p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_PartTooLow, Data, p2.animation)
				break
			elseif AsNumberResult1 < Value.Position.Magnitude then
				local Data = {
					time = string.format("%.2f", (math.min(AnimLength, (i - 1) * v1))),
					bodyPart = BodyPart,
					distance = string.format("%.2f", Value.Position.Magnitude),
					maxDistance = GetFStringUGCValidationMaxAnimationBoundsModule.asString()
				}
				
				if FullName then
					Data.animationName = FullName
				end
				p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_PartTooFar, Data, p2.animation)
				break
			end
		end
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