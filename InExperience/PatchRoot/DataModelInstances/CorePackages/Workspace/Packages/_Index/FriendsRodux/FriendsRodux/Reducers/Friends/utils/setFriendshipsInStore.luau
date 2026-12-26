-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local LlamaModule = require(script:FindFirstAncestor("FriendsRodux").Parent.llama)
local AddUserModule = require(script.Parent.addUser)
local RemoveUserModule = require(script.Parent.removeUser)

function difference(List, List1)
	local T = {}
	
	for _, Value in pairs(List) do
		T[Value] = true
	end
	for _, Value1 in pairs(List1) do
		T[Value1] = nil
	end
	local T1 = {}
	local Index = 0
	
	for _, Value2 in pairs(List) do
		if T[Value2] then
			Index += 1
			T1[Index] = Value2
		end
	end
	return T1
end

return function(JoinResult, p1)
	-- upvalues: LlamaModule (copy), AddUserModule (copy), RemoveUserModule (copy)
	local Text = tostring(p1.namedIds.users)
	local JoinResultEntry = JoinResult[Text] or {}
	local MapResult = LlamaModule.List.map(LlamaModule.Dictionary.values(p1.responseBody.data), function(p2): string
		return (tostring(p2.id))
	end)
	local DifferenceResult = difference(JoinResultEntry, MapResult)
	
	for i, Value in pairs((difference(MapResult, JoinResultEntry))) do
		JoinResult = LlamaModule.Dictionary.join(JoinResult, {
			[Text] = AddUserModule(JoinResult[Text], Value),
			[Value] = AddUserModule(JoinResult[Value], Text)
		})
	end
	for i, Value1 in pairs(DifferenceResult) do
		JoinResult = LlamaModule.Dictionary.join(JoinResult, {
			[Text] = RemoveUserModule(JoinResult[Text], Value1),
			[Value1] = RemoveUserModule(JoinResult[Value1], Text)
		})
	end
	for i, Value2 in pairs(JoinResult) do
		if LlamaModule.isEmpty(Value2) then
			JoinResult[i] = nil
		end
	end
	return JoinResult
end