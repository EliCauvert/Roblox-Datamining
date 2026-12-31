local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

if require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI) then
	return require(Parent.BuildUI).ChatUI.escapeRichText
else
	local config = {
		["&"] = "&amp;",
		["<"] = "&lt;",
		[">"] = "&gt;",
		["\""] = "&quot;",
		["'"] = "&apos;"
	}
	
	return function(Text: string): string
		-- upvalues: config (copy)
		return (string.gsub(Text, "[&<>\"']", config))
	end
end