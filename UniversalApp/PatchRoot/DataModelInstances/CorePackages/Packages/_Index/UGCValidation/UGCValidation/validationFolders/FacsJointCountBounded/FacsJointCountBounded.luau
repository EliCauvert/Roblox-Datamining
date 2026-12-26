-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateFacsJointCountBoundedModule = require(Parent.flags.getFFlagUGCValidateFacsJointCountBounded)
local GetFIntUGCValidateFacsJointCountMaximumModule = require(Parent.flags.getFIntUGCValidateFacsJointCountMaximum)

return {
	categories = { ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD },
	requiredData = { ValidationEnumsModule.SharedDataMember.renderMeshesData },
	fflag = GetFFlagUGCValidateFacsJointCountBoundedModule,
	expectedFailures = { "Asset_EF_DynamicHeadExcessiveFacs" },
	run = function(p1, p2)
		-- upvalues: GetFIntUGCValidateFacsJointCountMaximumModule (copy), ErrorSourceStringsModule (copy)
		local Count = #p2.renderMeshesData.Head.editable:GetBones()
		local FIntUGCValidateFacsJointCountMaximumModule = GetFIntUGCValidateFacsJointCountMaximumModule()
		
		if FIntUGCValidateFacsJointCountMaximumModule < Count then
			p1:fail(ErrorSourceStringsModule.Keys.FacsJointCountBounded, {
				maxFacsJointCount = string.format("%d", FIntUGCValidateFacsJointCountMaximumModule),
				actualJointCount = string.format("%d", Count)
			})
		end
	end
}