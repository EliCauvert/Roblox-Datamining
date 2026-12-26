-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local PromiseModule = require(AppChat.Parent.Promise)
local FIntAppChatReactionsRefetchDebounceMsModule = require(AppChat.Flags.FIntAppChatReactionsRefetchDebounceMs)
local FetchMessageReactionsModule = require(script.Parent.fetchMessageReactions)
local T = {}

local function fetchBatch(Key, MessageIds)
	-- upvalues: T (copy), FetchMessageReactionsModule (copy), PromiseModule (copy)
	T[Key] = nil
	local List = {}
	
	for i = 1, #MessageIds, 20 do
		table.insert(List, FetchMessageReactionsModule(Key, table.move(MessageIds, i, math.min(i + 20 - 1, #MessageIds), 1, {})))
	end
	return PromiseModule.all(List)
end

return function(Key, Value)
	-- upvalues: T (copy), PromiseModule (copy), FIntAppChatReactionsRefetchDebounceMsModule (copy), fetchBatch (copy)
	local Entry = T[Key]
	
	if Entry == nil then
		local MessageIds = {}
		local Data = {
			messageIds = MessageIds,
			promise = PromiseModule.new(function(p1)
				-- upvalues: FIntAppChatReactionsRefetchDebounceMsModule (upval)
				task.delay(FIntAppChatReactionsRefetchDebounceMsModule / 1000, p1)
			end):andThen(function()
				-- upvalues: fetchBatch (upval), Key (copy), MessageIds (copy)
				return fetchBatch(Key, MessageIds)
			end)
		}
		T[Key] = Data
		Entry = Data
	end
	if not table.find(Entry.messageIds, Value) then
		table.insert(Entry.messageIds, Value)
	end
	return Entry.promise
end