-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetFFlagProfileFrameThumbnailEnabledFunction = require(script:FindFirstAncestor("FlyoutSidePanel").Parent.SharedFlags).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("FlyoutAlternateEntryPointUseProfileFrameThumbnail", false) and GetFFlagProfileFrameThumbnailEnabledFunction()