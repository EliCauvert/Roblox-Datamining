-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TextChatService = game:GetService("TextChatService")
local ConstantsModule = require(script:FindFirstAncestor("ChatLineReporting").Common.Constants)

local function findTextChannel(ChildName)
	-- upvalues: TextChatService (copy)
	local ChildName1 = TextChatService:FindFirstChild(ChildName, true)
	while not ChildName1 do
		wait()
		ChildName1 = TextChatService:FindFirstChild(ChildName, true)
	end
	return ChildName1
end

function sendSystemMessage(SystemMessage)
	-- upvalues: findTextChannel (copy), ConstantsModule (copy)
	if SystemMessage then
		findTextChannel(ConstantsModule.ChannelTypes.System):DisplaySystemMessage(SystemMessage)
	end
end

return sendSystemMessage