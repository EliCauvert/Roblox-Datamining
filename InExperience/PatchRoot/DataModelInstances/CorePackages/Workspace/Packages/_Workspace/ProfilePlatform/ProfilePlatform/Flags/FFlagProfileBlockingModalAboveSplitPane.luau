-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local FFlagEnableSplitPane = require(script:FindFirstAncestor("ProfilePlatform").Parent.SharedFlags).FFlagEnableSplitPane

return game:DefineFastFlag("ProfileBlockingModalAboveSplitPane", false) and FFlagEnableSplitPane