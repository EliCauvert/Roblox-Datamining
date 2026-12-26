-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent:WaitForChild("ChatSettings"))
local UtilModule = require(script.Parent:WaitForChild("Util"))

function CreateUnknownMessageLabel(p1)
	print("No message creator for message: " .. p1.Message)
end

return {
	[UtilModule.KEY_MESSAGE_TYPE] = "UnknownMessage",
	[UtilModule.KEY_CREATOR_FUNCTION] = CreateUnknownMessageLabel
}