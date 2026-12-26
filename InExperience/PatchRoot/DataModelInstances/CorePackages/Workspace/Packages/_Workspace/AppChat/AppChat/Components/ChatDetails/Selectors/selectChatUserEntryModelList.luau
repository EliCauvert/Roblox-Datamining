-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PopulateUserWithStateModule = require(script:FindFirstAncestor("AppChat").Users.populateUserWithState)
local LoggerModule = require(script.Parent.Parent.Logger)

return function(p1, List, p2)
	-- upvalues: PopulateUserWithStateModule (copy), LoggerModule (copy)
	local Users = p1.Users
	local T = {}
	
	for i, Value in pairs(List) do
		local User = Users[Value]
		local v1 = if p2 then p2[i] else nil
		
		if User then
			T[User.id] = PopulateUserWithStateModule(p1, User, v1)
		else
			LoggerModule:warning("user is required in selectChatUserEntryModelList")
		end
	end
	return T
end