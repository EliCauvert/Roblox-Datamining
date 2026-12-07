local SignalsModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.Signals)
local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.TypingTypes)

local function isSameList(List, p1): boolean
	if #List ~= #p1 then
		return false
	end
	for i, value in List do
		if p1[i] ~= value then
			return false
		end
	end
	return true
end

local function isOlder(A, B): boolean
	return if A.entry.startedAt == B.entry.startedAt then A.entry.order < B.entry.order else A.entry.startedAt < B.entry.startedAt
end

return function(p2, p3)
	-- upvalues: SignalsModule (copy), isOlder (copy), ConstantsModule (copy), isSameList (copy)
	return SignalsModule.createComputed(function(p4)
		-- upvalues: p2 (copy), p3 (copy), isOlder (upval), ConstantsModule (upval)
		local Typer = p2.getTypers(p4)[p3]
		local MutedUserIds = p2.getMutedUserIds(p4)
		
		if Typer == nil then
			return {}
		end
		local List = {}
		
		for UserId, Entry in Typer do
			local IsLocalUserIdMatch = UserId == p2.localUserId
			
			if (not IsLocalUserIdMatch or p2.showSelf) and (not MutedUserIds[tostring(UserId)] and (IsLocalUserIdMatch or p2.isUserPresent(UserId))) then
				table.insert(List, { userId = UserId, entry = Entry })
			end
		end
		table.sort(List, isOlder)
		local List1 = {}
		
		for i = 1, math.min(#List, ConstantsModule.MAX_TYPERS) do
			table.insert(List1, List[i].userId)
		end
		return List1
	end, isSameList)
end