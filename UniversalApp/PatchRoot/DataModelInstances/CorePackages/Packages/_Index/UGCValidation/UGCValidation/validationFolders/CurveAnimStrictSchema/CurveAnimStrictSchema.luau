-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local BuildStaticCurveAnimationSchemaModule = require(Parent.util.buildStaticCurveAnimationSchema)
local ValidateInstanceTreeAgainstSchemaModule = require(Parent.util.validateInstanceTreeAgainstSchema)
local CurveAnimationHierarchyUtilsModule = require(Parent.util.CurveAnimationHierarchyUtils)

local function validateNoBodyPartDuplicates(Object, p1)
	-- upvalues: CurveAnimationHierarchyUtilsModule (copy), ErrorSourceStringsModule (copy)
	local T = {}
	
	for _, Folder in Object:GetDescendants() do
		if Folder:IsA("Folder") and CurveAnimationHierarchyUtilsModule.isBodyPartFolderNameValid(Folder.Name) then
			if T[Folder.Name] then
				p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_DuplicateBodyPartFolder, {
					bodyPartName = Folder.Name,
					instancePath = Folder:GetFullName()
				})
			end
			T[Folder.Name] = true
		end
	end
end

return {
	categories = {
		ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION,
		ValidationEnumsModule.UploadCategory.ANIMATION
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.curveAnimations },
	fflag = require(Parent.flags.getFFlagUGCValidateCurveAnimStrictSchema),
	expectedFailures = {},
	prereqTests = {
		ValidationEnumsModule.ValidationModule.CurveAnimDataAvailable
	},
	run = function(p2, p3)
		-- upvalues: BuildStaticCurveAnimationSchemaModule (copy), ValidateInstanceTreeAgainstSchemaModule (copy), ErrorSourceStringsModule (copy), validateNoBodyPartDuplicates (copy)
		for _, CurveAnimation in p3.curveAnimations do
			ValidateInstanceTreeAgainstSchemaModule(CurveAnimation, BuildStaticCurveAnimationSchemaModule, p2, {
				skipRootClassCheck = true,
				skipInstanceContext = true,
				missingErrorKey = ErrorSourceStringsModule.Keys.CurveAnim_StrictSchemaViolation,
				unauthorizedErrorKey = ErrorSourceStringsModule.Keys.CurveAnim_StrictSchemaViolation
			})
			validateNoBodyPartDuplicates(CurveAnimation, p2)
		end
	end
}