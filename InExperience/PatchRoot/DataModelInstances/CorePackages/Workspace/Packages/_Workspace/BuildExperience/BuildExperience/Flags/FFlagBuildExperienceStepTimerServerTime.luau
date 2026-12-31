local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildExperienceStepTimerServerTime", false) and require(BuildExperience.Flags.FFlagBuildExperienceStepList)