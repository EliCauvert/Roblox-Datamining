local BuyRobuxHeaderWidget = script:FindFirstAncestor("BuyRobuxHeaderWidget")
local Parent = BuyRobuxHeaderWidget.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local BuyRobuxHeaderWidgetErrorsModule = require(BuyRobuxHeaderWidget.Generated.BuyRobuxHeaderWidgetErrors)

local function _()
	return {}
end

local function createState(p1)
	-- upvalues: CreatePersistedValueModule (copy), BuyRobuxHeaderWidgetErrorsModule (copy), SignalsModule (copy), SignalsExperimentalModule (copy)
	local t = {}
	local PersistedValueModule = CreatePersistedValueModule(p1, {
		key = "VirtualItemRobuxBadgeAcknowledgeTime",
		backend = "appStorage",
		scope = "device",
		format = "text",
		identity = "keep",
		onError = function(p2, p3)
			-- upvalues: BuyRobuxHeaderWidgetErrorsModule (upval)
			BuyRobuxHeaderWidgetErrorsModule.report("storage", p3, {
				source = `BuyRobuxHeaderWidget.RobuxBadgeAcknowledge.acknowledgeTime.{p2}`
			})
		end
	})
	
	local function _()
		-- upvalues: PersistedValueModule (copy), t (copy)
		local Success, Result = pcall(PersistedValueModule.read)
		
		return if Success and type(Result) == "string" then Result else t.acknowledgeTime
	end
	
	local CreateSignalFunction = SignalsModule.createSignal
	local Success, Result = pcall(PersistedValueModule.read)
	local Signal, Signal2 = CreateSignalFunction(if Success and type(Result) == "string" then Result else t.acknowledgeTime)
	local Count = 0
	
	return {
		getAcknowledgeTime = Signal,
		setAcknowledgeTime = function(Callback)
			-- upvalues: Signal (copy), Signal2 (copy), PersistedValueModule (copy)
			local SignalResult = Signal(false)
			local CallbackResult = if typeof(Callback) == "function" then Callback(SignalResult) else Callback
			Signal2(CallbackResult)
			
			if CallbackResult == nil then
				PersistedValueModule.clear()
				
				return
			else
				PersistedValueModule.write(CallbackResult)
			end
		end,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), PersistedValueModule (copy), t (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), PersistedValueModule (upval), t (upval)
				local Success, Result = pcall(PersistedValueModule.read)
				Signal2(if Success and type(Result) == "string" then Result else t.acknowledgeTime)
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
		dispose = function()
			-- upvalues: PersistedValueModule (copy)
			PersistedValueModule.dispose()
		end
	}, function()
		-- upvalues: Count (ref)
		Count += 1
	end
end

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy)
	local State, State2 = createState(p1)
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	local DisposeFunction = State.dispose
	
	function State.dispose()
		-- upvalues: DisposeFunction (copy), Keep (copy), State2 (copy)
		DisposeFunction()
		Keep()
		State2()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("BuyRobuxHeaderWidget.RobuxBadgeAcknowledge", create).get
})