local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)

return if require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI) then require(Parent.BuildUI).ChatUI.ChatCardEmphasis.ChatCardEmphasisPositionContext else ReactModule.createContext(nil)