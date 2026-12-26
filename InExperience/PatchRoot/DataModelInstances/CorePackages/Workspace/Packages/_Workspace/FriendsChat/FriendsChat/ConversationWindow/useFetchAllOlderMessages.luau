-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local PromiseModule = require(Parent.Promise)
local FetchOlderMessagesModule = require(Parent.AppChat.fetchOlderMessages)
local FIntAppChatGetAllMessagesDepthModule = require(Parent.AppChat.FIntAppChatGetAllMessagesDepth)
local NewResult = ExpChatSharedModule.Logger:new(script.Name)

return function(p1, p2): boolean
	-- upvalues: ReactModule (copy), FIntAppChatGetAllMessagesDepthModule (copy), PromiseModule (copy), FetchOlderMessagesModule (copy), NewResult (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), FIntAppChatGetAllMessagesDepthModule (upval), PromiseModule (upval), FetchOlderMessagesModule (upval), p1 (copy), NewResult (upval), UseStateResult2 (copy)
		if not p2 then return end
		local Flag = false
		
		local function fetchFrom(A)
			-- upvalues: Flag (ref), FIntAppChatGetAllMessagesDepthModule (upval), PromiseModule (upval), FetchOlderMessagesModule (upval), p1 (upval), fetchFrom (copy)
			if Flag or FIntAppChatGetAllMessagesDepthModule <= A then
				return PromiseModule.resolve()
			else
				return FetchOlderMessagesModule(p1):andThen(function(Result)
					-- upvalues: fetchFrom (upval), A (copy)
					if Result.response == nil then
						return nil
					else
						return fetchFrom(A + 1)
					end
				end)
			end
		end
		local ResolveResult = nil
		
		if Flag or FIntAppChatGetAllMessagesDepthModule <= 0 then
			ResolveResult = PromiseModule.resolve()
		else
			local A = 0
			ResolveResult = FetchOlderMessagesModule(p1):andThen(function(Result)
				-- upvalues: fetchFrom (copy), A (copy)
				if Result.response == nil then
					return nil
				else
					return fetchFrom(A + 1)
				end
			end)
		end
		ResolveResult:catch(function(Err)
			-- upvalues: Flag (ref), NewResult (upval), p1 (upval)
			if not Flag then
				NewResult:warning(`Failed to fetch older messages for {p1}: {tostring(Err)}`)
			end
		end):finally(function()
			-- upvalues: Flag (ref), UseStateResult2 (upval), p1 (upval)
			if not Flag then
				UseStateResult2(p1)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { p1, p2 })
	
	return not p2 or UseStateResult == p1
end