local AppThemeKeys = script:FindFirstAncestor("AppThemeKeys")
local Parent = AppThemeKeys.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local DrawnColorModeModule = require(AppThemeKeys.StoreExtensions.DrawnColorMode)

local function _()
	return { drawnChoice = "Dark" }
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(({ drawnChoice = "Dark" }).drawnChoice)
	local Count = 0
	
	return {
		getDrawnChoice = Signal,
		setDrawnChoice = Signal2,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy)
			local config = { drawnChoice = "Dark" }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy)
				Signal2(config.drawnChoice)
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

local ApiFunction = DrawnColorModeModule.api

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Keep (copy), State2 (copy)
		Keep()
		State2()
	end
	
	local ApiResult = ApiFunction(State, p1)
	local DisposeFunction = State.dispose
	
	function State.dispose()
		-- upvalues: ApiResult (copy), DisposeFunction (copy)
		ApiResult.stop()
		DisposeFunction()
	end
	
	return {
		getDrawnChoice = State.getDrawnChoice,
		setDrawnChoice = State.setDrawnChoice,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		chooseColorMode = ApiResult.chooseColorMode,
		getColorMode = ApiResult.getColorMode,
		stop = ApiResult.stop
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("AppThemeKeys.DrawnColorMode", create).get
})