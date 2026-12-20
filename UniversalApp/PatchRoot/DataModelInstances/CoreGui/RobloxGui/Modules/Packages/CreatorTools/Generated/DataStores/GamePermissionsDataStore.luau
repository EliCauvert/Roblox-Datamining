local CreatorTools = script:FindFirstAncestor("CreatorTools")
local Parent = CreatorTools.Parent
local CreatorToolsRequestsModule = require(CreatorTools.Generated.CreatorToolsRequests)
local GamePermissionsModule = require(CreatorTools.StoreExtensions.GamePermissions)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("CreatorTools.GamePermissions", function(p1)
	-- upvalues: GamePermissionsModule (copy), CreatorToolsRequestsModule (copy), CreateEntityStoreModule (copy)
	local NewGamePermissions = GamePermissionsModule.create(p1)
	
	return (CreateEntityStoreModule(p1, {
		name = "CreatorTools.GamePermissions",
		resolver = {
			canMultiGet = false,
			shouldReplaceItems = true,
			logError = NewGamePermissions.logError
		},
		fetchData = function(p2)
			-- upvalues: CreatorToolsRequestsModule (upval), NewGamePermissions (copy)
			return CreatorToolsRequestsModule.GetUniversePermissions({ universeId = tonumber(p2) }):andThen(function(Result)
				-- upvalues: NewGamePermissions (upval), p2 (copy)
				return NewGamePermissions.fromResponse(Result, p2)
			end)
		end
	}))
end)