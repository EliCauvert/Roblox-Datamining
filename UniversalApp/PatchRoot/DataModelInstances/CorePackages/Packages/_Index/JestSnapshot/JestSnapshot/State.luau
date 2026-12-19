local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local ErrorFunction = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local Set = LuauPolyfillModule.Set
local _ = require(Parent1.JestTypes)
local _ = require(Parent.PrettyFormat)
local UtilsModule = require(Parent.utils)
local AddExtraLineBreaksFunction = UtilsModule.addExtraLineBreaks
local GetSnapshotDataFunction = UtilsModule.getSnapshotData
local KeyToTestNameFunction = UtilsModule.keyToTestName
local RemoveExtraLineBreaksFunction = UtilsModule.removeExtraLineBreaks
local SaveSnapshotFileFunction = UtilsModule.saveSnapshotFile
local RemoveSnapshotFileFunction = UtilsModule.removeSnapshotFile
local SerializeFunction = UtilsModule.serialize
local TestNameToKeyFunction = UtilsModule.testNameToKey
local _ = require(Parent.types)
local Module = {}
Module.__index = Module

function Module.new(_snapshotPath, p1)
	-- upvalues: GetSnapshotDataFunction (copy), Set (copy), Object (copy), Module (copy)
	local SnapshotData = GetSnapshotDataFunction(_snapshotPath.getInstance(), p1.updateSnapshot)
	local Data = SnapshotData.data
	
	return (setmetatable({
		_index = 0,
		added = 0,
		matched = 0,
		unmatched = 0,
		updated = 0,
		_snapshotPath = _snapshotPath,
		_initialData = Data,
		_snapshotData = Data,
		_dirty = SnapshotData.dirty,
		_inlineSnapshots = {},
		_uncheckedKeys = Set.new(Object.keys(Data)),
		_counters = {},
		expand = p1.expand or false,
		_updateSnapshot = p1.updateSnapshot,
		_snapshotFormat = p1.snapshotFormat
	}, Module))
end

function Module:markSnapshotsAsCheckedForTest(p1)
	-- upvalues: KeyToTestNameFunction (copy)
	for _, uncheckedKey in self._uncheckedKeys do
		if KeyToTestNameFunction(uncheckedKey) == p1 then
			self._uncheckedKeys:delete(uncheckedKey)
		end
	end
end

function Module:_addSnapshot(Key, Snapshot, p2)
	-- upvalues: ErrorFunction (copy)
	self._dirty = true
	
	if p2.isInline then
		error(ErrorFunction("Jest-Roblox: inline snapshot testing is not currently supported"))
		
		return
	else
		self._snapshotData[Key] = Snapshot
	end
end

function Module:clear()
	self._snapshotData = self._initialData
	self._inlineSnapshots = {}
	self._counters = {}
	self._index = 0
	self.added = 0
	self.matched = 0
	self.unmatched = 0
	self.updated = 0
end

function Module:save()
	-- upvalues: Object (copy), SaveSnapshotFileFunction (copy), ErrorFunction (copy), RemoveSnapshotFileFunction (copy)
	local v1 = #Object.keys(self._snapshotData) > 0
	local v2 = #self._inlineSnapshots > 0
	local NoV14: boolean = not v1 and not v2
	local config = { deleted = false, saved = false }
	
	if (self._dirty or self._uncheckedKeys.size > 0) and not NoV14 then
		if v1 and (self._dirty or self._updateSnapshot == "all") then
			SaveSnapshotFileFunction(self._snapshotData, self._snapshotPath.getPath())
		end
		if v2 then
			error(ErrorFunction("Jest-Roblox: inline snapshot testing is not currently supported"))
		end
		config.saved = true
		
		return config
	else
		if not v1 and self._snapshotPath.getInstance() ~= nil then
			if self._updateSnapshot == "all" then
				RemoveSnapshotFileFunction(self._snapshotPath.getPath())
			end
			config.deleted = true
		end
		return config
	end
end

function Module:getUncheckedCount()
	return self._uncheckedKeys.size or 0
end

function Module:getUncheckedKeys()
	-- upvalues: Array (copy)
	return Array.from(self._uncheckedKeys)
end

function Module:removeUncheckedKeys()
	if self._updateSnapshot == "all" and self._uncheckedKeys.size > 0 then
		self._dirty = true
		
		for _, uncheckedKey in self._uncheckedKeys do
			self._snapshotData[uncheckedKey] = nil
		end
		self._uncheckedKeys:clear()
	end
end

function Module:match(p2)
	-- upvalues: TestNameToKeyFunction (copy), AddExtraLineBreaksFunction (copy), SerializeFunction (copy), ErrorFunction (copy), RemoveExtraLineBreaksFunction (copy)
	local TestName = p2.testName
	local Received = p2.received
	local IsInline = p2.isInline
	local Error1 = p2.error_
	self._counters[TestName] = (self._counters[TestName] or 0) + 1
	local Counter = self._counters[TestName]
	local Key = if p2.key then p2.key else TestNameToKeyFunction(TestName, Counter)
	
	if not IsInline or self._snapshotData[Key] == nil then
		self._uncheckedKeys:delete(Key)
	end
	local AddExtraLineBreaksResult = AddExtraLineBreaksFunction(SerializeFunction(Received, nil, self._snapshotFormat))
	local Snapshot = nil
	
	if IsInline then
		error(ErrorFunction("Jest-Roblox: inline snapshot testing is not currently supported"))
	else
		Snapshot = self._snapshotData[Key]
	end
	local IsSnapshotMatch = Snapshot == AddExtraLineBreaksResult
	local HasSnapshot = Snapshot ~= nil
	local Success, _ = pcall(function()
		-- upvalues: self (copy)
		local _ = require((self._snapshotPath.getInstance()))
	end)
	local IsInline1 = IsInline or Success
	
	if IsSnapshotMatch and not IsInline then
		self._snapshotData[Key] = AddExtraLineBreaksResult
	end
	if HasSnapshot and self._updateSnapshot == "all" or (not HasSnapshot or not IsInline1) and (self._updateSnapshot == "new" or self._updateSnapshot == "all") then
		if self._updateSnapshot == "all" then
			if IsSnapshotMatch then
				self.matched += 1
			else
				if HasSnapshot then
					self.updated += 1
				else
					self.added += 1
				end
				self:_addSnapshot(Key, AddExtraLineBreaksResult, { error = Error1, isInline = IsInline })
			end
		else
			self:_addSnapshot(Key, AddExtraLineBreaksResult, { error = Error1, isInline = IsInline })
			self.added += 1
		end
		return {
			actual = "",
			expected = "",
			pass = true,
			count = Counter,
			key = Key
		}
	elseif IsSnapshotMatch then
		self.matched += 1
		
		return {
			actual = "",
			expected = "",
			pass = true,
			count = Counter,
			key = Key
		}
	else
		self.unmatched += 1
		
		return {
			pass = false,
			actual = RemoveExtraLineBreaksFunction(AddExtraLineBreaksResult),
			count = Counter,
			expected = if Snapshot then RemoveExtraLineBreaksFunction(Snapshot) else nil,
			key = Key
		}
	end
end

function Module:fail(p2, _, p3)
	-- upvalues: TestNameToKeyFunction (copy)
	self._counters[p2] = (self._counters[p2] or 0) + 1
	local Counter = self._counters[p2]
	local P18 = p3 or TestNameToKeyFunction(p2, Counter)
	self._uncheckedKeys:delete(P18)
	self.unmatched += 1
	
	return P18
end

return { default = Module }