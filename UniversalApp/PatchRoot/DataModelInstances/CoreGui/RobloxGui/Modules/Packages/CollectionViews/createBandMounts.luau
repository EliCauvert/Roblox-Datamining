local Parent = script:FindFirstAncestor("CollectionViews").Parent
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

return function(p1)
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local ListRowsFunction = p1.listRows
	local ItemsPerRowFunction = p1.itemsPerRow
	local t = {}
	
	local function _(Key)
		-- upvalues: t (copy), SignalsModule (upval)
		local Entry = t[Key]
		
		if Entry then
			return Entry
		else
			local Signal, Signal2 = SignalsModule.createSignal(false)
			local config = { total = 0, isBound = Signal, setBound = Signal2 }
			t[Key] = config
			
			return config
		end
	end
	
	local Total = 0
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Signal3, Signal2_2 = SignalsModule.createSignal(0)
	
	local _ = function(Key, p2)
		-- upvalues: t (copy), SignalsModule (upval), SignalsExperimentalModule (upval), Total (ref), Signal2 (copy), Signal2_2 (copy), Signal3 (copy)
		local Entry = t[Key]
		local Entry1 = nil
		
		if Entry then
			Entry1 = Entry
		else
			local Signal, Signal2_1 = SignalsModule.createSignal(false)
			local config = { total = 0, isBound = Signal, setBound = Signal2_1 }
			t[Key] = config
			Entry1 = config
		end
		local IsTotalAbove = Entry1.total > 0
		Entry1.total += p2
		local IsTotalAbove1 = Entry1.total > 0
		
		if IsTotalAbove1 ~= IsTotalAbove then
			SignalsExperimentalModule.batch(function()
				-- upvalues: Entry1 (copy), IsTotalAbove1 (copy), Total (upval), Signal2 (upval), Signal2_2 (upval), Signal3 (upval)
				Entry1.setBound(IsTotalAbove1)
				Total += if IsTotalAbove1 then 1 else -1
				Signal2(Total > 0)
				Signal2_2(Signal3(false) + 1)
			end)
			
			return
		end
	end
	
	local function isBandBound(Key, p2)
		-- upvalues: t (copy), SignalsModule (upval)
		local Entry = t[Key]
		local Entry1 = nil
		
		if Entry then
			Entry1 = Entry
		else
			local Signal, Signal2 = SignalsModule.createSignal(false)
			local config = { total = 0, isBound = Signal, setBound = Signal2 }
			t[Key] = config
			Entry1 = config
		end
		return Entry1.isBound(p2)
	end
	
	local v1 = nil
	local t1 = {}
	
	local function bandKeyOfRow(p2)
		-- upvalues: ListRowsFunction (copy), v1 (ref), t1 (ref)
		local ListRowsResult = ListRowsFunction(p2)
		
		if ListRowsResult == v1 then
			return t1
		end
		local Keys = {}
		
		for _, value in ListRowsResult do
			if value.kind == "band" then
				for i = value.firstIndex, value.lastIndex do
					Keys[i] = value.key
				end
			end
		end
		v1 = ListRowsResult
		t1 = Keys
		
		return Keys
	end
	
	local function isItemBound(p3, p4)
		-- upvalues: bandKeyOfRow (copy), ItemsPerRowFunction (copy), t (copy), SignalsModule (upval)
		local BandKeyOfRowResultEntry = bandKeyOfRow(p4)[math.ceil(p3 / ItemsPerRowFunction(p4))]
		local IsBound = false
		
		if BandKeyOfRowResultEntry ~= nil then
			local Entry = t[BandKeyOfRowResultEntry]
			local Entry1 = nil
			
			if Entry then
				Entry1 = Entry
			else
				local Signal, Signal2 = SignalsModule.createSignal(false)
				local config = { total = 0, isBound = Signal, setBound = Signal2 }
				t[BandKeyOfRowResultEntry] = config
				Entry1 = config
			end
			IsBound = Entry1.isBound(p4)
		end
		return IsBound
	end
	
	return {
		mountBand = function(Key, Enabled)
			-- upvalues: Signal1 (copy), Signal2_1 (copy), t (copy), SignalsModule (upval), SignalsExperimentalModule (upval), Total (ref), Signal2 (copy), Signal2_2 (copy), Signal3 (copy)
			if Enabled == true and not Signal1(false) then
				Signal2_1(true)
			end
			local Entry = t[Key]
			local Entry1 = nil
			
			if Entry then
				Entry1 = Entry
			else
				local Signal, Signal2_3 = SignalsModule.createSignal(false)
				local config = { total = 0, isBound = Signal, setBound = Signal2_3 }
				t[Key] = config
				Entry1 = config
			end
			local IsTotalAbove = Entry1.total > 0
			Entry1.total += 1
			local IsTotalAbove1 = Entry1.total > 0
			
			if IsTotalAbove1 ~= IsTotalAbove then
				SignalsExperimentalModule.batch(function()
					-- upvalues: Entry1 (copy), IsTotalAbove1 (copy), Total (upval), Signal2 (upval), Signal2_2 (upval), Signal3 (upval)
					Entry1.setBound(IsTotalAbove1)
					Total += if IsTotalAbove1 then 1 else -1
					Signal2(Total > 0)
					Signal2_2(Signal3(false) + 1)
				end)
			end
			local Flag = false
			
			return function()
				-- upvalues: Flag (ref), Key (copy), t (upval), SignalsModule (upval), SignalsExperimentalModule (upval), Total (upval), Signal2 (upval), Signal2_2 (upval), Signal3 (upval)
				if Flag then return end
				Flag = true
				local Entry = t[Key]
				local Entry1 = nil
				
				if Entry then
					Entry1 = Entry
				else
					local Signal, Signal2_1 = SignalsModule.createSignal(false)
					local config = { total = 0, isBound = Signal, setBound = Signal2_1 }
					t[Key] = config
					Entry1 = config
				end
				local IsTotalAbove = Entry1.total > 0
				Entry1.total += -1
				local IsTotalAbove1 = Entry1.total > 0
				
				if IsTotalAbove1 ~= IsTotalAbove then
					SignalsExperimentalModule.batch(function()
						-- upvalues: Entry1 (copy), IsTotalAbove1 (copy), Total (upval), Signal2 (upval), Signal2_2 (upval), Signal3 (upval)
						Entry1.setBound(IsTotalAbove1)
						Total += if IsTotalAbove1 then 1 else -1
						Signal2(Total > 0)
						Signal2_2(Signal3(false) + 1)
					end)
					
					return
				end
			end
		end,
		bound = isItemBound,
		isBandBound = function()
			-- upvalues: isBandBound (copy)
			return isBandBound
		end,
		isItemBound = function()
			-- upvalues: isItemBound (copy)
			return isItemBound
		end,
		hasBoundBands = function()
			-- upvalues: Signal (copy)
			return Signal
		end,
		isDrawnAsList = function()
			-- upvalues: Signal1 (copy)
			return Signal1
		end,
		boundBandsChanges = function()
			-- upvalues: Signal3 (copy)
			return Signal3
		end
	}
end