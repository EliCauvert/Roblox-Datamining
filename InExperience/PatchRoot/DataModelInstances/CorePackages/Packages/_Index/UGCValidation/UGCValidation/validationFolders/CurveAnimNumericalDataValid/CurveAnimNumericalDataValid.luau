-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidationMaxAnimationLengthModule = require(Parent.flags.GetFStringUGCValidationMaxAnimationLength)
local GetFStringUGCValidateFrameDeltaKeyTimeTolModule = require(Parent.flags.GetFStringUGCValidateFrameDeltaKeyTimeTol)
local GetFIntUGCValidateMaxAnimationFPSModule = require(Parent.flags.getFIntUGCValidateMaxAnimationFPS)
local GetFIntUGCValidateMaxMarkerCurveValueLengthModule = require(Parent.flags.getFIntUGCValidateMaxMarkerCurveValueLength)
local GetFIntUGCValidateMaxTotalInternalMarkersModule = require(Parent.flags.getFIntUGCValidateMaxTotalInternalMarkers)
local Categories = {
	ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION,
	ValidationEnumsModule.UploadCategory.ANIMATION
}
local RequiredData = { ValidationEnumsModule.SharedDataMember.curveAnimations }
local PrereqTests = {
	ValidationEnumsModule.ValidationModule.CurveAnimDataAvailable
}

local function areNumbersGood(...): boolean
	local function isNaN(p1): boolean
		return p1 ~= p1
	end
	
	local function isInfinite(p1): boolean --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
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

return {
	categories = Categories,
	requiredData = RequiredData,
	expectedFailures = {},
	prereqTests = PrereqTests,
	run = function(p1, p2)
		-- upvalues: GetFIntUGCValidateMaxAnimationFPSModule (copy), GetFStringUGCValidateFrameDeltaKeyTimeTolModule (copy), GetFStringUGCValidationMaxAnimationLengthModule (copy), GetFIntUGCValidateMaxTotalInternalMarkersModule (copy), ErrorSourceStringsModule (copy), areNumbersGood (copy), GetFIntUGCValidateMaxMarkerCurveValueLengthModule (copy)
		local ScaledFIntUGCValidateMaxAnimationFPSModule = 1 / GetFIntUGCValidateMaxAnimationFPSModule() * GetFStringUGCValidateFrameDeltaKeyTimeTolModule.asNumber()
		local Ceiled = math.ceil(1 / ScaledFIntUGCValidateMaxAnimationFPSModule * GetFStringUGCValidationMaxAnimationLengthModule.asNumber())
		local Markers = nil
		local Smallest = nil
		
		for _, CurveAnimation in p2.curveAnimations do
			for _, Descendant in CurveAnimation:GetDescendants() do
				if not Descendant:IsA("MarkerCurve") then
					if Descendant:IsA("FloatCurve") then
						local Keys = Descendant:GetKeys()
						
						if Ceiled < #Keys then
							p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_TooManyKeys, { maxAllowed = tostring(Ceiled) })
							break
						end
						local Time = nil
						
						for _, Key in Keys do
							if not Key.Time or not areNumbersGood(Key.Time) or not Key.Value or not areNumbersGood(Key.Value) then
								p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_InvalidCurveData)
								break
							end
							if Time then
								if Key.Time < Time + ScaledFIntUGCValidateMaxAnimationFPSModule then
									p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_KeysTooClose, {
										curvePath = `{if Descendant.Parent.Parent then Descendant.Parent.Parent.Name else "-"}.{Descendant.Parent.Name}.{Descendant.Name}`,
										maxFPS = tostring(GetFIntUGCValidateMaxAnimationFPSModule())
									})
									break
								end
							elseif Key.Time < 0 then
								p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_NegativeKeyTime, {
									curvePath = `{if Descendant.Parent.Parent then Descendant.Parent.Parent.Name else "-"}.{Descendant.Parent.Name}.{Descendant.Name}`
								})
								break
							end
							Time = Key.Time
						end
					end
					continue
				end
				Markers = Descendant:GetMarkers()
				Smallest = math.min(GetFIntUGCValidateMaxTotalInternalMarkersModule(), Ceiled)
				
				if Smallest < #Markers then
					p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_TooManyMarkers, {
						count = tostring(#Markers),
						maxAllowed = tostring(Smallest)
					})
					break
				end
				for _, Marker in Markers do
					if not Marker.Time or not areNumbersGood(Marker.Time) or not Marker.Value or GetFIntUGCValidateMaxMarkerCurveValueLengthModule() < #Marker.Value then
						p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_InvalidMarkerData)
						break
					end
				end
			end
		end
	end
}