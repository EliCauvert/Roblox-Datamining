local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)
local CreateTabsInForceModule = require(script.Parent.createTabsInForce)
local StructureLookupOfModule = require(script.Parent.structureLookupOf)
local ValidateNavigationStructureModule = require(script.Parent.Generated.validateNavigationStructure)

local function sameJson(Override, Override1): boolean
	-- upvalues: sameJson (copy)
	if typeof(Override) ~= "table" or typeof(Override1) ~= "table" then
		return Override == Override1
	end
	for i, value in Override do
		if not sameJson(value, Override1[i]) then
			return false
		end
	end
	for i1 in Override1 do
		if Override[i1] == nil then
			return false
		end
	end
	return true
end

return function(p1)
	-- upvalues: ValidateNavigationStructureModule (copy), sameJson (copy), SignalsModule (copy), StructureLookupOfModule (copy), CreateTabsInForceModule (copy)
	local Defaults = p1.defaults
	local Index = p1.index
	local Cache = p1.cache
	local ReportFunction: (any) -> () = p1.report
	
	local function _(p2, p3)
		-- upvalues: ReportFunction (copy)
		local Success, Result = pcall(p3)
		
		if not Success then
			ReportFunction(`cached override {p2}: {tostring(Result)}`)
		end
		return Success
	end
	
	local _ = function()
		-- upvalues: Cache (copy)
		local Success, Result = pcall(Cache.clear)
		
		if Success then
			return Cache.read() == nil, "the storage kept the copy"
		else
			return false, (tostring(Result))
		end
	end
	
	local _ = function()
		-- upvalues: Cache (copy), ReportFunction (copy)
		local Success, Result = pcall(Cache.clear)
		
		if not Success then
			ReportFunction(`cached override clear: {tostring(Result)}`)
		end
	end
	
	local function accept(Override, p2)
		-- upvalues: ValidateNavigationStructureModule (upval), ReportFunction (copy), Defaults (copy), Index (copy)
		local DecodeResult, DecodeResult2 = ValidateNavigationStructureModule.decode(Override)
		
		if DecodeResult == nil then
			ReportFunction(`{p2}: {DecodeResult2}`)
			
			return nil
		end
		local MergeResult = ValidateNavigationStructureModule.merge(Defaults, DecodeResult)
		local ValidateResult = ValidateNavigationStructureModule.validate(MergeResult, Index)
		
		if ValidateResult.ok then
			return MergeResult
		else
			ReportFunction(`{p2}: {table.concat(ValidateResult.problems, "; ")}`)
			
			return nil
		end
	end
	
	local Identity = p1.identity
	
	local _ = function()
		-- upvalues: Identity (copy)
		return if Identity.signInState(false) == "signedIn" then Identity.userId(false) else nil
	end
	
	local _ = function(Override, Owner)
		return { override = Override, owner = Owner }
	end
	
	local function readFaults()
		-- upvalues: p1 (copy)
		local CacheFaultsFunction = p1.cacheFaults
		
		if CacheFaultsFunction == nil then
			return { writes = 0, reads = 0 }
		else
			local CacheFaultsResult = CacheFaultsFunction()
			
			return {
				writes = CacheFaultsResult.writes,
				reads = CacheFaultsResult.reads
			}
		end
	end
	
	local _ = function(Override, Owner)
		-- upvalues: Cache (copy), ReportFunction (copy)
		local Success, Result = pcall(function()
			-- upvalues: Cache (upval), Override (copy), Owner (copy)
			Cache.write({ override = Override, owner = Owner })
		end)
		
		if not Success then
			ReportFunction(`cached override write: {tostring(Result)}`)
		end
		return Success
	end
	
	local function saveOwner(Override, UserIdResult)
		-- upvalues: readFaults (copy), Cache (copy), ReportFunction (copy), sameJson (upval)
		local config = { override = Override, owner = UserIdResult }
		local Faults = readFaults()
		local Success, Result = pcall(function()
			-- upvalues: Cache (upval), Override (copy), UserIdResult (copy)
			Cache.write({ override = Override, owner = UserIdResult })
		end)
		
		if not Success then
			ReportFunction(`cached override write: {tostring(Result)}`)
		end
		local Faults1 = readFaults()
		local ReadResult = Cache.read()
		local Faults2 = readFaults()
		
		if Success and sameJson(ReadResult, config) then return end
		local NoSuccess: boolean = not Success or Faults1.writes > Faults.writes
		
		if ReadResult == nil and Faults1.reads < Faults2.reads then
			if Faults2.writes <= Faults1.writes then
				ReportFunction(`cached override: its owner could not be {if NoSuccess then "saved or " else ""}read back; it is no longer cached`)
				
				return
			end
			if not NoSuccess then
				ReportFunction("cached override: its owner could not be read back; the cache's clear after the failed read was refused, so the owned copy may stay")
				
				return
			end
		end
		local NoReadResult = ReadResult == nil
		local Success2 = nil
		local Text = nil
		
		if NoReadResult then
			local Success1, Result1 = pcall(Cache.clear)
			Success2 = Success1
			Text = if Success1 then nil else tostring(Result1)
		else
			local Success3, Result2 = pcall(Cache.clear)
			local Text1 = nil
			local NoReadResult1 = nil
			
			if Success3 then
				NoReadResult1 = Cache.read() == nil
				Text1 = "the storage kept the copy"
			else
				NoReadResult1 = false
				Text1 = tostring(Result2)
			end
			Success2 = NoReadResult1
			Text = Text1
		end
		local ItsOwnerCouldNotBeReadBack: string = if NoReadResult then "its owner could not be read back" else "the storage did not keep its owner"
		
		if Success2 and not NoReadResult then
			ReportFunction(`cached override: {ItsOwnerCouldNotBeReadBack}; cleared so no other user starts on it`)
			
			return
		else
			ReportFunction(`cached override: {ItsOwnerCouldNotBeReadBack} and its clear {if Success2 then "cannot be checked" else `was refused ({tostring(Text)})`}; the unowned copy may stay, and the next launch's first user, possibly another user, starts on it`)
		end
	end
	
	local _ = function(Override, Owner)
		-- upvalues: Cache (copy), sameJson (upval), saveOwner (copy)
		local Success, Result = pcall(Cache.read)
		local Result1 = if Success and typeof(Result) == "table" then Result else nil
		
		if Result1 ~= nil and Result1.owner == nil and sameJson(Result1.override, Override) then
			saveOwner(Override, Owner)
		end
	end
	
	local Defaults1 = Defaults
	local UserIdResult = if Identity.signInState(false) == "signedIn" then Identity.userId(false) else nil
	local v1 = nil
	local Success, Result = pcall(Cache.read)
	
	if Success then
		if Result ~= nil then
			local Result2 = if typeof(Result) == "table" then Result else nil
			local Owner = if Result2 then Result2.owner else nil
			local Override = if Result2 then Result2.override else nil
			local UserIdResult2 = if Identity.signInState(false) == "signedIn" then Identity.userId(false) else nil
			
			if Override == nil or Owner ~= nil and typeof(Owner) ~= "number" then
				ReportFunction("cached override: not an owned copy (an older format); dropped")
				local Success2, Result3 = pcall(Cache.clear)
				
				if not Success2 then
					ReportFunction(`cached override clear: {tostring(Result3)}`)
				end
			elseif Owner == nil or UserIdResult2 == nil or Owner == UserIdResult2 then
				local CachedOverride = accept(Override, "cached override")
				
				if CachedOverride then
					Defaults1 = CachedOverride
					v1 = Override
					UserIdResult = if Owner == nil then UserIdResult2 else Owner
					
					if Owner == nil and UserIdResult2 ~= nil then
						local Success5, Result6 = pcall(Cache.read)
						local Result7 = if Success5 and typeof(Result6) == "table" then Result6 else nil
						
						if Result7 ~= nil and Result7.owner == nil and sameJson(Result7.override, Override) then
							saveOwner(Override, UserIdResult2)
						end
					end
				else
					local Success4, Result5 = pcall(Cache.clear)
					
					if not Success4 then
						ReportFunction(`cached override clear: {tostring(Result5)}`)
					end
				end
			else
				ReportFunction("cached override: saved for another user; dropped")
				local Success3, Result4 = pcall(Cache.clear)
				
				if not Success3 then
					ReportFunction(`cached override clear: {tostring(Result4)}`)
				end
			end
		end
	else
		ReportFunction(`cached override: {tostring(Result)}`)
		local Success1, Result1 = pcall(Cache.clear)
		
		if not Success1 then
			ReportFunction(`cached override clear: {tostring(Result1)}`)
		end
	end
	local Signal, Signal2 = SignalsModule.createSignal(Defaults1)
	local v2 = nil
	local v3 = nil
	local UserIdResult1 = nil
	local Flag = false
	local TabsEnabled = p1.tabsEnabled
	local TabsInForceModule = if TabsEnabled then CreateTabsInForceModule(TabsEnabled) else nil
	
	return {
		structure = Signal,
		lookup = SignalsModule.createComputed(function(p2)
			-- upvalues: StructureLookupOfModule (upval), Signal (copy), p1 (copy)
			return StructureLookupOfModule(Signal(p2), p1.isSubtabVisible)
		end),
		tabsEnabled = if TabsInForceModule then TabsInForceModule.tabsEnabled else nil,
		index = Index,
		offer = function(Override): boolean
			-- upvalues: accept (copy), v2 (ref), v3 (ref), UserIdResult1 (ref), Identity (copy), Cache (copy), ReportFunction (copy)
			local Override1 = accept(Override, "override")
			
			if Override1 == nil then
				return false
			end
			v2 = Override1
			v3 = Override
			UserIdResult1 = if Identity.signInState(false) == "signedIn" then Identity.userId(false) else nil
			local Owner = UserIdResult1
			local Success, Result = pcall(function()
				-- upvalues: Cache (upval), Override (copy), Owner (copy)
				Cache.write({ override = Override, owner = Owner })
			end)
			
			if not Success then
				ReportFunction(`cached override write: {tostring(Result)}`)
			end
			return true
		end,
		applyAtSignIn = function(): boolean
			-- upvalues: Identity (copy), TabsInForceModule (copy), UserIdResult1 (ref), v2 (ref), v3 (ref), v1 (ref), saveOwner (copy), UserIdResult (ref), Flag (ref), Signal (copy), Defaults (copy), Cache (copy), ReportFunction (copy), sameJson (upval), Signal2 (copy)
			local UserIdResult2 = Identity.userId(false)
			
			if TabsInForceModule then
				TabsInForceModule.atSignIn(UserIdResult2)
			end
			local v4 = if UserIdResult1 == nil or UserIdResult1 == UserIdResult2 then v2 else nil
			local Override = v3
			v2 = nil
			v3 = nil
			UserIdResult1 = nil
			
			if v4 == nil or Override == nil then
				if UserIdResult == nil or not Flag and UserIdResult == UserIdResult2 or Signal(false) == Defaults then
					if UserIdResult == nil and v1 ~= nil and UserIdResult2 ~= nil then
						local Override1 = v1
						local Success1, Result1 = pcall(Cache.read)
						local Result2 = if Success1 and typeof(Result1) == "table" then Result1 else nil
						
						if Result2 ~= nil and Result2.owner == nil and sameJson(Result2.override, Override1) then
							saveOwner(Override1, UserIdResult2)
						end
					end
				else
					v4 = Defaults
					v1 = nil
					local Success, Result = pcall(Cache.clear)
					
					if not Success then
						ReportFunction(`cached override clear: {tostring(Result)}`)
					end
				end
			else
				v1 = Override
				saveOwner(Override, UserIdResult2)
			end
			UserIdResult = UserIdResult2
			Flag = false
			
			if v4 == nil then
				return false
			else
				Signal2(v4)
				
				return true
			end
		end,
		atUserLeft = function()
			-- upvalues: UserIdResult1 (ref), v2 (ref), v3 (ref), Flag (ref), UserIdResult (ref), TabsInForceModule (copy)
			if UserIdResult1 ~= nil then
				v2 = nil
				v3 = nil
				UserIdResult1 = nil
			end
			Flag = UserIdResult ~= nil
			
			if TabsInForceModule then
				TabsInForceModule.atUserLeft()
			end
		end,
		canOpen = function(p2): boolean
			-- upvalues: Index (copy)
			return Index.routes[p2] ~= nil
		end,
		dispose = function()
			-- upvalues: v2 (ref), v3 (ref), TabsInForceModule (copy), Cache (copy)
			v2 = nil
			v3 = nil
			
			if TabsInForceModule then
				TabsInForceModule.dispose()
			end
			Cache.dispose()
		end
	}
end