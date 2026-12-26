-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ChatConstantsModule = require(script.Parent.Parent:WaitForChild("ChatConstants"))
local Module = {}
Module.__index = Module

function Module:SendSystemMessageToSelf(Text: string, p1, ExtraData)
	-- upvalues: ChatConstantsModule (copy)
	p1:AddMessageToChannel({
		ID = -1,
		FromSpeaker = nil,
		SpeakerUserId = 0,
		IsFiltered = true,
		OriginalChannel = p1.Name,
		MessageLength = string.len(Text),
		MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(Text)),
		Message = Text,
		MessageType = ChatConstantsModule.MessageTypeSystem,
		Time = os.time(),
		ExtraData = ExtraData
	})
end

return ({
	new = function()
		-- upvalues: Module (copy)
		local Meta = setmetatable({}, Module)
		Meta.COMMAND_MODULES_VERSION = 1
		Meta.KEY_COMMAND_PROCESSOR_TYPE = "ProcessorType"
		Meta.KEY_PROCESSOR_FUNCTION = "ProcessorFunction"
		Meta.IN_PROGRESS_MESSAGE_PROCESSOR = 0
		Meta.COMPLETED_MESSAGE_PROCESSOR = 1
		
		return Meta
	end
}).new()