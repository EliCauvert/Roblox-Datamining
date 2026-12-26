-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local PromiseModule = require(CloudClientOffer.Parent.Promise)
local _ = require(CloudClientOffer.CloudClientServiceAdapter)

local function createDeferred()
	-- upvalues: PromiseModule (copy)
	local T = {}
	
	return PromiseModule.new(function(Resolve, Reject)
		-- upvalues: T (copy)
		T.resolve = Resolve
		T.reject = Reject
	end), T
end

return function()
	-- upvalues: PromiseModule (copy)
	local EligibilityChecks = {}
	local Reservations = {}
	local List = {}
	local ReportedDecisions = {}
	local Tbl = {}
	
	return {
		adapter = {
			checkEligibility = function(p1)
				-- upvalues: PromiseModule (upval), EligibilityChecks (copy)
				local T = {}
				local NewPromise = PromiseModule.new(function(Resolve, Reject)
					-- upvalues: T (copy)
					T.resolve = Resolve
					T.reject = Reject
				end)
				table.insert(EligibilityChecks, { kind = p1.kind, resolve = T.resolve, reject = T.reject })
				
				return NewPromise
			end,
			makeReservation = function(PlaceId, p1)
				-- upvalues: PromiseModule (upval), Reservations (copy)
				local T = {}
				local NewPromise = PromiseModule.new(function(Resolve, Reject)
					-- upvalues: T (copy)
					T.resolve = Resolve
					T.reject = Reject
				end)
				table.insert(Reservations, {
					placeId = PlaceId,
					kind = p1.kind,
					resolve = T.resolve,
					reject = T.reject
				})
				
				return NewPromise
			end,
			releaseReservation = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end,
			reportDecision = function(Value, Decision)
				-- upvalues: ReportedDecisions (copy), List (copy)
				table.insert(ReportedDecisions, {
					reservationToken = Value,
					decision = Decision,
					wasReleased = table.find(List, Value) ~= nil
				})
			end,
			onReservationExpired = function(Key)
				-- upvalues: Tbl (copy)
				Tbl[Key] = true
				
				return {
					Disconnect = function()
						-- upvalues: Tbl (upval), Key (copy)
						Tbl[Key] = nil
					end
				}
			end
		},
		eligibilityChecks = EligibilityChecks,
		reservations = Reservations,
		releasedTokens = List,
		reportedDecisions = ReportedDecisions,
		getExpiredListenerCount = function(): number
			-- upvalues: Tbl (copy)
			local Count = 0
			
			for _ in Tbl do
				Count += 1
			end
			return Count
		end,
		fireReservationExpired = function(p1)
			-- upvalues: Tbl (copy)
			for i in table.clone(Tbl) do
				i(p1)
			end
		end
	}
end