-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local SignalsModule = require(CloudClientOffer.Parent.Signals)
local _ = require(CloudClientOffer.CloudClientServiceAdapter)
local _ = require(CloudClientOffer.CloudClientExperiment)
local _ = require(CloudClientOffer.Stores.GetCloudClientSessionStore.createCloudClientSessionStore)
local FFlagLuaAppCloudClientOfferDryRunModule = require(CloudClientOffer.Flags.FFlagLuaAppCloudClientOfferDryRun)
local FFlagLuaAppCloudClientOfferSurvivesUnmountModule = require(CloudClientOffer.Flags.FFlagLuaAppCloudClientOfferSurvivesUnmount)
local FFlagLuaAppCloudClientOfferDecisionTelemetryModule = require(CloudClientOffer.Flags.FFlagLuaAppCloudClientOfferDecisionTelemetry)

local function getRefusalKey(Kind, p1): string --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
	return `{Kind}/{p1}`
end

return function(p1)
	-- upvalues: SignalsModule (copy), FFlagLuaAppCloudClientOfferDryRunModule (copy), FFlagLuaAppCloudClientOfferSurvivesUnmountModule (copy), FFlagLuaAppCloudClientOfferDecisionTelemetryModule (copy), getRefusalKey (copy)
	local Service = p1.service
	local Experiment = p1.experiment
	local Session = p1.session
	local Candidates = p1.candidates
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local Count = 0
	local v4 = nil
	local Flag = false
	
	local function decide(LocalInfo) --[[ Line: 82 | Recovered 7 calls inlined by the compiler ]]
		-- upvalues: v2 (ref), v3 (ref), v1 (ref), Signal2 (copy)
		local Callback: (any) -> () = v2
		v2 = nil
		v3 = nil
		
		if v1 ~= nil then
			v1 = nil
			Signal2(nil)
		end
		if Callback ~= nil then
			Callback(LocalInfo)
		end
	end
	
	local function releaseHeldOffer() --[[ Line: 95 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: v1 (ref), Service (copy)
		local v5 = v1
		
		if v5 ~= nil then
			Service.releaseReservation(v5.reservationToken)
		end
	end
	
	local function tryCandidate(p2, p3: number, Count1)
		-- upvalues: Flag (ref), Count (ref), Candidates (copy), v2 (ref), v3 (ref), v1 (ref), Signal2 (copy), tryCandidate (copy), Session (copy), Service (copy), FFlagLuaAppCloudClientOfferDryRunModule (upval), Experiment (copy), decide (copy), getRefusalKey (upval)
		local function isStale() --[[ Line: 103 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: Flag (upval), Count1 (copy), Count (upval)
			return Flag or Count1 ~= Count
		end
		
		local Candidate = Candidates[p3]
		
		if Candidate == nil then
			local LocalInfo = { kind = "Local" }
			decide(LocalInfo)
		else
			local function tryNextCandidate() --[[ Line: 111 | Recovered 3 calls inlined by the compiler ]]
				-- upvalues: Flag (upval), Count1 (copy), Count (upval), tryCandidate (upval), p2 (copy), p3 (copy)
				if not Flag and Count1 == Count then
					tryCandidate(p2, p3 + 1, Count1)
				end
			end
			
			local RefusalKey: string = getRefusalKey(Candidate.kind, p2)
			local Data = { kind = Candidate.kind }
			
			if not Session.isPlaceRefused(RefusalKey) then
				local function onReserved(Result)
					-- upvalues: Flag (upval), Count1 (copy), Count (upval), Service (upval), Candidate (copy), v1 (upval), Signal2 (upval), v3 (upval), isStale (copy)
					if isStale() then
						Service.releaseReservation(Result)
						
						return
					end
					local Data = { kind = Candidate.kind, reservationToken = Result }
					v1 = Data
					Signal2(Data)
					local Callback: (any) -> () = v3
					
					if Callback ~= nil then
						Callback(Data)
					end
				end
				
				local function onReservationFailed(p4)
					-- upvalues: Flag (upval), Count1 (copy), Count (upval), FFlagLuaAppCloudClientOfferDryRunModule (upval), v2 (upval), v3 (upval), v1 (upval), Signal2 (upval), Session (upval), RefusalKey (copy), tryCandidate (upval), p2 (copy), p3 (copy), tryNextCandidate (copy), isStale (copy), decide (upval)
					if isStale() then return end
					if FFlagLuaAppCloudClientOfferDryRunModule and p4.kind == "Unavailable" and p4.reason == "DryRun" then
						local LocalInfo = { kind = "Local" }
						decide(LocalInfo)
					else
						if p4.kind == "Ineligible" then
							Session.markPlaceRefused(RefusalKey)
						end
						tryNextCandidate()
					end
				end
				
				Service.checkEligibility(Data):andThen(function(Result)
					-- upvalues: Flag (upval), Count1 (copy), Count (upval), tryCandidate (upval), p2 (copy), p3 (copy), Experiment (upval), v2 (upval), v3 (upval), v1 (upval), Signal2 (upval), Service (upval), Data (copy), onReserved (copy), onReservationFailed (copy), tryNextCandidate (copy), isStale (copy), decide (upval)
					if isStale() then return end
					if Result then
						Experiment.logExposure()
						
						if Experiment.isTreatment() then
							Service.makeReservation(p2, Data):andThen(onReserved, onReservationFailed)
							
							return
						end
						local LocalInfo = { kind = "Local" }
						decide(LocalInfo)
					else
						tryNextCandidate()
					end
				end, tryNextCandidate)
			else
				tryNextCandidate()
			end
		end
	end
	
	local OnReservationExpiredResult = Service.onReservationExpired(function(ReservationToken)
		-- upvalues: v1 (ref), Flag (ref), v2 (ref), v3 (ref), Signal2 (copy), decide (copy)
		local v5 = v1
		
		if Flag or v5 == nil or v5.reservationToken ~= ReservationToken then return end
		local StayInfo = { kind = "Stay", expired = true }
		decide(StayInfo)
	end)
	
	return {
		getHeldOffer = Signal,
		request = function(p2, p3, p4): number?
			-- upvalues: FFlagLuaAppCloudClientOfferSurvivesUnmountModule (upval), Flag (ref), v1 (ref), v2 (ref), v4 (ref), Count (ref), v3 (ref), tryCandidate (copy)
			if FFlagLuaAppCloudClientOfferSurvivesUnmountModule then
				if Flag or v1 ~= nil or v2 ~= nil and v4 == p2 then
					return nil
				end
				v4 = p2
			elseif Flag or v2 ~= nil then
				return nil
			end
			Count += 1
			v2 = p3
			v3 = p4
			tryCandidate(p2, 1, Count)
			
			return Count
		end,
		cancel = function(Count1)
			-- upvalues: Flag (ref), Count (ref), v1 (ref), v2 (ref), v3 (ref)
			if not Flag and Count1 == Count and v1 == nil and v2 ~= nil then
				Count += 1
				v2 = nil
				v3 = nil
			end
		end,
		cancelPending = function()
			-- upvalues: Flag (ref), v1 (ref), v2 (ref), Count (ref), v3 (ref)
			if not Flag and v1 == nil and v2 ~= nil then
				Count += 1
				v2 = nil
				v3 = nil
			end
		end,
		accept = function()
			-- upvalues: v1 (ref), Flag (ref), FFlagLuaAppCloudClientOfferDecisionTelemetryModule (upval), Service (copy), v2 (ref), v3 (ref), Signal2 (copy), decide (copy)
			local Offer = v1
			
			if Flag or Offer == nil then return end
			if FFlagLuaAppCloudClientOfferDecisionTelemetryModule then
				Service.reportDecision(Offer.reservationToken, "accepted")
			end
			local StreamInfo = { kind = "Stream", offer = Offer }
			decide(StreamInfo)
		end,
		decline = function()
			-- upvalues: Flag (ref), v1 (ref), FFlagLuaAppCloudClientOfferDecisionTelemetryModule (upval), Service (copy), v2 (ref), v3 (ref), Signal2 (copy), decide (copy), releaseHeldOffer (copy)
			if Flag or v1 == nil then return end
			if FFlagLuaAppCloudClientOfferDecisionTelemetryModule then
				Service.reportDecision(v1.reservationToken, "rejected")
			end
			releaseHeldOffer()
			local LocalInfo = { kind = "Local" }
			decide(LocalInfo)
		end,
		dismiss = function()
			-- upvalues: Flag (ref), v1 (ref), FFlagLuaAppCloudClientOfferDecisionTelemetryModule (upval), Service (copy), v2 (ref), v3 (ref), Signal2 (copy), decide (copy), releaseHeldOffer (copy)
			if Flag or v1 == nil then return end
			if FFlagLuaAppCloudClientOfferDecisionTelemetryModule then
				Service.reportDecision(v1.reservationToken, "dismissed")
			end
			releaseHeldOffer()
			local StayInfo = { kind = "Stay", expired = false }
			decide(StayInfo)
		end,
		dispose = function()
			-- upvalues: Flag (ref), v2 (ref), v3 (ref), v1 (ref), Service (copy), OnReservationExpiredResult (copy), releaseHeldOffer (copy)
			Flag = true
			v2 = nil
			v3 = nil
			releaseHeldOffer()
			v1 = nil
			OnReservationExpiredResult:Disconnect()
		end
	}
end