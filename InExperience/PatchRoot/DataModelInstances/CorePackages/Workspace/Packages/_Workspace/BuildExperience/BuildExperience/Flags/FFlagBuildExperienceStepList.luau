-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

return require(BuildExperience.Flags.FFlagBuildExperienceChainOfThought) and (require(Parent.DataHydration.CreatorAgentChat).FFlagBuildExperienceThoughtStatus and require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary))