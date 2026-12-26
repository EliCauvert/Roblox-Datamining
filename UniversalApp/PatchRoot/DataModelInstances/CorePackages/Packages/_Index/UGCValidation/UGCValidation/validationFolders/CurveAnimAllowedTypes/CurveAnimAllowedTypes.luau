-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateAddObjectValueToAcceptableTypesModule = require(Parent.flags.getFFlagUGCValidateAddObjectValueToAcceptableTypes)
local Module = {
	categories = {
		ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION,
		ValidationEnumsModule.UploadCategory.ANIMATION
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.curveAnimations },
	expectedFailures = {},
	prereqTests = {
		ValidationEnumsModule.ValidationModule.CurveAnimDataAvailable
	}
}
local List = {
	"MarkerCurve", "AnimationRigData", "Folder", "Vector3Curve",
	"EulerRotationCurve", "FloatCurve"
}

if GetFFlagUGCValidateAddObjectValueToAcceptableTypesModule() then
	table.insert(List, "ObjectValue")
end
function Module.run(p1, p2)
	-- upvalues: List (copy), ErrorSourceStringsModule (copy)
	local Flag = nil
	for _, CurveAnimation in p2.curveAnimations do
		for _, Descendant in CurveAnimation:GetDescendants() do
			Flag = false
			
			for _, ClassName in List do
				if Descendant:IsA(ClassName) then
					Flag = true
					break
				end
			end
			if not Flag then
				p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_InvalidInstanceTypes, { allowedTypes = table.concat(List, ", ") })
				break
			end
		end
	end
end

return Module