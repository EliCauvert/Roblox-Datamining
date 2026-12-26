-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("UserBlockingRodux").Parent
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)

return function(p1)
	-- upvalues: RoduxModule (copy), CryoModule (copy)
	local UserBlockingNetworking = p1.userBlockingNetworking
	
	return RoduxModule.createReducer({}, {
		[UserBlockingNetworking.BlockUserById.Succeeded.name] = function(p2, p3)
			-- upvalues: CryoModule (upval)
			return CryoModule.Dictionary.join(p2, { [tostring(p3.namedIds.users)] = true })
		end,
		[UserBlockingNetworking.UnblockUserById.Succeeded.name] = function(p2, p3)
			-- upvalues: CryoModule (upval)
			return CryoModule.Dictionary.join(p2, { [tostring(p3.namedIds.users)] = false })
		end,
		[UserBlockingNetworking.IsBlockedById.Succeeded.name] = function(p2, p3)
			-- upvalues: CryoModule (upval)
			return CryoModule.Dictionary.join(p2, { [tostring(p3.namedIds.users)] = p3.responseBody or false })
		end
	})
end