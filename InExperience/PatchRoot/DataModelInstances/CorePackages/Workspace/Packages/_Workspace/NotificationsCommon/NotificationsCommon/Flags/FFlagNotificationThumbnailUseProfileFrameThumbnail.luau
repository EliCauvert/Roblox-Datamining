-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local GetFFlagProfileFrameThumbnailEnabledFunction = require(script.Parent.Parent.Parent.SharedFlags).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("NotificationThumbnailUseProfileFrameThumbnail", false) and GetFFlagProfileFrameThumbnailEnabledFunction()