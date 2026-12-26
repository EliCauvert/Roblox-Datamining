-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local UserModule = require(UserLib.Models.User)
local AddUsersModule = require(UserLib.Actions.AddUsers)
local SetFriendCountFunction = require(Parent.LegacyFriendsRodux).Actions.SetFriendCount
local FFlagRemoveUnusedFriendCountRoduxSlice = require(Parent.SharedFlags).FFlagRemoveUnusedFriendCountRoduxSlice

return function(p1)
	-- upvalues: UserModule (copy), AddUsersModule (copy), FFlagRemoveUnusedFriendCountRoduxSlice (copy), SetFriendCountFunction (copy)
	return function(p2)
		-- upvalues: p1 (copy), UserModule (upval), AddUsersModule (upval), FFlagRemoveUnusedFriendCountRoduxSlice (upval), SetFriendCountFunction (upval)
		local Total = 0
		local T = {}
		
		for _, Value in pairs(p1) do
			local Flag = false
			local Id = Value.id
			local IsFriend = Value.isFriend
			local A = 0
			assert(typeof(IsFriend) == "boolean", "Expected isFriend to be a string")
			local User = p2:getState().Users[Id]
			
			if User then
				if not UserModule.compare(User, Value) then
					Flag = true
					
					if User.isFriend ~= IsFriend then
						A = if IsFriend then 1 else -1
					end
				end
			else
				Flag = true
				A = if IsFriend then 1 else 0
			end
			if Flag then
				Total += A
				T[Id] = Value
			end
		end
		if next(T) then
			p2:dispatch(AddUsersModule(T))
		end
		if not FFlagRemoveUnusedFriendCountRoduxSlice and Total ~= 0 then
			p2:dispatch(SetFriendCountFunction(p2:getState().FriendCount + Total))
		end
	end
end