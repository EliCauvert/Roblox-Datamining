local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local LauncherModule = require(GamePlayButton.StoreExtensions.Launcher)

local function defaults()
	return { lastLaunchAt = {}, preparingPurchase = {} }
end

local function createState()
	-- upvalues: defaults (copy), SignalsModule (copy), CreateSignalMapModule (copy), SignalsExperimentalModule (copy)
	local DefaultsResult = defaults()
	local Signal, Signal2 = SignalsModule.createSignal(DefaultsResult.attempt)
	local SignalMapModule = CreateSignalMapModule(DefaultsResult.lastLaunchAt)
	local SignalMapModule1 = CreateSignalMapModule(DefaultsResult.preparingPurchase)
	local Count = 0
	
	return {
		getAttempt = Signal,
		setAttempt = Signal2,
		getLastLaunchAt = SignalMapModule.get,
		lastLaunchAtMap = SignalMapModule,
		getPreparingPurchase = SignalMapModule1.get,
		preparingPurchaseMap = SignalMapModule1,
		reset = function()
			-- upvalues: defaults (upval), SignalsExperimentalModule (upval), Signal2 (copy), SignalMapModule (copy), SignalMapModule1 (copy)
			local DefaultsResult = defaults()
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), DefaultsResult (copy), SignalMapModule (upval), SignalMapModule1 (upval)
				Signal2(DefaultsResult.attempt)
				SignalMapModule.clear()
				SignalMapModule1.clear()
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

local ApiFunction = LauncherModule.api

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Clear = ObserveIdentityFunction(p1.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy)
		Clear()
		State2()
	end
	
	local ApiResult = ApiFunction(State, p1)
	
	return {
		getAttempt = State.getAttempt,
		setAttempt = State.setAttempt,
		getLastLaunchAt = State.getLastLaunchAt,
		lastLaunchAtMap = State.lastLaunchAtMap,
		getPreparingPurchase = State.getPreparingPurchase,
		preparingPurchaseMap = State.preparingPurchaseMap,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		answer = ApiResult.answer,
		isPreparingPurchase = ApiResult.isPreparingPurchase,
		press = ApiResult.press,
		releaseAfterUnmount = ApiResult.releaseAfterUnmount
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("GamePlayButton.Launcher", create).get
})