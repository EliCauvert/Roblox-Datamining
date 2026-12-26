-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildExperiencePaywallBlockTelemetry", false) and require(BuildExperience.Parent.SharedFlags).FFlagBuildExperiencePromptFailureTelemetry