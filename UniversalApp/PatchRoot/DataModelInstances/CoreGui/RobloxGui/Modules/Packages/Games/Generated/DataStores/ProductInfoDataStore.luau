local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local ProductInfoModule = require(Games.StoreExtensions.ProductInfo)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.ProductInfo", function(p1)
	-- upvalues: ProductInfoModule (copy), GamesRequestsModule (copy), CreateEntityStoreModule (copy)
	local NewProductInfo = ProductInfoModule.create(p1)
	
	return (CreateEntityStoreModule(p1, {
		name = "Games.ProductInfo",
		resolver = {
			requestBatchSize = 100,
			shouldReplaceItems = true,
			logError = NewProductInfo.logError
		},
		fetchData = function(List)
			-- upvalues: GamesRequestsModule (upval), NewProductInfo (copy)
			local List1 = {}
			
			for i in List do
				table.insert(List1, i)
			end
			table.sort(List1)
			
			return GamesRequestsModule.GetGamesProductInfo({ universeIds = table.concat(List1, ",") }):andThen(function(Result)
				-- upvalues: NewProductInfo (upval), List1 (copy)
				return NewProductInfo.fromResponse(Result, List1)
			end, function()
				return {}
			end)
		end
	}))
end)