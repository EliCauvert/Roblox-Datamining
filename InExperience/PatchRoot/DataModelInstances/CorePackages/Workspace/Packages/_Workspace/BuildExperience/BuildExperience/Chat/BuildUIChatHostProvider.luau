local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local ReactModule = require(Parent.React)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local BuildUIModule = if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI) else nil

return function(p1)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), ReactModule (copy), CreatorAgentChatModule (copy), BuildUIModule (copy)
	return if FFlagBuildExperienceUseBuildUIModule then ReactModule.createElement(BuildUIModule.ChatHost.ChatHostProvider, {
		host = ReactModule.useMemo(function()
			-- upvalues: CreatorAgentChatModule (upval)
			return {
				application = "Build",
				localToolHandlers = nil,
				prepareSend = nil,
				draftStorage = nil,
				selectionSource = nil,
				attachmentHost = nil,
				store = CreatorAgentChatModule.getCreatorAgentChatStore()
			}
		end, {})
	}, p1.children) else p1.children
end