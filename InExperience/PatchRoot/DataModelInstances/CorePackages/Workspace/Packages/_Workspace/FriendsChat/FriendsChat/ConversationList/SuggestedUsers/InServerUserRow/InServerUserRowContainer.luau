-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local UserListModule = require(Parent.UserList)
local UseInServerUserRowViewModelModule = require(script.Parent.useInServerUserRowViewModel)

return function(p1)
	-- upvalues: UseInServerUserRowViewModelModule (copy), ReactModule (copy), UserListModule (copy)
	local UseInServerUserRowViewModelModuleResult = UseInServerUserRowViewModelModule(p1)
	
	if UseInServerUserRowViewModelModuleResult == nil then
		return nil
	else
		return ReactModule.createElement(UserListModule.UserRow, UseInServerUserRowViewModelModuleResult)
	end
end