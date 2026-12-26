-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local FFlagChatInputBarGuardInvalidUtf8 = require(script:FindFirstAncestor("FriendsChat").Parent.SharedFlags).FFlagChatInputBarGuardInvalidUtf8

return game:DefineFastFlag("FriendsChatEnforceInputCharacterLimit2", false) and FFlagChatInputBarGuardInvalidUtf8