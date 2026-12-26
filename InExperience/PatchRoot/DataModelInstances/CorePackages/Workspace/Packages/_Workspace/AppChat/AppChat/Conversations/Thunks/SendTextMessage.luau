-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SendMessageUsingPolicyModule = require(script.Parent.SendMessageUsingPolicy)
local SendChatTextMessagePolicyModule = require(script.Parent.SendPolicies.SendChatTextMessagePolicy)

return function(p1, p2, p3, p4)
	-- upvalues: SendChatTextMessagePolicyModule (copy), SendMessageUsingPolicyModule (copy)
	return SendMessageUsingPolicyModule((SendChatTextMessagePolicyModule:new(p1, p2, p3, p4)))
end