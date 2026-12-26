-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy), PromiseModule (copy)
	local Count = 0
	local T = {}
	local Data = nil
	local v1 = nil
	
	local function getRequestSignal(PlaceId) --[[ Line: 76 | Recovered 13 calls inlined by the compiler ]]
		-- upvalues: T (copy), SignalsModule (upval)
		local Entry = T[PlaceId]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(false)
			Entry = { getIsPending = Signal, setIsPending = Signal2 }
			T[PlaceId] = Entry
		end
		return Entry
	end
	
	local function turnStarterMatchesTarget(Target): boolean --[[ Line: 93 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Data (ref)
		return Data ~= nil and (Data.target.placeId == Target.placeId and (Target.universeId == nil or Data.target.universeId == Target.universeId))
	end
	
	local function finishRequest(p1, p2)
		-- upvalues: v1 (ref), T (copy), SignalsModule (upval), getRequestSignal (copy)
		if v1 ~= p1 then return end
		v1 = nil
		local PlaceId = p1.target.placeId
		getRequestSignal(PlaceId).setIsPending(false)
		
		if p2 == nil then
			p1.resolve()
		else
			p1.reject(p2)
		end
	end
	
	local function beginRequest(p1)
		-- upvalues: v1 (ref), PromiseModule (upval), Data (ref), Count (ref), T (copy), SignalsModule (upval), turnStarterMatchesTarget (copy), getRequestSignal (copy)
		if v1 ~= nil then
			return nil, PromiseModule.reject("agent_rollback_busy")
		elseif turnStarterMatchesTarget(p1) then
			Count += 1
			local Id: number = Count
			local Data1 = Data
			
			return Id, (PromiseModule.new(function(Resolve, Reject)
				-- upvalues: v1 (upval), Id (copy), p1 (copy), Data1 (copy), T (upval), SignalsModule (upval), getRequestSignal (upval)
				v1 = {
					id = Id,
					target = {
						universeId = if p1.universeId == nil then Data1.target.universeId else p1.universeId,
						placeId = p1.placeId
					},
					resolve = Resolve,
					reject = Reject
				}
				local PlaceId = p1.placeId
				getRequestSignal(PlaceId).setIsPending(true)
			end))
		else
			return nil, PromiseModule.reject("agent_rollback_no_turn_starter")
		end
	end
	
	local function setRequestData(Id, p1)
		-- upvalues: v1 (ref), Data (ref), T (copy), SignalsModule (upval), getRequestSignal (copy), turnStarterMatchesTarget (copy)
		local v2 = v1
		
		if v2 == nil or v2.id ~= Id then
			return false
		end
		local Target = v2.target
		
		if turnStarterMatchesTarget(Target) then
			local Data1 = Data
			
			if Data1 == nil then
				if v1 == v2 then
					v1 = nil
					local PlaceId = v2.target.placeId
					getRequestSignal(PlaceId).setIsPending(false)
					v2.reject("agent_rollback_start_failed")
				end
				return false
			else
				local Success, Result = pcall(Data1.startTurn, {
					id = Id,
					universeId = v2.target.universeId,
					placeId = v2.target.placeId,
					versionNumber = p1.versionNumber,
					noteTitle = p1.noteTitle,
					noteDescription = p1.noteDescription
				}, function()
					-- upvalues: v2 (copy), v1 (upval), T (upval), SignalsModule (upval), getRequestSignal (upval)
					if v1 ~= v2 then return end
					v1 = nil
					local PlaceId = v2.target.placeId
					getRequestSignal(PlaceId).setIsPending(false)
					v2.resolve()
				end, function()
					-- upvalues: v2 (copy), v1 (upval), T (upval), SignalsModule (upval), getRequestSignal (upval)
					if v1 ~= v2 then return end
					v1 = nil
					local PlaceId = v2.target.placeId
					getRequestSignal(PlaceId).setIsPending(false)
					v2.reject("agent_rollback_start_failed")
				end)
				
				if (not Success or not Result) and v1 == v2 then
					v1 = nil
					local PlaceId = v2.target.placeId
					getRequestSignal(PlaceId).setIsPending(false)
					v2.reject("agent_rollback_start_failed")
				end
				return Success and Result
			end
		else
			if v1 == v2 then
				v1 = nil
				local PlaceId = v2.target.placeId
				getRequestSignal(PlaceId).setIsPending(false)
				v2.reject("agent_rollback_start_failed")
			end
			return false
		end
	end
	
	return {
		getIsPendingForPlaceId = function(p1)
			-- upvalues: T (copy), SignalsModule (upval), getRequestSignal (copy)
			return getRequestSignal(p1).getIsPending
		end,
		registerTurnStarter = function(Target, Registration, StartTurn): boolean
			-- upvalues: Data (ref), v1 (ref), T (copy), SignalsModule (upval), getRequestSignal (copy)
			if Data ~= nil and Data.registration ~= Registration then
				return false
			end
			local v2 = v1
			
			if v2 ~= nil and (v2.target.placeId ~= Target.placeId or v2.target.universeId ~= Target.universeId) and v1 == v2 then
				v1 = nil
				local PlaceId = v2.target.placeId
				getRequestSignal(PlaceId).setIsPending(false)
				v2.reject("agent_rollback_start_failed")
			end
			Data = {
				target = Target,
				registration = Registration,
				startTurn = StartTurn
			}
			
			return true
		end,
		unregisterTurnStarter = function(Registration)
			-- upvalues: Data (ref), v1 (ref), T (copy), SignalsModule (upval), getRequestSignal (copy)
			if Data == nil or Data.registration ~= Registration then return end
			Data = nil
			local v2 = v1
			
			if v2 ~= nil then
				if v1 ~= v2 then return end
				v1 = nil
				local PlaceId = v2.target.placeId
				getRequestSignal(PlaceId).setIsPending(false)
				v2.reject("agent_rollback_start_failed")
			end
		end,
		beginRequest = beginRequest,
		setRequestData = setRequestData,
		failRequest = function(Id): boolean
			-- upvalues: v1 (ref), T (copy), SignalsModule (upval), getRequestSignal (copy)
			local v2 = v1
			
			if v2 == nil or v2.id ~= Id then
				return false
			end
			if v1 == v2 then
				v1 = nil
				local PlaceId = v2.target.placeId
				getRequestSignal(PlaceId).setIsPending(false)
				v2.reject("agent_rollback_start_failed")
			end
			return true
		end,
		cancelRequestForPlaceId = function(PlaceId): boolean
			-- upvalues: v1 (ref), T (copy), SignalsModule (upval), getRequestSignal (copy)
			local v2 = v1
			
			if v2 == nil or v2.target.placeId ~= PlaceId then
				return false
			end
			if v1 == v2 then
				v1 = nil
				local PlaceId1 = v2.target.placeId
				getRequestSignal(PlaceId1).setIsPending(false)
				v2.reject("agent_rollback_cancelled")
			end
			return true
		end,
		request = function(p1, p2)
			-- upvalues: beginRequest (copy), setRequestData (copy)
			local BeginRequestResult, BeginRequestResult2 = beginRequest(p1)
			
			if BeginRequestResult ~= nil then
				setRequestData(BeginRequestResult, p2)
			end
			return BeginRequestResult2
		end,
		reset = function()
			-- upvalues: v1 (ref), T (copy), SignalsModule (upval), Data (ref), getRequestSignal (copy)
			local v2 = v1
			
			if v2 ~= nil and v1 == v2 then
				v1 = nil
				local PlaceId = v2.target.placeId
				getRequestSignal(PlaceId).setIsPending(false)
				v2.reject("agent_rollback_start_failed")
			end
			Data = nil
		end
	}
end