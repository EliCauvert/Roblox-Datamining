-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("AppChat").Parent.AppChatNetworking)
local BuildValidMessagesModule = require(script.Parent.buildValidMessages)
local IngestBatchModule = require(script.Parent.ingestBatch)
local IngestOperationModule = require(script.Parent.IngestOperation)

return function(p1, p2, p3)
	-- upvalues: BuildValidMessagesModule (copy), IngestBatchModule (copy), IngestOperationModule (copy)
	return IngestBatchModule(p1, BuildValidMessagesModule(p1, p2), IngestOperationModule.AppendAndAdvanceCursor, p3)
end