-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.3ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Map = LuauPolyfillModule.Map
local Object = LuauPolyfillModule.Object
local Set = LuauPolyfillModule.Set
local InstanceofFunction = LuauPolyfillModule.instanceof
local Null = require(Parent.utilities).NULL
local PromiseModule = require(Parent1.Promise)
local Module = {}
local _ = require(Parent1.GraphQL)
local WrapFunction = require(Parent.optimism).wrap
local EqualModule = require(Parent.jsutils.equal)
local ApolloCache = require(script.Parent.Parent.core.cache).ApolloCache
local _ = require(script.Parent.Parent.core.types.Cache)
local MissingFieldError = require(script.Parent.Parent.core.types.common).MissingFieldError
local UtilitiesModule = require(script.Parent.Parent.Parent.utilities)
local AddTypenameToDocumentFunction = UtilitiesModule.addTypenameToDocument
local IsReferenceFunction = UtilitiesModule.isReference
local _ = require(script.Parent.types)
local StoreReader = require(script.Parent.readFromStore).StoreReader
local StoreWriter = require(script.Parent.writeToStore).StoreWriter
local EntityStoreModule = require(script.Parent.entityStore)
local EntityStoreRoot = EntityStoreModule.EntityStore_Root
local SupportsResultCachingFunction = EntityStoreModule.supportsResultCaching
local ReactiveVarsModule = require(script.Parent.reactiveVars)
local MakeVar = ReactiveVarsModule.makeVar
local ForgetCacheFunction = ReactiveVarsModule.forgetCache
local RecallCacheFunction = ReactiveVarsModule.recallCache
local PoliciesModule = require(script.Parent.policies)
local DefaultDataIdFromObject = PoliciesModule.defaultDataIdFromObject
local Policies = PoliciesModule.Policies
local HasOwnFunction = require(script.Parent.helpers).hasOwn
local CanonicalStringifyFunction = require(script.Parent["object-canon"]).canonicalStringify
local Data = {
	addTypename = true,
	resultCaching = true,
	dataIdFromObject = DefaultDataIdFromObject,
	typePolicies = {}
}
local Meta = setmetatable({}, { __index = ApolloCache })
Meta.__index = Meta

function Meta.new(Cache)
	-- upvalues: ApolloCache (copy), Meta (copy), Set (copy), Map (copy), MakeVar (copy), Object (copy), Data (copy), Policies (copy)
	local Meta1 = setmetatable(ApolloCache.new(), Meta)
	
	if Cache == nil then
		Cache = {}
	end
	Meta1.watches = Set.new()
	Meta1.typenameDocumentCache = Map.new(nil)
	Meta1.makeVar = MakeVar
	Meta1.txCount = 0
	Meta1.config = Object.assign({}, Data, Cache)
	Meta1.addTypename = Meta1.config.addTypename
	Meta1.policies = Policies.new({
		cache = Meta1,
		dataIdFromObject = Meta1.config.dataIdFromObject,
		possibleTypes = Meta1.config.possibleTypes,
		typePolicies = Meta1.config.typePolicies
	})
	Meta1:init()
	
	return Meta1
end

function Meta:init()
	-- upvalues: EntityStoreRoot (copy)
	self.data = EntityStoreRoot.new({
		policies = self.policies,
		resultCaching = self.config.resultCaching
	})
	self.optimisticData = self.data.stump
	self:resetResultCache()
end

function Meta:resetResultCache(ResetResultIdentities)
	-- upvalues: StoreReader (copy), StoreWriter (copy), WrapFunction (copy), SupportsResultCachingFunction (copy), CanonicalStringifyFunction (copy), Set (copy)
	local StoreReader1 = self.storeReader
	self.storeReader = StoreReader.new({
		cache = self,
		addTypename = self.addTypename,
		resultCacheMaxSize = self.config.resultCacheMaxSize,
		canon = if ResetResultIdentities then nil elseif StoreReader1 then StoreReader1.canon else nil
	})
	self.storeWriter = StoreWriter.new(self, self.storeReader)
	self.maybeBroadcastWatch = WrapFunction(function(_, p1, p2)
		-- upvalues: self (ref)
		return self:broadcastWatch(p1, p2)
	end, {
		max = self.config.resultCacheMaxSize,
		makeCacheKey = function(_, Query)
			-- upvalues: self (ref), SupportsResultCachingFunction (upval), CanonicalStringifyFunction (upval)
			local OptimisticData = if Query.optimistic then self.optimisticData else self.data
			
			if not SupportsResultCachingFunction(OptimisticData) then return end
			return OptimisticData:makeCacheKey(Query.query, Query.callback, CanonicalStringifyFunction({
				optimistic = Query.optimistic,
				rootId = Query.rootId,
				variables = Query.variables
			}))
		end
	}, self)
	Set.new({ self.data.group, self.optimisticData.group }):forEach(function(p1)
		return p1:resetCaching()
	end)
end

function Meta:restore(p1)
	self:init()
	
	if p1 then
		self.data:replace(p1)
	end
	return self
end

function Meta:extract(p1: boolean)
	if p1 == nil then
		p1 = false
	end
	if p1 then
		return self.optimisticData:extract()
	else
		return self.data:extract()
	end
end

function Meta.read(p1, p2)
	-- upvalues: Object (copy), Null (copy), InstanceofFunction (copy), MissingFieldError (copy)
	local ReturnPartialData = nil
	ReturnPartialData = p2.returnPartialData ~= nil and p2.returnPartialData
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), Object (upval), p2 (copy), ReturnPartialData (ref), Null (upval)
		return p1.storeReader:diffQueryAgainstStore(Object.assign({}, p2, {
			store = p2.optimistic and p1.optimisticData or p1.data,
			config = p1.config,
			returnPartialData = ReturnPartialData
		})).result or Null
	end)
	
	if not Success then
		if InstanceofFunction(Result, MissingFieldError) then
			return Null
		end
		error(Result)
	end
	return Result
end

function Meta:write(p1)
	local Success, Result = pcall(function()
		-- upvalues: self (ref), p1 (copy)
		local v1 = self
		v1.txCount += 1
		
		return self.storeWriter:writeToStore(self.data, p1)
	end)
	self.txCount -= 1
	
	if self.txCount == 0 and p1.broadcast ~= false then
		self:broadcastWatches()
	end
	if not Success then
		error(Result)
	end
	return Result
end

function Meta:modify(Id)
	-- upvalues: HasOwnFunction (copy)
	if HasOwnFunction(Id, "id") and not Id.id then
		return false
	end
	local OptimisticData = nil
	OptimisticData = if Id.optimistic then self.optimisticData else self.data
	local Success, Result = pcall(function()
		-- upvalues: self (ref), OptimisticData (ref), Id (copy)
		local v1 = self
		v1.txCount += 1
		
		return OptimisticData:modify(Id.id or "ROOT_QUERY", Id.fields)
	end)
	self.txCount -= 1
	
	if self.txCount == 0 and Id.broadcast ~= false then
		self:broadcastWatches()
	end
	if not Success then
		error(Result)
	end
	return Result
end

function Meta:diff(p1)
	-- upvalues: Object (copy)
	return self.storeReader:diffQueryAgainstStore(Object.assign({}, p1, {
		store = p1.optimistic and self.optimisticData or self.data,
		rootId = p1.id or "ROOT_QUERY",
		config = self.config
	}))
end

function Meta:watch(p1)
	-- upvalues: RecallCacheFunction (copy), ForgetCacheFunction (copy)
	if self.watches.size == 0 then
		RecallCacheFunction(self)
	end
	self.watches:add(p1)
	
	if p1.immediate then
		self:maybeBroadcastWatch(p1)
	end
	return function()
		-- upvalues: self (ref), p1 (copy), ForgetCacheFunction (upval)
		if self.watches:delete(p1) and self.watches.size == 0 then
			ForgetCacheFunction(self)
		end
		self.maybeBroadcastWatch:forget(p1)
	end
end

function Meta:gc(p1)
	-- upvalues: CanonicalStringifyFunction (copy)
	CanonicalStringifyFunction:reset()
	local v1 = self.optimisticData:gc()
	
	if p1 and self.txCount == 0 then
		if p1.resetResultCache then
			self:resetResultCache(p1.resetResultIdentities)
			
			return v1
		end
		if p1.resetResultIdentities then
			self.storeReader:resetCanon()
		end
	end
	return v1
end

function Meta:retain(p1, p2)
	if p2 then
		return self.optimisticData:retain(p1)
	else
		return self.data:retain(p1)
	end
end

function Meta:release(p1, p2)
	if p2 then
		return self.optimisticData:release(p1)
	else
		return self.data:release(p1)
	end
end

function Meta.identify(p1, p2)
	-- upvalues: IsReferenceFunction (copy)
	return if IsReferenceFunction(p2) then p2.__ref else p1.policies:identify(p2)[1]
end

function Meta:evict(Tbl)
	-- upvalues: HasOwnFunction (copy), Object (copy)
	if not Tbl.id then
		if HasOwnFunction(Tbl, "id") then
			return false
		end
		Tbl = Object.assign(table.clone(Tbl), { id = "ROOT_QUERY" })
	end
	local Success, Result = pcall(function()
		-- upvalues: self (ref), Tbl (ref)
		local v1 = self
		v1.txCount += 1
		
		return self.optimisticData:evict(Tbl)
	end)
	self.txCount -= 1
	
	if self.txCount == 0 and Tbl.broadcast ~= false then
		self:broadcastWatches()
	end
	if not Success then
		error(Result)
	end
	return Result
end

function Meta:reset()
	-- upvalues: CanonicalStringifyFunction (copy), PromiseModule (copy)
	self:init()
	self:broadcastWatches()
	CanonicalStringifyFunction:reset()
	
	return PromiseModule.delay(0)
end

function Meta:removeOptimistic(p1)
	local RemoveLayerResult = self.optimisticData:removeLayer(p1)
	
	if RemoveLayerResult ~= self.optimisticData then
		self.optimisticData = RemoveLayerResult
		self:broadcastWatches()
	end
end

function Meta:batch(Tbl)
	-- upvalues: Set (copy), Object (copy)
	local NoOptimistic = Tbl.optimistic == nil or Tbl.optimistic
	local RemoveOptimistic = Tbl.removeOptimistic
	local OnWatchUpdatedFunction = Tbl.onWatchUpdated
	
	local function perform(OptimisticData)
		-- upvalues: self (ref), Tbl (copy)
		local Data = self.data
		local OptimisticData1 = self.optimisticData
		local v1 = self
		v1.txCount += 1
		
		if OptimisticData then
			self.optimisticData = OptimisticData
			self.data = self.optimisticData
		end
		local Success, Result = pcall(Tbl.update, Tbl, self)
		local v2 = self
		v2.txCount -= 1
		self.data = Data
		self.optimisticData = OptimisticData1
		
		if not Success then
			error(Result)
		end
	end
	
	local NewSet = Set.new()
	
	if OnWatchUpdatedFunction and self.txCount == 0 then
		self:broadcastWatches(Object.assign(table.clone(Tbl), {
			onWatchUpdated = function(_, p1): boolean
				-- upvalues: NewSet (copy)
				NewSet:add(p1)
				
				return false
			end
		}))
	end
	if typeof(NoOptimistic) == "string" then
		self.optimisticData = self.optimisticData:addLayer(NoOptimistic, perform)
	elseif NoOptimistic == false then
		perform(self.data)
	else
		perform()
	end
	if typeof(RemoveOptimistic) == "string" then
		self.optimisticData = self.optimisticData:removeLayer(RemoveOptimistic)
	end
	if OnWatchUpdatedFunction and NewSet.size > 0 then
		self:broadcastWatches(Object.assign(table.clone(Tbl), {
			onWatchUpdated = function(p1, p2, p3)
				-- upvalues: OnWatchUpdatedFunction (copy), NewSet (copy)
				local OnWatchUpdatedResult = OnWatchUpdatedFunction(p1, p2, p3)
				
				if OnWatchUpdatedResult ~= false then
					NewSet:delete(p2)
				end
				return OnWatchUpdatedResult
			end
		}))
		
		if NewSet.size > 0 then
			NewSet:forEach(function(p1)
				-- upvalues: self (ref)
				return self.maybeBroadcastWatch:dirty(p1)
			end)
		end
	else
		self:broadcastWatches(Tbl)
	end
end

function Meta:performTransaction(Callback, Null1)
	-- upvalues: Null (copy)
	return self:batch({
		update = function(_, ...)
			-- upvalues: Callback (copy)
			return Callback(...)
		end,
		optimistic = Null1 or Null1 ~= Null
	})
end

function Meta:transformDocument(p1)
	-- upvalues: AddTypenameToDocumentFunction (copy)
	if not self.addTypename then
		return p1
	end
	local GetResult = self.typenameDocumentCache:get(p1)
	
	if not GetResult then
		GetResult = AddTypenameToDocumentFunction(p1)
		self.typenameDocumentCache:set(p1, GetResult)
		self.typenameDocumentCache:set(GetResult, GetResult)
	end
	return GetResult
end

function Meta:broadcastWatches(AssignResult)
	if self.txCount == 0 then
		self.watches:forEach(function(p1)
			-- upvalues: self (copy), AssignResult (copy)
			return self:maybeBroadcastWatch(p1, AssignResult)
		end)
	end
end

function Meta:broadcastWatch(p1, p2)
	-- upvalues: EqualModule (copy)
	local LastDiff = p1.lastDiff
	local DiffResult = self:diff({
		query = p1.query,
		variables = p1.variables,
		optimistic = p1.optimistic
	})
	
	if p2 then
		if p1.optimistic and typeof(p2.optimistic) == "string" then
			DiffResult.fromOptimisticTransaction = true
		end
		local OnWatchUpdatedFunction = p2.onWatchUpdated
		
		if OnWatchUpdatedFunction and OnWatchUpdatedFunction(self, p1, DiffResult, LastDiff) == false then return end
	end
	if not LastDiff or not EqualModule(LastDiff.result, DiffResult.result) then
		p1.lastDiff = DiffResult
		p1:callback(p1.lastDiff, LastDiff)
	end
end

Module.InMemoryCache = Meta

return Module