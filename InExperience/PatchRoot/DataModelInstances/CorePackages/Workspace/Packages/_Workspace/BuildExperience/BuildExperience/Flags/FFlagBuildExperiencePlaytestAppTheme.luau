-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("BuildExperience").Parent.SharedFlags)

return game:DefineFastFlag("BuildExperiencePlaytestAppTheme", false) and (SharedFlagsModule.FFlagBuildExperienceLibraryAppTheme and SharedFlagsModule.FFlagBuildExperienceLibrary)