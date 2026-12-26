-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.9ms ]]

local Players = game:GetService("Players")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local DataStatus = require(DataHydration.DataHydrationTypes).DataStatus
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local GetLocalPlayerUserIdFunction = DataHydrationUtilsModule.getLocalPlayerUserId
local ObserveLocalPlayerUserIdFunction = DataHydrationUtilsModule.observeLocalPlayerUserId
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagDataHydrationAccountReset = SharedFlagsModule.FFlagDataHydrationAccountReset
local FFlagDataHydrationStaleTime = SharedFlagsModule.FFlagDataHydrationStaleTime
local FFlagSduiReleaseSearchResultsPageState = SharedFlagsModule.FFlagSduiReleaseSearchResultsPageState
local FFlagDataHydrationPreserveIncompleteCatalogResultsModule = require(DataHydration.Flags.FFlagDataHydrationPreserveIncompleteCatalogResults)
local LuaAppDefaultDataTtlSec = game:DefineFastInt("LuaAppDefaultDataTtlSec", 3600)
local LuaAppDefaultFailedDataTtlSec = game:DefineFastInt("LuaAppDefaultFailedDataTtlSec", 60)

return function(p1, p2, p3)
	-- upvalues: LuaAppDefaultDataTtlSec (copy), LuaAppDefaultFailedDataTtlSec (copy), FFlagDataHydrationPreserveIncompleteCatalogResultsModule (copy), SignalsModule (copy), DataStatus (copy), FFlagDataHydrationStaleTime (copy), SignalsExperimentalModule (copy), CryoModule (copy), FFlagDataHydrationAccountReset (copy), GetLocalPlayerUserIdFunction (copy), ObserveLocalPlayerUserIdFunction (copy), Players (copy), FFlagSduiReleaseSearchResultsPageState (copy)
	local p4 = p1 or LuaAppDefaultDataTtlSec
	local p5 = p2 or LuaAppDefaultFailedDataTtlSec
	local SanitizeItem = if p3 then p3.sanitizeItem else nil
	local TtlSecondsForItem = if FFlagDataHydrationPreserveIncompleteCatalogResultsModule and p3 then p3.ttlSecondsForItem else nil
	local T = {}
	local T1 = {}
	local T2 = {}
	local NewClockTimes = {}
	local ClockTimes = {}
	
	local function expiryFor(JoinResult, NewClockTime) --[[ Line: 50 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: TtlSecondsForItem (copy), p4 (copy)
		return if TtlSecondsForItem then os.clock() + (TtlSecondsForItem(JoinResult) or p4) else NewClockTime
	end
	
	local function getOrCreateSignals(Key)
		-- upvalues: T (ref), T1 (ref), SignalsModule (upval), T2 (ref), DataStatus (upval)
		if T[Key] == nil or T1[Key] == nil then
			T[Key] = {}
			T[Key].data, T1[Key] = SignalsModule.createSignal(nil)
			T[Key].status, T2[Key] = SignalsModule.createSignal(DataStatus.NotReady)
		end
		return T[Key], T1[Key]
	end
	
	local function getItem(p6, Callback, p7)
		-- upvalues: getOrCreateSignals (copy), FFlagDataHydrationStaleTime (upval), DataStatus (upval), ClockTimes (ref), NewClockTimes (ref)
		local OrCreateSignals = getOrCreateSignals(p6)
		
		if FFlagDataHydrationStaleTime and p7 ~= nil then
			local DataResult = OrCreateSignals.data(false)
			
			if OrCreateSignals.status(false) ~= DataStatus.Failed then
				local ClockTime = ClockTimes[p6]
				local IsClockTimeBelow: boolean = DataResult ~= nil and (ClockTime ~= nil and p7 > os.clock() - ClockTime)
				
				if IsClockTimeBelow and Callback then
					return OrCreateSignals, Callback(DataResult)
				else
					return OrCreateSignals, not IsClockTimeBelow
				end
			end
		end
		local Flag = true
		
		if NewClockTimes[p6] and os.clock() < NewClockTimes[p6] then
			local DataResult = OrCreateSignals.data(false)
			local StatusResult = OrCreateSignals.status(false)
			
			if DataResult ~= nil or StatusResult == DataStatus.Failed then
				if Callback then
					return OrCreateSignals, (Callback(DataResult))
				end
				Flag = false
			end
		end
		return OrCreateSignals, Flag
	end
	
	local function getItems(List, p6, p7)
		-- upvalues: getItem (copy)
		local T = {}
		local T1 = {}
		
		if not List then
			return T, T1
		end
		for _, Value in List do
			T[Value], T1[Value] = getItem(Value, p6, p7)
		end
		return T, T1
	end
	
	local function replaceItems(p8)
		-- upvalues: p4 (copy), getOrCreateSignals (copy), SanitizeItem (copy), T2 (ref), DataStatus (upval), NewClockTimes (ref), TtlSecondsForItem (copy), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), SignalsExperimentalModule (upval), expiryFor (copy)
		local ClockTime = os.clock()
		local NewClockTime = ClockTime + p4
		SignalsExperimentalModule.batch(function()
			-- upvalues: p8 (copy), getOrCreateSignals (upval), SanitizeItem (upval), T2 (upval), DataStatus (upval), NewClockTimes (upval), NewClockTime (copy), TtlSecondsForItem (upval), p4 (upval), FFlagDataHydrationStaleTime (upval), ClockTimes (upval), ClockTime (copy), expiryFor (upval)
			for i, Value in p8 do
				local _, OrCreateSignals2 = getOrCreateSignals(i)
				OrCreateSignals2(if SanitizeItem then SanitizeItem(Value) else Value)
				T2[i](DataStatus.Ready)
				NewClockTimes[i] = expiryFor(Value, NewClockTime)
				
				if FFlagDataHydrationStaleTime then
					ClockTimes[i] = ClockTime
				end
			end
		end)
	end
	
	local function updateItems(p9, Enabled)
		-- upvalues: p4 (copy), getOrCreateSignals (copy), CryoModule (upval), SanitizeItem (copy), T2 (ref), DataStatus (upval), NewClockTimes (ref), TtlSecondsForItem (copy), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), SignalsExperimentalModule (upval), expiryFor (copy)
		local ClockTime = os.clock()
		local NewClockTime = ClockTime + p4
		SignalsExperimentalModule.batch(function()
			-- upvalues: p9 (copy), getOrCreateSignals (upval), CryoModule (upval), SanitizeItem (upval), T2 (upval), DataStatus (upval), Enabled (copy), NewClockTimes (upval), NewClockTime (copy), TtlSecondsForItem (upval), p4 (upval), FFlagDataHydrationStaleTime (upval), ClockTimes (upval), ClockTime (copy), expiryFor (upval)
			for i, Value in p9 do
				local OrCreateSignals, OrCreateSignals2 = getOrCreateSignals(i)
				local DataResult = OrCreateSignals.data(false)
				local JoinResult = if DataResult and type(DataResult) == "table" and type(Value) == "table" then CryoModule.Dictionary.join(DataResult, Value) else Value
				OrCreateSignals2(if SanitizeItem then SanitizeItem(JoinResult) else JoinResult)
				T2[i](DataStatus.Ready)
				
				if Enabled ~= false then
					NewClockTimes[i] = expiryFor(JoinResult, NewClockTime)
					
					if FFlagDataHydrationStaleTime then
						ClockTimes[i] = ClockTime
					end
				end
			end
		end)
	end
	
	local function updateItem(Key, p10, Enabled)
		-- upvalues: getOrCreateSignals (copy), CryoModule (upval), SanitizeItem (copy), T2 (ref), DataStatus (upval), NewClockTimes (ref), p4 (copy), TtlSecondsForItem (copy), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), expiryFor (copy)
		local OrCreateSignals, OrCreateSignals2 = getOrCreateSignals(Key)
		local DataResult = OrCreateSignals.data(false)
		local JoinResult = if DataResult and type(DataResult) == "table" and type(p10) == "table" then CryoModule.Dictionary.join(DataResult, p10) else p10
		OrCreateSignals2(if SanitizeItem then SanitizeItem(JoinResult) else JoinResult)
		T2[Key](DataStatus.Ready)
		
		if Enabled ~= false then
			local NewClockTime = os.clock() + p4
			NewClockTimes[Key] = expiryFor(JoinResult, NewClockTime)
			
			if FFlagDataHydrationStaleTime then
				ClockTimes[Key] = os.clock()
			end
		end
	end
	
	local function replaceItem(Key, p10)
		-- upvalues: getOrCreateSignals (copy), SanitizeItem (copy), T2 (ref), DataStatus (upval), NewClockTimes (ref), p4 (copy), TtlSecondsForItem (copy), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), expiryFor (copy)
		local _, OrCreateSignals2 = getOrCreateSignals(Key)
		OrCreateSignals2(if SanitizeItem then SanitizeItem(p10) else p10)
		T2[Key](DataStatus.Ready)
		local NewClockTime = os.clock() + p4
		NewClockTimes[Key] = expiryFor(p10, NewClockTime)
		
		if FFlagDataHydrationStaleTime then
			ClockTimes[Key] = os.clock()
		end
	end
	
	local function resetFailedItem(p10)
		-- upvalues: T (ref), DataStatus (upval), T2 (ref)
		local Entry = T[p10]
		
		if Entry and Entry.status(false) == DataStatus.Failed then
			T2[p10](DataStatus.NotReady)
		end
	end
	
	local function resetFailedItems(List)
		-- upvalues: T (ref), DataStatus (upval), T2 (ref)
		for _, Value in List do
			local Entry = T[Value]
			
			if Entry and Entry.status(false) == DataStatus.Failed then
				T2[Value](DataStatus.NotReady)
			end
		end
	end
	
	local function markItemsAsFailed(p10)
		-- upvalues: p5 (copy), T2 (ref), DataStatus (upval), NewClockTimes (ref), SignalsExperimentalModule (upval)
		local NewClockTime = os.clock() + p5
		SignalsExperimentalModule.batch(function()
			-- upvalues: p10 (copy), T2 (upval), DataStatus (upval), NewClockTimes (upval), NewClockTime (copy)
			for _, Value in p10 do
				if T2[Value] then
					T2[Value](DataStatus.Failed)
				end
				NewClockTimes[Value] = NewClockTime
			end
		end)
	end
	
	local function releaseEntries()
		-- upvalues: NewClockTimes (ref), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), T (ref), T1 (ref), T2 (ref)
		NewClockTimes = {}
		
		if FFlagDataHydrationStaleTime then
			ClockTimes = {}
		end
		T = {}
		T1 = {}
		T2 = {}
	end
	
	local function removeItem(Key)
		-- upvalues: T (ref), T1 (ref), T2 (ref), NewClockTimes (ref), ClockTimes (ref)
		T[Key] = nil
		T1[Key] = nil
		T2[Key] = nil
		NewClockTimes[Key] = nil
		ClockTimes[Key] = nil
	end
	
	local function invalidateEntries()
		-- upvalues: SignalsExperimentalModule (upval), NewClockTimes (ref), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), T (ref), T1 (ref), T2 (ref), DataStatus (upval)
		SignalsExperimentalModule.batch(function()
			-- upvalues: NewClockTimes (upval), FFlagDataHydrationStaleTime (upval), ClockTimes (upval), T (upval), T1 (upval), T2 (upval), DataStatus (upval)
			table.clear(NewClockTimes)
			
			if FFlagDataHydrationStaleTime then
				table.clear(ClockTimes)
			end
			for i in T do
				T1[i](nil)
				T2[i](DataStatus.NotReady)
			end
		end)
	end
	
	local function clear()
		-- upvalues: FFlagDataHydrationAccountReset (upval), SignalsExperimentalModule (upval), NewClockTimes (ref), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), T (ref), T1 (ref), T2 (ref), DataStatus (upval), releaseEntries (copy)
		if FFlagDataHydrationAccountReset then
			SignalsExperimentalModule.batch(function()
				-- upvalues: NewClockTimes (upval), FFlagDataHydrationStaleTime (upval), ClockTimes (upval), T (upval), T1 (upval), T2 (upval), DataStatus (upval)
				table.clear(NewClockTimes)
				
				if FFlagDataHydrationStaleTime then
					table.clear(ClockTimes)
				end
				for i in T do
					T1[i](nil)
					T2[i](DataStatus.NotReady)
				end
			end)
		else
			releaseEntries()
		end
	end
	
	local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
	local Connection = nil
	local Callback = nil
	
	if FFlagDataHydrationAccountReset then
		if not p3 or p3.observeLocalUser == nil or p3.observeLocalUser then
			Callback = ObserveLocalPlayerUserIdFunction(function(p11)
				-- upvalues: LocalPlayerUserId (ref), FFlagDataHydrationAccountReset (upval), SignalsExperimentalModule (upval), NewClockTimes (ref), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), T (ref), T1 (ref), T2 (ref), DataStatus (upval), releaseEntries (copy)
				LocalPlayerUserId = p11
				
				if FFlagDataHydrationAccountReset then
					SignalsExperimentalModule.batch(function()
						-- upvalues: NewClockTimes (upval), FFlagDataHydrationStaleTime (upval), ClockTimes (upval), T (upval), T1 (upval), T2 (upval), DataStatus (upval)
						table.clear(NewClockTimes)
						
						if FFlagDataHydrationStaleTime then
							table.clear(ClockTimes)
						end
						for i in T do
							T1[i](nil)
							T2[i](DataStatus.NotReady)
						end
					end)
				else
					releaseEntries()
				end
			end)
		end
	else
		Connection = Players:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
			-- upvalues: GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (ref), FFlagDataHydrationAccountReset (upval), SignalsExperimentalModule (upval), NewClockTimes (ref), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), T (ref), T1 (ref), T2 (ref), DataStatus (upval), releaseEntries (copy)
			local LocalPlayerUserId1 = GetLocalPlayerUserIdFunction()
			
			if LocalPlayerUserId1 ~= LocalPlayerUserId then
				LocalPlayerUserId = LocalPlayerUserId1
				
				if FFlagDataHydrationAccountReset then
					SignalsExperimentalModule.batch(function()
						-- upvalues: NewClockTimes (upval), FFlagDataHydrationStaleTime (upval), ClockTimes (upval), T (upval), T1 (upval), T2 (upval), DataStatus (upval)
						table.clear(NewClockTimes)
						
						if FFlagDataHydrationStaleTime then
							table.clear(ClockTimes)
						end
						for i in T do
							T1[i](nil)
							T2[i](DataStatus.NotReady)
						end
					end)
					
					return
				end
				releaseEntries()
			end
		end)
	end
	return {
		getItem = getItem,
		getItems = getItems,
		updateItems = updateItems,
		updateItem = updateItem,
		replaceItems = replaceItems,
		replaceItem = replaceItem,
		markItemsAsFailed = markItemsAsFailed,
		resetFailedItem = resetFailedItem,
		resetFailedItems = resetFailedItems,
		removeItem = if FFlagSduiReleaseSearchResultsPageState then removeItem else nil,
		clear = clear,
		dispose = function()
			-- upvalues: FFlagDataHydrationAccountReset (upval), Callback (ref), releaseEntries (copy), Connection (ref), SignalsExperimentalModule (upval), NewClockTimes (ref), FFlagDataHydrationStaleTime (upval), ClockTimes (ref), T (ref), T1 (ref), T2 (ref), DataStatus (upval)
			if FFlagDataHydrationAccountReset then
				if Callback then
					Callback()
					Callback = nil
				end
				releaseEntries()
			else
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				if FFlagDataHydrationAccountReset then
					SignalsExperimentalModule.batch(function()
						-- upvalues: NewClockTimes (upval), FFlagDataHydrationStaleTime (upval), ClockTimes (upval), T (upval), T1 (upval), T2 (upval), DataStatus (upval)
						table.clear(NewClockTimes)
						
						if FFlagDataHydrationStaleTime then
							table.clear(ClockTimes)
						end
						for i in T do
							T1[i](nil)
							T2[i](DataStatus.NotReady)
						end
					end)
				else
					releaseEntries()
				end
			end
		end
	}
end