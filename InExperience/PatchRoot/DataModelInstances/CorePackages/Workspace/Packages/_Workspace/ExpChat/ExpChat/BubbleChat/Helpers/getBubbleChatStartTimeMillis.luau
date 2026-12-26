-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local IsBorderlessBubbleChatMessageModule = require(script.Parent.isBorderlessBubbleChatMessage)
local _ = require(script.Parent.getBubbleChatDisplayText)

return function(p1)
	-- upvalues: IsBorderlessBubbleChatMessageModule (copy)
	return if IsBorderlessBubbleChatMessageModule(p1) and p1.bubbleChatReceivedAtMillis then p1.bubbleChatReceivedAtMillis else p1.timestamp.UnixTimestampMillis
end