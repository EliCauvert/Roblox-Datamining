local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local ChatCardEmphasisContextModule = require(script.Parent.ChatCardEmphasisContext)
local CreateChatCardEmphasisStoreModule = require(script.Parent.createChatCardEmphasisStore)

return if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatUI.ChatCardEmphasis.ChatCardEmphasisProvider else function(p1)
	-- upvalues: ReactModule (copy), CreateChatCardEmphasisStoreModule (copy), ChatCardEmphasisContextModule (copy)
	return ReactModule.createElement(ChatCardEmphasisContextModule.Provider, {
		value = ReactModule.useMemo(CreateChatCardEmphasisStoreModule, {})
	}, p1.children)
end