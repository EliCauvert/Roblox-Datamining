-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local DashModule = require(DataHydration.Parent.Dash)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchGameIconsModule = require(script.Parent.fetchGameIcons)
local _ = require(script.Parent.GameIconStoreTypes)
local GameIconSizeModule = require(script.Parent.GameIconSize)
local GameIconConstantsModule = require(script.Parent.GameIconConstants)
local SizeStringFunction = GameIconConstantsModule.sizeString
local FIntGameIconSmallSizePx = GameIconConstantsModule.FIntGameIconSmallSizePx
local FIntGameIconLargeSizePx = GameIconConstantsModule.FIntGameIconLargeSizePx

local function toId(p1): string --[[ Line: 31 | Recovered 3 calls inlined by the compiler ]]
	return (tostring(p1))
end

local function toIds(List) --[[ Line: 35 | Recovered 3 calls inlined by the compiler ]]
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, (tostring(Value)))
	end
	return List1
end

local function createResolver(Size)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), DashModule (copy), FetchGameIconsModule (copy)
	local DataCacheModule = CreateDataCacheModule()
	
	return DataCacheModule, (CreateDataResolverModule({
		queueProcessDelaySec = 0,
		requestBatchSize = 100,
		cache = DataCacheModule,
		fetchFn = function(p1)
			-- upvalues: DashModule (upval), FetchGameIconsModule (upval), Size (copy)
			return FetchGameIconsModule(DashModule.keys(p1), Size):andThen(function(Result)
				-- upvalues: Size (upval)
				local T = {}
				
				for _, Value in Result do
					if type(Value) == "table" and type(Value.targetId) == "number" and Value.state ~= "Pending" then
						local Text = tostring(Value.targetId)
						T[Text] = {
							universeId = Text,
							state = Value.state,
							url = Value.imageUrl,
							size = Size
						}
					end
				end
				return T
			end)
		end
	}))
end

return function()
	-- upvalues: createResolver (copy), SizeStringFunction (copy), FIntGameIconSmallSizePx (copy), FIntGameIconLargeSizePx (copy), GameIconSizeModule (copy), toId (copy), toIds (copy)
	local Resolver, Resolver2 = createResolver(SizeStringFunction(FIntGameIconSmallSizePx))
	local Resolver1, Resolver2_1 = createResolver(SizeStringFunction(FIntGameIconLargeSizePx))
	
	local function resolverFor(Large) --[[ Line: 84 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: GameIconSizeModule (upval), Resolver2_1 (copy), Resolver2 (copy)
		return if Large == GameIconSizeModule.Large then Resolver2_1 else Resolver2
	end
	
	local function cacheFor(Large) --[[ Line: 91 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: GameIconSizeModule (upval), Resolver1 (copy), Resolver (copy)
		return if Large == GameIconSizeModule.Large then Resolver1 else Resolver
	end
	
	return {
		fetchGameIcon = function(p1, p2)
			-- upvalues: GameIconSizeModule (upval), Resolver2_1 (copy), Resolver2 (copy), resolverFor (copy), toId (upval)
			return resolverFor(p2).fetchItem(toId(p1))
		end,
		fetchGameIcons = function(p1, p2)
			-- upvalues: GameIconSizeModule (upval), Resolver2_1 (copy), Resolver2 (copy), resolverFor (copy), toIds (upval)
			local FetchItemsFunction = resolverFor(p2).fetchItems
			return FetchItemsFunction(toIds(p1))
		end,
		getGameIcon = function(p1, p2)
			-- upvalues: GameIconSizeModule (upval), Resolver2_1 (copy), Resolver2 (copy), resolverFor (copy), toId (upval)
			return resolverFor(p2).getCachedItem(toId(p1))
		end,
		getGameIcons = function(p1, p2)
			-- upvalues: GameIconSizeModule (upval), Resolver2_1 (copy), Resolver2 (copy), resolverFor (copy), toIds (upval)
			local GetCachedItemsFunction = resolverFor(p2).getCachedItems
			return GetCachedItemsFunction(toIds(p1))
		end,
		getAndFetchGameIcon = function(p1, p2, p3)
			-- upvalues: GameIconSizeModule (upval), Resolver2_1 (copy), Resolver2 (copy), resolverFor (copy), toId (upval)
			return resolverFor(p2).getAndFetchItem(toId(p1), p3)
		end,
		getAndFetchGameIcons = function(p1, p2, p3)
			-- upvalues: GameIconSizeModule (upval), Resolver2_1 (copy), Resolver2 (copy), resolverFor (copy), toIds (upval)
			local GetAndFetchItemsFunction = resolverFor(p2).getAndFetchItems
			return GetAndFetchItemsFunction(toIds(p1), p3)
		end,
		updateGameIcons = function(p1, p2)
			-- upvalues: GameIconSizeModule (upval), Resolver1 (copy), Resolver (copy), cacheFor (copy)
			cacheFor(p2).updateItems(p1)
		end,
		clear = function()
			-- upvalues: Resolver2 (copy), Resolver2_1 (copy)
			Resolver2.clear()
			Resolver2_1.clear()
		end,
		dispose = function()
			-- upvalues: Resolver2 (copy), Resolver2_1 (copy)
			Resolver2.dispose()
			Resolver2_1.dispose()
		end
	}
end