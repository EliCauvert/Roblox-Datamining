-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)

return RoduxModule.createReducer({}, {
	[require(SocialProof.Networking.NetworkingSocialProof).GetConnectionsByEntityId.Succeeded.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		local T = {}
		local Connections = p2.responseBody.connections
		local TotalCount = p2.responseBody.totalCount
		local EntityId = p2.postBody.entityId
		local EntityType = p2.postBody.entityType
		local ConnectionType = p2.postBody.connectionType
		
		if not T[ConnectionType] then
			T[ConnectionType] = {}
		end
		if not T[ConnectionType][EntityType] then
			T[ConnectionType][EntityType] = {}
		end
		T[ConnectionType][EntityType][EntityId] = {
			totalConnections = TotalCount,
			userIds = if Connections then CryoModule.List.map(Connections, function(p3): string
				return (tostring(p3.id))
			end) else {}
		}
		
		return CryoModule.Dictionary.union(p1, T)
	end
})