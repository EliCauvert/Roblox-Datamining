-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("MomentsCreation").Parent.SharedFlags)
local FFlagMomentsCreationAudioSearchV2SortTypeModule = require(script.Parent.FFlagMomentsCreationAudioSearchV2SortType)

return game:DefineFastFlag("MomentsAvatarMomentAutoAddMusic", false) and (SharedFlagsModule.FFlagMomentsCreateAvatarPosts and FFlagMomentsCreationAudioSearchV2SortTypeModule)