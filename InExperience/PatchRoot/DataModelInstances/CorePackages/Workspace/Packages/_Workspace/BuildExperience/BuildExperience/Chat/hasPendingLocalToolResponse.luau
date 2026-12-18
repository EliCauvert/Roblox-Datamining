local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceManageDevProductModule = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local _ = require(script.Parent.chatTypes)

local function hasPendingLocalToolResponse(p1): boolean
	-- upvalues: FFlagBuildExperienceManageDevProductModule (copy)
	for i in p1.askUserByToolCallId do
		if not p1.submittedToolCallIds[i] then
			return true
		end
	end
	for i1 in p1.planByToolCallId do
		if not p1.submittedToolCallIds[i1] then
			return true
		end
	end
	if FFlagBuildExperienceManageDevProductModule then
		for i2 in p1.devProductByToolCallId do
			if not p1.submittedToolCallIds[i2] then
				return true
			end
		end
	end
	return false
end

return if FFlagBuildExperienceUseBuildUIModule and FFlagBuildExperienceManageDevProductModule then require(Parent.BuildUI).ChatCore.hasPendingLocalToolResponse else hasPendingLocalToolResponse