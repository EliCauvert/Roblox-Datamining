-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.3ms ]]

local Module = {}
local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local InstanceofFunction = LuauPolyfillModule.instanceof
local Object = LuauPolyfillModule.Object
local Set = LuauPolyfillModule.Set
local IsCallableModule = require(Parent.luaUtils.isCallable)
local ObjectKeysForEachModule = require(Parent.luaUtils.objectKeysForEach)
local DepFunction = require(Parent.optimism).dep
local InvariantFunction = require(Parent.jsutils.invariant).invariant
local EqualModule = require(Parent.jsutils.equal)
local Trie = require(Parent.wry.trie).Trie
local UtilitiesModule = require(script.Parent.Parent.Parent.utilities)
local IsReferenceFunction = UtilitiesModule.isReference
local MakeReferenceFunction = UtilitiesModule.makeReference
local DeepMerger = UtilitiesModule.DeepMerger
local MaybeDeepFreezeFunction = UtilitiesModule.maybeDeepFreeze
local CanUseWeakMap = UtilitiesModule.canUseWeakMap
local IsNonNullObjectFunction = UtilitiesModule.isNonNullObject
local _ = require(script.Parent.types)
local HelpersModule = require(script.Parent.helpers)
local HasOwnFunction = HelpersModule.hasOwn
local FieldNameFromStoreNameFunction = HelpersModule.fieldNameFromStoreName
local _ = require(script.Parent.policies)
local _ = require(script.Parent.Parent.core.types.Cache)
local _ = require(script.Parent.Parent.core.types.common)
local None = {}
local delModifier = nil

delModifier = function()
	-- upvalues: None (copy)
	return None
end

local None1 = {}
local Module1 = nil
local Module2 = nil
local Callback = nil
local StoreObjectReconciler = nil
local Callback1 = nil
local Module3 = {}
Module3.__index = Module3

function Module3.new(Policies, Group)
	-- upvalues: Module3 (copy), MaybeDeepFreezeFunction (copy), IsReferenceFunction (copy), MakeReferenceFunction (copy)
	local Meta = setmetatable({}, Module3)
	Meta.policies = Policies
	Meta.group = Group
	Meta.data = {}
	Meta.rootIds = {}
	Meta.refs = {}
	
	function Meta:getFieldValue(LookupResult, p1)
		-- upvalues: MaybeDeepFreezeFunction (upval), IsReferenceFunction (upval), Meta (copy)
		return (MaybeDeepFreezeFunction(if IsReferenceFunction(LookupResult) then Meta:get(LookupResult.__ref, p1) else LookupResult and LookupResult[p1]))
	end
	
	function Meta:canRead(p1)
		-- upvalues: IsReferenceFunction (upval), Meta (copy)
		if IsReferenceFunction(p1) then
			return Meta:has(p1.__ref)
		else
			return typeof(p1) == "table"
		end
	end
	
	function Meta:toReference(p1, p2)
		-- upvalues: MakeReferenceFunction (upval), IsReferenceFunction (upval), Meta (copy)
		if type(p1) == "string" then
			return MakeReferenceFunction(p1)
		end
		if IsReferenceFunction(p1) then
			return p1
		end
		local Unpacked = table.unpack(Meta.policies:identify(p1), 1, 1)
		
		if not Unpacked then return end
		local Reference = MakeReferenceFunction(Unpacked)
		
		if p2 then
			Meta:merge(Unpacked, p1)
		end
		return Reference
	end
	
	return Meta
end

function Module3:addLayer(_, _)
	error("not implemented abstract method")
end

function Module3:removeLayer(_)
	error("not implemented abstract method")
end

function Module3:toObject()
	return table.clone(self.data)
end

function Module3:has(Ref): boolean
	return self:lookup(Ref, true) ~= nil
end

function Module3:get(Ref, p1)
	-- upvalues: HasOwnFunction (copy), Boolean (copy), InstanceofFunction (copy), Module1 (ref)
	self.group:depend(Ref, p1)
	
	if HasOwnFunction(self.data, Ref) then
		local Entry = self.data[Ref]
		
		if Boolean.toJSBoolean(Entry) and HasOwnFunction(Entry, p1) then
			return Entry[p1]
		end
	end
	if p1 == "__typename" and HasOwnFunction(self.policies.rootTypenamesById, Ref) then
		return self.policies.rootTypenamesById[Ref]
	elseif InstanceofFunction(self, Module1) then
		return self.parent:get(Ref, p1)
	else
		return nil
	end
end

function Module3:lookup(p1, p2)
	-- upvalues: HasOwnFunction (copy), InstanceofFunction (copy), Module1 (ref)
	if p2 then
		self.group:depend(p1, "__exists")
	end
	if HasOwnFunction(self.data, p1) then
		return self.data[p1]
	elseif InstanceofFunction(self, Module1) then
		return self.parent:lookup(p1, p2)
	else
		return if self.policies.rootTypenamesById[p1] then {} else nil
	end
end

function Module3:merge(p1, p2)
	-- upvalues: IsReferenceFunction (copy), InvariantFunction (copy), DeepMerger (copy), StoreObjectReconciler (ref), ObjectKeysForEachModule (copy), FieldNameFromStoreNameFunction (copy), InstanceofFunction (copy), Module1 (ref)
	local v1 = nil
	
	if IsReferenceFunction(p1) then
		p1 = p1.__ref
	end
	if IsReferenceFunction(p2) then
		p2 = p2.__ref
	end
	local LookupResult = nil
	
	if type(p1) == "string" then
		v1 = p1
		LookupResult = self:lookup(v1)
	else
		LookupResult = p1
	end
	local LookupResult1 = nil
	if type(p2) == "string" then
		v1 = p2
		LookupResult1 = self:lookup(v1)
	else
		LookupResult1 = p2
	end
	if not LookupResult1 then return end
	InvariantFunction(typeof(v1) == "string", "store.merge expects a string ID")
	local MergeResult = DeepMerger.new(StoreObjectReconciler):merge(LookupResult, LookupResult1)
	self.data[v1] = MergeResult
	
	if MergeResult ~= LookupResult then
		self.refs[v1] = nil
		
		if self.group.caching then
			local T = {}
			
			if not LookupResult then
				T.__exists = 1
			end
			ObjectKeysForEachModule(LookupResult1, function(Key)
				-- upvalues: LookupResult (ref), MergeResult (copy), T (copy), FieldNameFromStoreNameFunction (upval), self (copy), InstanceofFunction (upval), Module1 (upval)
				if not LookupResult or LookupResult[Key] ~= MergeResult[Key] then
					T[Key] = 1
					local FieldNameFromStoreNameResult = FieldNameFromStoreNameFunction(Key)
					
					if FieldNameFromStoreNameResult ~= Key and not self.policies:hasKeyArgs(MergeResult.__typename, FieldNameFromStoreNameResult) then
						T[FieldNameFromStoreNameResult] = 1
					end
					if MergeResult[Key] == nil and not InstanceofFunction(self, Module1) then
						MergeResult[Key] = nil
					end
				end
			end)
			
			if T.__typename and (not LookupResult or not LookupResult.__typename) and self.policies.rootTypenamesById[v1] == MergeResult.__typename then
				T.__typename = nil
			end
			ObjectKeysForEachModule(T, function(p3)
				-- upvalues: self (copy), v1 (ref)
				return self.group:dirty(v1, p3)
			end)
		end
	end
end

function Module3:modify(p1, p2): boolean
	-- upvalues: None (copy), None1 (copy), IsReferenceFunction (copy), MakeReferenceFunction (copy), ObjectKeysForEachModule (copy), FieldNameFromStoreNameFunction (copy), IsCallableModule (copy), delModifier (ref), MaybeDeepFreezeFunction (copy), Object (copy), DeepMerger (copy), InstanceofFunction (copy), Module1 (ref)
	local LookupResult = self:lookup(p1)
	
	if LookupResult then
		local Nones = {}
		local Flag = false
		local Flag1 = true
		local Data = {
			DELETE = None,
			INVALIDATE = None1,
			isReference = function(_, ...)
				-- upvalues: IsReferenceFunction (upval)
				return IsReferenceFunction(...)
			end,
			toReference = self.toReference,
			canRead = self.canRead,
			readField = function(_, FieldName, p3)
				-- upvalues: self (copy), MakeReferenceFunction (upval), p1 (copy)
				return self.policies:readField(typeof(FieldName) == "string" and {
					fieldName = FieldName,
					from = p3 or MakeReferenceFunction(p1)
				} or FieldName, { store = self })
			end
		}
		ObjectKeysForEachModule(LookupResult, function(StoreFieldName)
			-- upvalues: FieldNameFromStoreNameFunction (upval), LookupResult (copy), IsCallableModule (upval), p2 (copy), delModifier (upval), None (upval), MaybeDeepFreezeFunction (upval), Object (upval), Data (copy), self (copy), p1 (copy), None1 (upval), DeepMerger (upval), Nones (copy), Flag (ref), Flag1 (ref)
			local FieldNameFromStoreNameResult = FieldNameFromStoreNameFunction(StoreFieldName)
			local LookupResultEntry = LookupResult[StoreFieldName]
			
			if LookupResultEntry == nil then return end
			local Callback = if IsCallableModule(p2) then p2 else p2[StoreFieldName] or p2[FieldNameFromStoreNameResult]
			
			if Callback then
				local None2 = if Callback == delModifier then None else Callback(if IsCallableModule(p2) then nil else p2 or nil, MaybeDeepFreezeFunction(LookupResultEntry), Object.assign(table.clone(Data), {
					fieldName = FieldNameFromStoreNameResult,
					storeFieldName = StoreFieldName,
					storage = self:getStorage(p1, StoreFieldName)
				}))
				
				if None2 == None1 then
					self.group:dirty(p1, StoreFieldName)
				else
					if None2 == None then
						None2 = DeepMerger.None
					end
					if None2 ~= LookupResultEntry then
						Nones[StoreFieldName] = None2
						Flag = true
						LookupResultEntry = None2
					end
				end
			end
			if LookupResultEntry ~= nil and LookupResultEntry ~= DeepMerger.None then
				Flag1 = false
			end
		end)
		
		if Flag then
			self:merge(p1, Nones)
			
			if Flag1 then
				if InstanceofFunction(self, Module1) then
					self.data[p1] = nil
				else
					self.data[p1] = nil
				end
				self.group:dirty(p1, "__exists")
			end
			return true
		end
	end
	return false
end

function Module3:delete(Id, FieldName, Args)
	-- upvalues: delModifier (ref)
	local LookupResult = self:lookup(Id)
	
	if LookupResult then
		local TypenameFieldValue = self:getFieldValue(LookupResult, "__typename")
		local StoreFieldName = if FieldName and Args then self.policies:getStoreFieldName({
			typename = TypenameFieldValue,
			fieldName = FieldName,
			args = Args
		}) else FieldName
		
		return self:modify(Id, if StoreFieldName then { [StoreFieldName] = delModifier } else delModifier)
	else
		return false
	end
end

function Module3:evict(p1)
	-- upvalues: HasOwnFunction (copy), InstanceofFunction (copy), Module1 (ref)
	local DeleteResult = false
	
	if p1.id then
		if HasOwnFunction(self.data, p1.id) then
			DeleteResult = self:delete(p1.id, p1.fieldName, p1.args)
		end
		if InstanceofFunction(self, Module1) then
			DeleteResult = self.parent:evict(p1) or DeleteResult
		end
		if p1.fieldName or DeleteResult then
			self.group:dirty(p1.id, p1.fieldName or "__exists")
		end
	end
	return DeleteResult
end

function Module3:clear()
	self:replace(nil)
end

function Module3:extract()
	-- upvalues: HasOwnFunction (copy), Array (copy)
	local Object = self:toObject()
	local List = {}
	self:getRootIdSet():forEach(function(p1)
		-- upvalues: HasOwnFunction (upval), self (copy), List (copy)
		if not HasOwnFunction(self.policies.rootTypenamesById, p1) then
			table.insert(List, p1)
		end
	end)
	
	if #List > 0 then
		Object.__META = { extraRootIds = Array.sort(List) }
	end
	return Object
end

function Module3:replace(Tbl)
	-- upvalues: ObjectKeysForEachModule (copy), HasOwnFunction (copy), Object (copy), Array (copy)
	ObjectKeysForEachModule(self.data, function(p1)
		-- upvalues: Tbl (copy), HasOwnFunction (upval), self (copy)
		if not Tbl or not HasOwnFunction(Tbl, p1) then
			self:delete(p1)
		end
	end)
	
	if Tbl ~= nil then
		local Meta = Tbl.__META
		local AssignResult = Object.assign(table.clone(Tbl), { __META = Object.None })
		ObjectKeysForEachModule(AssignResult, function(p1)
			-- upvalues: self (copy), AssignResult (copy)
			self:merge(p1, AssignResult[p1])
		end)
		
		if Meta ~= nil then
			Array.forEach(Meta.extraRootIds, self.retain, self)
		end
	end
end

function Module3:getStorage(_, ...)
	error("not implemented abstract method")
end

function Module3:retain(p1)
	-- upvalues: Boolean (copy)
	self.rootIds[p1] = (if Boolean.toJSBoolean(self.rootIds[p1]) then self.rootIds[p1] else 0) + 1
	
	return self.rootIds[p1]
end

function Module3:release(Key)
	-- upvalues: Boolean (copy)
	if self.rootIds[Key] > 0 then
		local RootIds = self.rootIds
		RootIds[Key] -= 1
		local RootId = self.rootIds[Key]
		
		if not Boolean.toJSBoolean(RootId) then
			self.rootIds[Key] = nil
		end
		return RootId
	else
		return 0
	end
end

function Module3:getRootIdSet(p1)
	-- upvalues: Set (copy), Array (copy), Object (copy), InstanceofFunction (copy), Module1 (ref)
	local NewSet = if p1 == nil then Set.new() else p1
	Array.forEach(Object.keys(self.rootIds), NewSet.add, NewSet)
	
	if InstanceofFunction(self, Module1) then
		self.parent:getRootIdSet(NewSet)
		
		return NewSet
	else
		Array.forEach(Object.keys(self.policies.rootTypenamesById), NewSet.add, NewSet)
		
		return NewSet
	end
end

function Module3:gc()
	-- upvalues: HasOwnFunction (copy), Array (copy), Object (copy), Boolean (copy), InstanceofFunction (copy), Module1 (ref)
	local RootIdSet = self:getRootIdSet()
	local Object1 = self:toObject()
	
	for _, Value in RootIdSet do
		if HasOwnFunction(Object1, Value) then
			Array.forEach(Object.keys(self:findChildRefIds(Value)), RootIdSet.add, RootIdSet)
			Object1[Value] = nil
		end
	end
	local KeysResult = Object.keys(Object1)
	
	if Boolean.toJSBoolean(#KeysResult) then
		local Parent1 = self
		while InstanceofFunction(Parent1, Module1) do
			Parent1 = Parent1.parent
		end
		Array.forEach(KeysResult, function(p1)
			-- upvalues: Parent1 (ref)
			return Parent1:delete(p1)
		end)
	end
	return KeysResult
end

function Module3:findChildRefIds(p1)
	-- upvalues: HasOwnFunction (copy), Set (copy), IsReferenceFunction (copy), IsNonNullObjectFunction (copy), ObjectKeysForEachModule (copy)
	if not HasOwnFunction(self.refs, p1) then
		self.refs[p1] = {}
		local Ref = self.refs[p1]
		local Entry = self.data[p1]
		
		if not Entry then
			return Ref
		end
		local NewSet = Set.new({ Entry })
		
		for _, Value in NewSet do
			if IsReferenceFunction(Value) then
				Ref[Value.__ref] = true
			end
			if IsNonNullObjectFunction(Value) then
				ObjectKeysForEachModule(Value, function(p2)
					-- upvalues: Value (copy), IsNonNullObjectFunction (upval), NewSet (copy)
					local Entry = Value[p2]
					
					if IsNonNullObjectFunction(Entry) then
						NewSet:add(Entry)
					end
				end)
			end
		end
	end
	return self.refs[p1]
end

function Module3:makeCacheKey(...)
	return self.group.keyMaker:lookupArray({ ... })
end

Module.EntityStore = Module3
local Module4 = {}
Module4.__index = Module4

function Module4.new(Caching, Parent)
	-- upvalues: Module4 (copy)
	local Meta = setmetatable({}, Module4)
	Meta.caching = Caching
	Meta.parent = Parent
	Meta.d = nil
	Meta:resetCaching()
	
	return Meta
end

function Module4:resetCaching()
	-- upvalues: DepFunction (copy), Trie (copy), CanUseWeakMap (copy)
	self.d = if self.caching then DepFunction() else nil
	self.keyMaker = Trie.new(CanUseWeakMap)
end

function Module4:depend(p2, p3)
	-- upvalues: Callback (ref), FieldNameFromStoreNameFunction (copy)
	if self.d then
		self.d(Callback(p2, p3))
		local FieldNameFromStoreNameResult = FieldNameFromStoreNameFunction(p3)
		
		if FieldNameFromStoreNameResult ~= p3 then
			self.d(Callback(p2, FieldNameFromStoreNameResult))
		end
		if self.parent then
			self.parent:depend(p2, p3)
		end
	end
end

function Module4:dirty(p2, p3)
	-- upvalues: Callback (ref)
	if self.d then
		self.d:dirty(Callback(p2, p3), if p3 == "__exists" then "forget" else "setDirty")
	end
end

Callback = function(Text, Text1): string
	return Text1 .. "#" .. Text
end

function Module.maybeDependOnExistenceOfEntity(p2, p3)
	-- upvalues: Callback1 (ref)
	if Callback1(p2) then
		p2.group:depend(p3, "__exists")
	end
end

local Meta = setmetatable({}, { __index = Module3 })
Meta.__index = Meta

function Meta.new(p2)
	-- upvalues: Module3 (copy), Module4 (copy), Meta (copy), Module2 (ref), Trie (copy), CanUseWeakMap (copy)
	local Policies = p2.policies
	local ResultCaching = p2.resultCaching
	local Seed = p2.seed
	
	if p2.resultCaching == nil then
		ResultCaching = true
	end
	local Meta1 = setmetatable(Module3.new(Policies, Module4.new(ResultCaching)), Meta)
	Meta1.stump = Module2.new(Meta1)
	Meta1.storageTrie = Trie.new(CanUseWeakMap)
	
	if Seed then
		Meta1:replace(Seed)
	end
	return Meta1
end

function Meta:addLayer(p2, p3)
	return self.stump:addLayer(p2, p3)
end

function Meta.removeLayer(p2)
	return p2
end

function Meta:getStorage(...)
	return self.storageTrie:lookupArray({ ... })
end

Module.EntityStore_Root = Meta
Module1 = setmetatable({}, { __index = Module3 })
Module1.__index = Module1

function Module1.new(Id, Parent, Callback: (any, any) -> (), Group)
	-- upvalues: Module3 (copy), Module1 (ref)
	local Meta = setmetatable(Module3.new(Parent.policies, Group), Module1)
	Meta.id = Id
	Meta.parent = Parent
	Meta.replay = Callback
	Meta.group = Group
	Callback(Meta, Meta)
	
	return Meta
end

function Module1:addLayer(Id, Replay)
	-- upvalues: Module1 (ref)
	return Module1.new(Id, self, Replay, self.group)
end

function Module1:removeLayer(Id)
	-- upvalues: ObjectKeysForEachModule (copy), EqualModule (copy)
	local RemoveLayerResult = self.parent:removeLayer(Id)
	
	if Id == self.id then
		if self.group.caching then
			ObjectKeysForEachModule(self.data, function(p2)
				-- upvalues: self (copy), RemoveLayerResult (copy), ObjectKeysForEachModule (upval), EqualModule (upval)
				local Entry = self.data[p2]
				local LookupResult = RemoveLayerResult.lookup(RemoveLayerResult, p2)
				
				if not LookupResult then
					self:delete(p2)
					
					return
				end
				if not Entry then
					self.group:dirty(p2, "__exists")
					ObjectKeysForEachModule(LookupResult, function(p3)
						-- upvalues: self (upval), p2 (copy)
						self.group:dirty(p2, p3)
					end)
					
					return
				end
				if Entry ~= LookupResult then
					ObjectKeysForEachModule(Entry, function(p3)
						-- upvalues: EqualModule (upval), Entry (copy), LookupResult (copy), self (upval), p2 (copy)
						if not EqualModule(Entry[p3], LookupResult[p3]) then
							self.group:dirty(p2, p3)
						end
					end)
				end
			end)
		end
		return RemoveLayerResult
	elseif RemoveLayerResult == self.parent then
		return self
	else
		return RemoveLayerResult:addLayer(self.id, self.replay)
	end
end

function Module1:toObject()
	-- upvalues: Object (copy)
	return Object.assign({}, self.parent:toObject(), self.data)
end

function Module1:findChildRefIds(p2)
	-- upvalues: HasOwnFunction (copy), Object (copy)
	local ChildRefIds = self.parent:findChildRefIds(p2)
	local Index = getmetatable((getmetatable(self))).__index
	
	return HasOwnFunction(self.data, p2) and Object.assign({}, ChildRefIds, Index.findChildRefIds(self, p2)) or ChildRefIds
end

function Module1:getStorage(...)
	local Parent = self.parent
	while Parent.parent do
		Parent = Parent.parent
	end
	return Parent:getStorage(...)
end

Module2 = setmetatable({}, { __index = Module1 })
Module2.__index = Module2

function Module2.new(Parent)
	-- upvalues: Module1 (ref), Module4 (copy), Module2 (ref)
	return (setmetatable(Module1.new("EntityStore.Stump", Parent, function() end, Module4.new(Parent.group.caching, Parent.group)), Module2))
end

function Module2.removeLayer(p2)
	return p2
end

function Module2:merge(...)
	return self.parent:merge(...)
end

StoreObjectReconciler = function(_, p2, p3, p4)
	-- upvalues: EqualModule (copy)
	local v1 = p2[p4]
	local v2 = p3[p4]
	
	return if EqualModule(v1, v2) then v1 else v2
end

Callback1 = function(p2): boolean
	return type(p2) == "table" and type(p2.group) == "table" and p2.group.caching == true
end

Module.supportsResultCaching = Callback1

return Module