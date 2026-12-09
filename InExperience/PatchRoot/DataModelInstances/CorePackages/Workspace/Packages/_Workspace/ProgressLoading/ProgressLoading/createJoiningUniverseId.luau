local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local SignalsModule = require(Parent.Signals)
local PlaceDetailsModule = require(Parent.DataHydration.PlaceDetails)
local FFlagDataHydrationAccountResetGenerationModule = require(Parent.DataHydration.FFlagDataHydrationAccountResetGeneration)
local LoadingScreenTelemetryModule = require(ProgressLoading.LoadingScreenTelemetry)

return function(p1: number, p2: number, p3)
	-- upvalues: SignalsModule (copy), LoadingScreenTelemetryModule (copy), PlaceDetailsModule (copy), FFlagDataHydrationAccountResetGenerationModule (copy)
	local DataModel = if p3 and p3.dataModel then p3.dataModel else game
	local PlaceDetailsStore = p3 and p3.placeDetailsStore
	local GameId = if p2 and p2 > 0 then p2 else nil
	local Signal, Signal2 = SignalsModule.createSignal(if DataModel.GameId > 0 then DataModel.GameId else GameId or 0)
	local IsGameIdAbove = DataModel.GameId > 0
	local Largest = if p1 > 0 then p1 else math.max(DataModel.PlaceId, 0)
	local Connection = nil
	local Connection1 = nil
	local DeferredThread = nil
	local Effect = nil
	local Flag = false
	
	local function _(p4: number)
		-- upvalues: IsGameIdAbove (ref), Connection (ref), GameId (copy), LoadingScreenTelemetryModule (upval), Signal2 (copy)
		if IsGameIdAbove or p4 <= 0 then return end
		IsGameIdAbove = true
		
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		if GameId and p4 ~= GameId then
			LoadingScreenTelemetryModule.countJoiningUniverseIdHintMismatch()
		end
		Signal2(p4)
	end
	
	local _ = function(p4: number)
		-- upvalues: Flag (ref), IsGameIdAbove (ref), DeferredThread (ref), PlaceDetailsStore (copy), PlaceDetailsModule (upval), Effect (ref), SignalsModule (upval), FFlagDataHydrationAccountResetGenerationModule (upval), Connection (ref), GameId (copy), LoadingScreenTelemetryModule (upval), Signal2 (copy)
		if not Flag and p4 > 0 and not IsGameIdAbove then
			Flag = true
			local Text = tostring(p4)
			DeferredThread = task.defer(function()
				-- upvalues: DeferredThread (upval), PlaceDetailsStore (upval), PlaceDetailsModule (upval), Effect (upval), SignalsModule (upval), IsGameIdAbove (upval), FFlagDataHydrationAccountResetGenerationModule (upval), Text (copy), Connection (upval), GameId (upval), LoadingScreenTelemetryModule (upval), Signal2 (upval)
				DeferredThread = nil
				local v1 = PlaceDetailsStore or PlaceDetailsModule.getPlaceDetailsStore(false)
				local GetAccountResetGenerationFunction = v1.getAccountResetGeneration
				Effect = SignalsModule.createEffect(function(p5)
					-- upvalues: IsGameIdAbove (upval), FFlagDataHydrationAccountResetGenerationModule (upval), GetAccountResetGenerationFunction (copy), v1 (copy), Text (upval), Connection (upval), GameId (upval), LoadingScreenTelemetryModule (upval), Signal2 (upval)
					if IsGameIdAbove then return end
					if FFlagDataHydrationAccountResetGenerationModule and GetAccountResetGenerationFunction then
						GetAccountResetGenerationFunction(p5)
					end
					local DataResult = v1.getAndFetchPlaceDetails(Text).data(p5)
					local Number = if DataResult and DataResult.universeId then tonumber(DataResult.universeId) else nil
					
					if Number and not IsGameIdAbove then
						if Number <= 0 then return end
						IsGameIdAbove = true
						
						if Connection then
							Connection:Disconnect()
							Connection = nil
						end
						if GameId and Number ~= GameId then
							LoadingScreenTelemetryModule.countJoiningUniverseIdHintMismatch()
						end
						Signal2(Number)
					end
				end)
			end)
			
			return
		end
	end
	
	local function onGameId()
		-- upvalues: DataModel (copy), IsGameIdAbove (ref), Connection (ref), GameId (copy), LoadingScreenTelemetryModule (upval), Signal2 (copy)
		local GameId1: number = DataModel.GameId
		
		if not IsGameIdAbove then
			if GameId1 <= 0 then return end
			IsGameIdAbove = true
			
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			if GameId and GameId1 ~= GameId then
				LoadingScreenTelemetryModule.countJoiningUniverseIdHintMismatch()
			end
			Signal2(GameId1)
		end
	end
	
	local function onPlaceId()
		-- upvalues: DataModel (copy), Connection1 (ref), Flag (ref), IsGameIdAbove (ref), DeferredThread (ref), PlaceDetailsStore (copy), PlaceDetailsModule (upval), Effect (ref), SignalsModule (upval), FFlagDataHydrationAccountResetGenerationModule (upval), Connection (ref), GameId (copy), LoadingScreenTelemetryModule (upval), Signal2 (copy)
		local PlaceId: number = DataModel.PlaceId
		
		if PlaceId <= 0 then return end
		if Connection1 then
			Connection1:Disconnect()
			Connection1 = nil
		end
		if not Flag and PlaceId > 0 then
			if IsGameIdAbove then return end
			Flag = true
			local Text = tostring(PlaceId)
			DeferredThread = task.defer(function()
				-- upvalues: DeferredThread (upval), PlaceDetailsStore (upval), PlaceDetailsModule (upval), Effect (upval), SignalsModule (upval), IsGameIdAbove (upval), FFlagDataHydrationAccountResetGenerationModule (upval), Text (copy), Connection (upval), GameId (upval), LoadingScreenTelemetryModule (upval), Signal2 (upval)
				DeferredThread = nil
				local v1 = PlaceDetailsStore or PlaceDetailsModule.getPlaceDetailsStore(false)
				local GetAccountResetGenerationFunction = v1.getAccountResetGeneration
				Effect = SignalsModule.createEffect(function(p4)
					-- upvalues: IsGameIdAbove (upval), FFlagDataHydrationAccountResetGenerationModule (upval), GetAccountResetGenerationFunction (copy), v1 (copy), Text (upval), Connection (upval), GameId (upval), LoadingScreenTelemetryModule (upval), Signal2 (upval)
					if IsGameIdAbove then return end
					if FFlagDataHydrationAccountResetGenerationModule and GetAccountResetGenerationFunction then
						GetAccountResetGenerationFunction(p4)
					end
					local DataResult = v1.getAndFetchPlaceDetails(Text).data(p4)
					local Number = if DataResult and DataResult.universeId then tonumber(DataResult.universeId) else nil
					
					if Number and not IsGameIdAbove then
						if Number <= 0 then return end
						IsGameIdAbove = true
						
						if Connection then
							Connection:Disconnect()
							Connection = nil
						end
						if GameId and Number ~= GameId then
							LoadingScreenTelemetryModule.countJoiningUniverseIdHintMismatch()
						end
						Signal2(Number)
					end
				end)
			end)
		end
	end
	
	if DataModel.GameId <= 0 then
		Connection = DataModel:GetPropertyChangedSignal("GameId"):Connect(onGameId)
	end
	if Largest <= 0 then
		Connection1 = DataModel:GetPropertyChangedSignal("PlaceId"):Connect(onPlaceId)
	end
	if not Flag and Largest > 0 and not IsGameIdAbove then
		Flag = true
		local Text = tostring(Largest)
		DeferredThread = task.defer(function()
			-- upvalues: DeferredThread (ref), PlaceDetailsStore (copy), PlaceDetailsModule (upval), Effect (ref), SignalsModule (upval), IsGameIdAbove (ref), FFlagDataHydrationAccountResetGenerationModule (upval), Text (copy), Connection (ref), GameId (copy), LoadingScreenTelemetryModule (upval), Signal2 (copy)
			DeferredThread = nil
			local v1 = PlaceDetailsStore or PlaceDetailsModule.getPlaceDetailsStore(false)
			local GetAccountResetGenerationFunction = v1.getAccountResetGeneration
			Effect = SignalsModule.createEffect(function(p4)
				-- upvalues: IsGameIdAbove (upval), FFlagDataHydrationAccountResetGenerationModule (upval), GetAccountResetGenerationFunction (copy), v1 (copy), Text (upval), Connection (upval), GameId (upval), LoadingScreenTelemetryModule (upval), Signal2 (upval)
				if IsGameIdAbove then return end
				if FFlagDataHydrationAccountResetGenerationModule and GetAccountResetGenerationFunction then
					GetAccountResetGenerationFunction(p4)
				end
				local DataResult = v1.getAndFetchPlaceDetails(Text).data(p4)
				local Number = if DataResult and DataResult.universeId then tonumber(DataResult.universeId) else nil
				
				if Number and not IsGameIdAbove then
					if Number <= 0 then return end
					IsGameIdAbove = true
					
					if Connection then
						Connection:Disconnect()
						Connection = nil
					end
					if GameId and Number ~= GameId then
						LoadingScreenTelemetryModule.countJoiningUniverseIdHintMismatch()
					end
					Signal2(Number)
				end
			end)
		end)
	end
	return {
		getUniverseId = Signal,
		destroy = function()
			-- upvalues: Connection (ref), Connection1 (ref), DeferredThread (ref), Effect (ref)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			if Connection1 then
				Connection1:Disconnect()
				Connection1 = nil
			end
			if DeferredThread then
				task.cancel(DeferredThread)
				DeferredThread = nil
			end
			if Effect then
				Effect()
				Effect = nil
			end
		end
	}
end