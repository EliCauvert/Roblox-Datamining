local Parent = script:FindFirstAncestor("Data").Parent
local CryoModule = require(Parent.Cryo)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local ObserveIdentityModule = require(script.Parent.observeIdentity)
local DataStatus = require(script.Parent.DataStatus).DataStatus

return function(p1, p2)
	-- upvalues: HostFlagsModule (copy), CryoModule (copy), SignalsModule (copy), DataStatus (copy), SignalsExperimentalModule (copy), ObserveIdentityModule (copy)
	local P1 = p2 or {}
	local TimeToLiveSec = P1.timeToLiveSec or HostFlagsModule(p1).FIntLuaAppDefaultDataTtlSec
	local FailedTimeToLiveSec = P1.failedTimeToLiveSec or HostFlagsModule(p1).FIntLuaAppDefaultFailedDataTtlSec
	local SanitizeItemFunction = P1.sanitizeItem
	local TimeToLiveSecForItemFunction = P1.timeToLiveSecForItem
	local v1 = nil
	
	if P1.fetchedFields ~= nil then
		local t = {}
		
		for _, fetchedField in P1.fetchedFields do
			t[fetchedField] = true
		end
		v1 = t
	end
	local NowFunction = p1.clock.now
	local t1 = {}
	local t2 = {}
	local t3 = {}
	local Tbl = {}
	local Tbl1 = {}
	local Tbl2 = {}
	local v2 = nil
	
	local function trackDeletes(Key, List)
		-- upvalues: CryoModule (upval), v2 (ref)
		if type(List) ~= "table" then return end
		for i, value in List do
			if value == CryoModule.None then
				local V18 = v2 or {}
				v2 = V18
				local Entry = V18[Key] or {}
				V18[Key] = Entry
				Entry[i] = true
			else
				local v3 = v2
				local v4 = if v3 == nil then nil else v3[Key]
				
				if v3 ~= nil and v4 ~= nil then
					v4[i] = nil
					
					if next(v4) == nil then
						v3[Key] = nil
					end
				end
			end
		end
	end
	
	local function _(Key)
		-- upvalues: v2 (ref)
		local v5 = v2
		
		if v5 ~= nil then
			v5[Key] = nil
		end
	end
	
	local function forgetReplacedDeletes(Key)
		-- upvalues: v2 (ref), v1 (ref)
		local v5 = v2
		local v6 = if v5 == nil then nil else v5[Key]
		
		if v5 == nil or v6 == nil then return end
		local v7 = v1
		
		if v7 == nil then
			v5[Key] = nil
			
			return
		end
		for i in v6 do
			if v7[i] ~= nil then
				v6[i] = nil
			end
		end
		if next(v6) == nil then
			v5[Key] = nil
		end
	end
	
	local _ = function(p3, p4)
		-- upvalues: TimeToLiveSecForItemFunction (copy), NowFunction (copy), TimeToLiveSec (copy)
		return if TimeToLiveSecForItemFunction then NowFunction() + (TimeToLiveSecForItemFunction(p3) or TimeToLiveSec) else p4
	end
	
	local function getOrCreateSignals(Key)
		-- upvalues: t1 (ref), t2 (ref), SignalsModule (upval), DataStatus (upval), t3 (ref)
		if t1[Key] == nil or t2[Key] == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			local Signal1, Signal2_1 = SignalsModule.createSignal(DataStatus.NotReady)
			t1[Key] = { data = Signal, status = Signal1 }
			t2[Key] = Signal2
			t3[Key] = Signal2_1
		end
		return t1[Key], t2[Key]
	end
	
	local function write(Key, JoinResult, Enabled, p3)
		-- upvalues: getOrCreateSignals (copy), SanitizeItemFunction (copy), t3 (ref), DataStatus (upval), Tbl (ref), TimeToLiveSec (copy), TimeToLiveSecForItemFunction (copy), NowFunction (copy), Tbl1 (ref), Tbl2 (ref)
		local _, OrCreateSignals2 = getOrCreateSignals(Key)
		local SanitizeItemResult = if SanitizeItemFunction then SanitizeItemFunction(JoinResult) else JoinResult
		OrCreateSignals2(function()
			-- upvalues: SanitizeItemResult (copy)
			return SanitizeItemResult
		end)
		t3[Key](DataStatus.Ready)
		
		if Enabled ~= false then
			local NewTimeToLiveSec = p3 + TimeToLiveSec
			Tbl[Key] = if TimeToLiveSecForItemFunction then NowFunction() + (TimeToLiveSecForItemFunction(JoinResult) or TimeToLiveSec) else NewTimeToLiveSec
			Tbl1[Key] = p3
			Tbl2[Key] = true
		end
	end
	
	local _ = function(Key, p3)
		-- upvalues: getOrCreateSignals (copy), CryoModule (upval)
		local DataResult = getOrCreateSignals(Key).data(false)
		
		return if DataResult and type(DataResult) == "table" and type(p3) == "table" then CryoModule.Dictionary.join(DataResult, p3) else p3
	end
	
	local function getItem(Key, Callback, p3)
		-- upvalues: getOrCreateSignals (copy), DataStatus (upval), Tbl1 (ref), NowFunction (copy), Tbl (ref)
		local OrCreateSignals = getOrCreateSignals(Key)
		
		if p3 ~= nil then
			local DataResult = OrCreateSignals.data(false)
			
			if OrCreateSignals.status(false) ~= DataStatus.Failed then
				local Entry = Tbl1[Key]
				local IsNowResultBelow: boolean = DataResult ~= nil and (Entry ~= nil and p3 > NowFunction() - Entry)
				
				if IsNowResultBelow and Callback then
					return OrCreateSignals, Callback(DataResult)
				else
					return OrCreateSignals, not IsNowResultBelow
				end
			end
		end
		local Flag = true
		local Entry = Tbl[Key]
		
		if Entry and NowFunction() < Entry then
			local DataResult = OrCreateSignals.data(false)
			
			if DataResult ~= nil or OrCreateSignals.status(false) == DataStatus.Failed then
				if Callback then
					return OrCreateSignals, (Callback(DataResult))
				end
				Flag = false
			end
		end
		return OrCreateSignals, Flag
	end
	
	local function keepUnfetched(p3, Key, p4)
		-- upvalues: t1 (ref)
		local Entry = t1[Key]
		local DataResult = if Entry == nil then nil else Entry.data(false)
		
		if DataResult == nil or type(DataResult) ~= "table" or type(p4) ~= "table" then
			return p4
		end
		local Tbl = p4
		
		for i, value in DataResult do
			if p3[i] == nil and Tbl[i] == nil then
				if table.isfrozen(Tbl) then
					Tbl = table.clone(Tbl)
				end
				Tbl[i] = value
			end
		end
		return Tbl
	end
	
	local function releaseEntries()
		-- upvalues: Tbl (ref), Tbl1 (ref), Tbl2 (ref), v2 (ref), t1 (ref), t2 (ref), t3 (ref)
		Tbl = {}
		Tbl1 = {}
		Tbl2 = {}
		v2 = nil
		t1 = {}
		t2 = {}
		t3 = {}
	end
	
	local function clear()
		-- upvalues: SignalsExperimentalModule (upval), Tbl (ref), Tbl1 (ref), Tbl2 (ref), v2 (ref), t1 (ref), t2 (ref), t3 (ref), DataStatus (upval)
		SignalsExperimentalModule.batch(function()
			-- upvalues: Tbl (upval), Tbl1 (upval), Tbl2 (upval), v2 (upval), t1 (upval), t2 (upval), t3 (upval), DataStatus (upval)
			table.clear(Tbl)
			table.clear(Tbl1)
			table.clear(Tbl2)
			v2 = nil
			
			for i in t1 do
				t2[i](nil)
				t3[i](DataStatus.NotReady)
			end
		end)
	end
	
	local Clear = if P1.shouldObserveLocalUser == false then nil else ObserveIdentityModule.observeIdentity(p1.identity, "clear", { fence = function() end, clear = clear })
	
	return {
		getItem = getItem,
		getItemForFields = function(Key, List)
			-- upvalues: getOrCreateSignals (copy), Tbl (ref), NowFunction (copy), DataStatus (upval), Tbl1 (ref)
			local OrCreateSignals = getOrCreateSignals(Key)
			local DataResult = OrCreateSignals.data(false)
			local Entry = Tbl[Key]
			
			if Entry and NowFunction() < Entry and (DataResult ~= nil or OrCreateSignals.status(false) == DataStatus.Failed) then
				return OrCreateSignals, false
			end
			if Tbl1[Key] ~= nil or DataResult == nil or type(DataResult) ~= "table" then
				return OrCreateSignals, true
			end
			for _, value in List do
				if DataResult[value] == nil then
					return OrCreateSignals, true
				end
			end
			return OrCreateSignals, false
		end,
		isFetched = function(p5): boolean
			-- upvalues: Tbl2 (ref)
			return Tbl2[p5] == true
		end,
		getItems = function(List, p5, p6)
			-- upvalues: getItem (copy)
			local t = {}
			local t4 = {}
			
			if not List then
				return t, t4
			end
			for _, value in List do
				t[value], t4[value] = getItem(value, p5, p6)
			end
			return t, t4
		end,
		updateItems = function(p7, p8)
			-- upvalues: NowFunction (copy), SignalsExperimentalModule (upval), trackDeletes (copy), write (copy), getOrCreateSignals (copy), CryoModule (upval)
			local NowResult = NowFunction()
			SignalsExperimentalModule.batch(function()
				-- upvalues: p7 (copy), trackDeletes (upval), write (upval), getOrCreateSignals (upval), CryoModule (upval), p8 (copy), NowResult (copy)
				for Key, value in p7 do
					trackDeletes(Key, value)
					local DataResult = getOrCreateSignals(Key).data(false)
					write(Key, if DataResult and type(DataResult) == "table" and type(value) == "table" then CryoModule.Dictionary.join(DataResult, value) else value, p8, NowResult)
				end
			end)
		end,
		fillItems = function(p9)
			-- upvalues: NowFunction (copy), SignalsExperimentalModule (upval), getOrCreateSignals (copy), v2 (ref), CryoModule (upval), DataStatus (upval), Tbl (ref), SanitizeItemFunction (copy), t3 (ref), Tbl1 (ref)
			local NowResult = NowFunction()
			SignalsExperimentalModule.batch(function()
				-- upvalues: p9 (copy), getOrCreateSignals (upval), v2 (upval), CryoModule (upval), DataStatus (upval), Tbl (upval), NowResult (copy), SanitizeItemFunction (upval), t3 (upval), Tbl1 (upval)
				for Key, value in p9 do
					local OrCreateSignals = getOrCreateSignals(Key)
					local DataResult = OrCreateSignals.data(false)
					local JoinResult = value
					local v8 = v2
					local v9 = if v8 == nil then nil else v8[Key]
					
					if v9 ~= nil and type(value) == "table" then
						local Nones = {}
						
						for i in v9 do
							Nones[i] = CryoModule.None
						end
						JoinResult = CryoModule.Dictionary.join(value, Nones)
					end
					if DataResult ~= nil then
						if type(DataResult) == "table" and type(value) == "table" then
							JoinResult = CryoModule.Dictionary.join(JoinResult, DataResult)
						else
							JoinResult = DataResult
						end
					end
					local IsStatusResultMatch: boolean = OrCreateSignals.status(false) == DataStatus.Failed or DataResult == nil and Tbl[Key] ~= nil
					local _, OrCreateSignals2 = getOrCreateSignals(Key)
					local SanitizeItemResult = if SanitizeItemFunction then SanitizeItemFunction(JoinResult) else JoinResult
					OrCreateSignals2(function()
						-- upvalues: SanitizeItemResult (copy)
						return SanitizeItemResult
					end)
					t3[Key](DataStatus.Ready)
					
					if IsStatusResultMatch then
						Tbl[Key] = nil
						Tbl1[Key] = nil
					end
				end
			end)
		end,
		updateItem = function(Key, p10, p11)
			-- upvalues: trackDeletes (copy), write (copy), getOrCreateSignals (copy), CryoModule (upval), NowFunction (copy)
			trackDeletes(Key, p10)
			local DataResult = getOrCreateSignals(Key).data(false)
			write(Key, if DataResult and type(DataResult) == "table" and type(p10) == "table" then CryoModule.Dictionary.join(DataResult, p10) else p10, p11, NowFunction())
		end,
		replaceItems = function(p10)
			-- upvalues: NowFunction (copy), SignalsExperimentalModule (upval), v1 (ref), forgetReplacedDeletes (copy), write (copy), keepUnfetched (copy)
			local NowResult = NowFunction()
			SignalsExperimentalModule.batch(function()
				-- upvalues: v1 (upval), p10 (copy), forgetReplacedDeletes (upval), write (upval), keepUnfetched (upval), NowResult (copy)
				local v10 = v1
				
				for Key, value in p10 do
					forgetReplacedDeletes(Key)
					
					if v10 == nil then
						write(Key, value, true, NowResult)
					else
						write(Key, keepUnfetched(v10, Key, value), true, NowResult)
					end
				end
			end)
		end,
		replaceItem = function(Key, p11)
			-- upvalues: forgetReplacedDeletes (copy), write (copy), v1 (ref), keepUnfetched (copy), NowFunction (copy)
			forgetReplacedDeletes(Key)
			write(Key, if v1 == nil then p11 else keepUnfetched(v1, Key, p11), true, NowFunction())
		end,
		markItemsAsFailed = function(p11)
			-- upvalues: NowFunction (copy), FailedTimeToLiveSec (copy), SignalsExperimentalModule (upval), t3 (ref), DataStatus (upval), Tbl (ref)
			local NewNowResult = NowFunction() + FailedTimeToLiveSec
			SignalsExperimentalModule.batch(function()
				-- upvalues: p11 (copy), t3 (upval), DataStatus (upval), Tbl (upval), NewNowResult (copy)
				for _, value in p11 do
					if t3[value] then
						t3[value](DataStatus.Failed)
					end
					Tbl[value] = NewNowResult
				end
			end)
		end,
		resetFailedItem = function(p12)
			-- upvalues: t4 (ref), DataStatus (upval), t3 (ref)
			local Entry = t4[p12]
			
			if Entry and Entry.status(false) == DataStatus.Failed then
				t3[p12](DataStatus.NotReady)
			end
		end,
		resetFailedItems = function(List)
			-- upvalues: t4 (ref), DataStatus (upval), t3 (ref)
			for _, value in List do
				local Entry = t4[value]
				
				if Entry and Entry.status(false) == DataStatus.Failed then
					t3[value](DataStatus.NotReady)
				end
			end
		end,
		removeItem = function(Key)
			-- upvalues: t4 (ref), t2 (ref), t3 (ref), Tbl (ref), Tbl1 (ref), Tbl2 (ref), v2 (ref)
			t4[Key] = nil
			t2[Key] = nil
			t3[Key] = nil
			Tbl[Key] = nil
			Tbl1[Key] = nil
			Tbl2[Key] = nil
			local v10 = v2
			
			if v10 ~= nil then
				v10[Key] = nil
			end
		end,
		clear = clear,
		dispose = function()
			-- upvalues: Clear (ref), releaseEntries (copy)
			if Clear then
				Clear()
				Clear = nil
			end
			releaseEntries()
		end
	}
end