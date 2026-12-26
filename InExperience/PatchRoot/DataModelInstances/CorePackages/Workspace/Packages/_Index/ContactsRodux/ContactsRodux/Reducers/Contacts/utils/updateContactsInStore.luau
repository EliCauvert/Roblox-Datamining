-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Types = Parent.Types
local Parent1 = Parent.Parent
local _ = require(Types.ActionTypes)
local _ = require(Types.ReducerTypes)
local DashModule = require(Parent1.Dash)

return function(p1, p2)
	-- upvalues: DashModule (copy)
	local T = {}
	DashModule.forEach(p2.responseBody.userContactsEntities, function(p3)
		-- upvalues: T (copy)
		T[p3.id] = {
			contactName = p3.name,
			mutualContacts = p3.mutualContacts,
			avatarAssetHashId = p3.avatarAssetHashId,
			headshotThumbnailUrl = p3.headshotThumbnailUrl,
			avatarThumbnailUrl = p3.avatarThumbnailUrl
		}
	end)
	
	return DashModule.join(p1, T)
end