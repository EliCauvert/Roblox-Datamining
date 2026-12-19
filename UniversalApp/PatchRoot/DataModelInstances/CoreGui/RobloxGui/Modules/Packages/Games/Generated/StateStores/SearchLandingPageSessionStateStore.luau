local Parent = script:FindFirstAncestor("Games").Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local HttpService = game:GetService("HttpService")

local function _()
	return { sessionId = "" }
end

local function createState()
	-- upvalues: SignalsModule (copy), HttpService (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(({ sessionId = "" }).sessionId)
	local Count = 0
	
	return {
		getSessionId = Signal,
		setSessionId = Signal2,
		get = function()
			-- upvalues: Signal (copy), HttpService (upval), Signal2 (copy)
			local SignalResult = Signal(false)
			
			if SignalResult == "" then
				SignalResult = HttpService:GenerateGUID(false)
				Signal2(SignalResult)
			end
			return SignalResult
		end,
		refresh = function()
			-- upvalues: HttpService (upval), Signal2 (copy)
			local Guid = HttpService:GenerateGUID(false)
			Signal2(Guid)
			
			return Guid
		end,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy)
			local config = { sessionId = "" }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy)
				Signal2(config.sessionId)
			end)
		end,
		identityCheck = function()
			-- upvalues: Count (ref)
			local Count1 = Count
			
			return function(): boolean
				-- upvalues: Count (upval), Count1 (copy)
				return Count == Count1
			end
		end,
		dispose = function() end
	}, function()
		-- upvalues: Count (ref)
		Count += 1
	end
end

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy)
	local State, State2 = createState()
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Keep (copy), State2 (copy)
		Keep()
		State2()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("Games.SearchLandingPageSession", create).get
})