local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

if require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI) then
	return require(Parent.BuildUI).ChatCore.sessionPromptMessageFilter
else
	local Patterns = { "<system_reminder>.-</system_reminder>" }
	
	return {
		shouldOptimisticallyDisplay = function(Text: string): boolean
			-- upvalues: Patterns (copy)
			for _, pattern in Patterns do
				if string.find(Text, pattern) ~= nil then
					return false
				end
			end
			return true
		end
	}
end