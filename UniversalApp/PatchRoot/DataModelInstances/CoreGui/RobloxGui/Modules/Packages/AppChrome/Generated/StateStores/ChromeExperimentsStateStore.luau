local Parent = script:FindFirstAncestor("AppChrome").Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

local function _()
	return {
		isContainedEnabled = false,
		isContentUnderInsetsEnabled = false,
		isFloatingBarEnabled = false,
		isLongNavNamesEnabled = false,
		isNavBarAvailable = true,
		isRailExpandEnabled = false
	}
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local config = {
		isContainedEnabled = false,
		isContentUnderInsetsEnabled = false,
		isFloatingBarEnabled = false,
		isLongNavNamesEnabled = false,
		isNavBarAvailable = true,
		isRailExpandEnabled = false
	}
	local Signal, Signal2 = SignalsModule.createSignal(config.isContainedEnabled)
	local Signal1, Signal2_1 = SignalsModule.createSignal(config.isContentUnderInsetsEnabled)
	local Signal3, Signal2_2 = SignalsModule.createSignal(config.isFloatingBarEnabled)
	local Signal4, Signal2_3 = SignalsModule.createSignal(config.isLongNavNamesEnabled)
	local Signal5, Signal2_4 = SignalsModule.createSignal(config.isNavBarAvailable)
	local Signal6, Signal2_5 = SignalsModule.createSignal(config.isRailExpandEnabled)
	local Signal7, Signal2_6 = SignalsModule.createSignal(config.scrollAwayOverride)
	local Count = 0
	
	return {
		getIsContainedEnabled = Signal,
		setIsContainedEnabled = Signal2,
		getIsContentUnderInsetsEnabled = Signal1,
		setIsContentUnderInsetsEnabled = Signal2_1,
		getIsFloatingBarEnabled = Signal3,
		setIsFloatingBarEnabled = Signal2_2,
		getIsLongNavNamesEnabled = Signal4,
		setIsLongNavNamesEnabled = Signal2_3,
		getIsNavBarAvailable = Signal5,
		setIsNavBarAvailable = Signal2_4,
		getIsRailExpandEnabled = Signal6,
		setIsRailExpandEnabled = Signal2_5,
		getScrollAwayOverride = Signal7,
		setScrollAwayOverride = Signal2_6,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), Signal2_3 (copy), Signal2_4 (copy), Signal2_5 (copy), Signal2_6 (copy)
			local config = {
				isContainedEnabled = false,
				isContentUnderInsetsEnabled = false,
				isFloatingBarEnabled = false,
				isLongNavNamesEnabled = false,
				isNavBarAvailable = true,
				isRailExpandEnabled = false
			}
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy), Signal2_1 (upval), Signal2_2 (upval), Signal2_3 (upval), Signal2_4 (upval), Signal2_5 (upval), Signal2_6 (upval)
				Signal2(config.isContainedEnabled)
				Signal2_1(config.isContentUnderInsetsEnabled)
				Signal2_2(config.isFloatingBarEnabled)
				Signal2_3(config.isLongNavNamesEnabled)
				Signal2_4(config.isNavBarAvailable)
				Signal2_5(config.isRailExpandEnabled)
				Signal2_6(config.scrollAwayOverride)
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
	get = HostScopedModule("AppChrome.ChromeExperiments", create).get
})