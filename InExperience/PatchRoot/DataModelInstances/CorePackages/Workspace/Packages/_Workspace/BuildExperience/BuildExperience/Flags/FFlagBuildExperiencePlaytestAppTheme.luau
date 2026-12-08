local SharedFlagsModule = require(script:FindFirstAncestor("BuildExperience").Parent.SharedFlags)

return game:DefineFastFlag("BuildExperiencePlaytestAppTheme", false) and (SharedFlagsModule.FFlagBuildExperienceLibraryAppTheme and SharedFlagsModule.FFlagBuildExperienceLibrary)