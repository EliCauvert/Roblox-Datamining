-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("AppChat").Parent.SharedFlags)
local FIntFriendsChatModeratedMaskMinLength = SharedFlagsModule.FIntFriendsChatModeratedMaskMinLength
local FIntFriendsChatModeratedMaskMaxLength = SharedFlagsModule.FIntFriendsChatModeratedMaskMaxLength

return function(Text: string): string
	-- upvalues: FIntFriendsChatModeratedMaskMaxLength (copy), FIntFriendsChatModeratedMaskMinLength (copy)
	return string.rep("#", FIntFriendsChatModeratedMaskMinLength + string.byte(Text, #Text) % (FIntFriendsChatModeratedMaskMaxLength - FIntFriendsChatModeratedMaskMinLength + 1))
end