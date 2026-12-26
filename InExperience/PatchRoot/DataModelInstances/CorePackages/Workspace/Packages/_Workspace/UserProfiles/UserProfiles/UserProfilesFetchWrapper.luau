-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("UserProfiles").Parent
local _ = require(Parent.ApolloClient)
local _ = require(Parent.React)
local UseUserProfilesFetchFunction = require(script.Parent.Hooks).useUserProfilesFetch

return function(p1)
	-- upvalues: UseUserProfilesFetchFunction (copy)
	local UseUserProfilesFetchResult = UseUserProfilesFetchFunction({ userIds = p1.userIds, query = p1.query })
	
	return p1.renderComponent(UseUserProfilesFetchResult)
end