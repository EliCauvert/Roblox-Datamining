local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local GameTileRequestsModule = require(GameTile.Generated.GameTileRequests)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GameTileRequestsModule (copy), EncodeJsonModule (copy), SessionsModule (copy)
	return GameTileRequestsModule.PostUserSignal({
		userSignalEvents = {
			{
				signalValueType = "String",
				signalValue = { stringValue = EncodeJsonModule(p1.payload) },
				timestampMs = tostring(GetRuntimeHostFunction().clock.wallTimeMillis()),
				signalEntity = {
					assetType = "PowerSearch",
					id = p1.searchSessionId,
					signalOrigin = {
						topicId = "PowerSearch",
						productSurface = p1.productSurface,
						subIds = { "PowerSearch" }
					}
				},
				signalType = p1.signalType,
				omniSessionId = SessionsModule.homePageSessionInfo.metadata.omniSessionId.get()
			}
		}
	})
end