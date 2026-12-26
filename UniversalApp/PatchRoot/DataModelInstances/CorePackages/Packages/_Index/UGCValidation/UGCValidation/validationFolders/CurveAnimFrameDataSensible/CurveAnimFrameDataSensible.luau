-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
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

local function areNumbersGood(...): boolean
	local function isNaN(p1): boolean
		return p1 ~= p1
	end
	
	local function isInfinite(p1): boolean --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
		return p1 == math.huge or p1 == -math.huge
	end
	
	for _, Value in { ... } do
		if Value ~= Value then
			return false
		elseif isInfinite(Value) then
			return false
		end
	end
	return true
end

local function validateCurveAnimClip(p1, p2)
	-- upvalues: areNumbersGood (copy), ErrorSourceStringsModule (copy)
	local FullName = p2.animation and p2.animation:GetFullName()
	
	for _, AnimFrame in p2.animFrames do
		for _, CF in AnimFrame do
			if not areNumbersGood(CF:GetComponents()) then
				p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_InvalidNumericalData, { animationName = FullName }, p2.animation)
				
				return
			end
		end
	end
	for _, PositionMagnitudeFrame in p2.positionMagnitudeFrames do
		for _, Value in PositionMagnitudeFrame do
			if not areNumbersGood(Value) then
				p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_InvalidNumericalData, { animationName = FullName }, p2.animation)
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