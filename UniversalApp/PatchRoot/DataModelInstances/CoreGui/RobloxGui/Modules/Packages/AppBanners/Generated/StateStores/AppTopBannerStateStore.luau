local AppBanners = script:FindFirstAncestor("AppBanners")
local Parent = AppBanners.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local AppTopBannerModule = require(AppBanners.StoreExtensions.AppTopBanner)

local function _()
	return { contentHeight = 0, expanded = false, type = "None" }
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local config = { contentHeight = 0, expanded = false, type = "None" }
	local Signal, Signal2 = SignalsModule.createSignal(config.contentHeight)
	local Signal1, Signal2_1 = SignalsModule.createSignal(config.expanded)
	local Signal3, Signal2_2 = SignalsModule.createSignal(config.onClick)
	local Signal4, Signal2_3 = SignalsModule.createSignal(config.type)
	local Count = 0
	
	return {
		getContentHeight = Signal,
		setContentHeight = Signal2,
		getExpanded = Signal1,
		setExpanded = Signal2_1,
		getOnClick = Signal3,
		setOnClick = Signal2_2,
		getType = Signal4,
		setType = Signal2_3,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), Signal2_3 (copy)
			local config = { contentHeight = 0, expanded = false, type = "None" }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy), Signal2_1 (upval), Signal2_2 (upval), Signal2_3 (upval)
				Signal2(config.contentHeight)
				Signal2_1(config.expanded)
				Signal2_2(config.onClick)
				Signal2_3(config.type)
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

local ApiFunction = AppTopBannerModule.api

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Clear = ObserveIdentityFunction(p1.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy)
		Clear()
		State2()
	end
	
	return {
		getContentHeight = State.getContentHeight,
		setContentHeight = State.setContentHeight,
		getExpanded = State.getExpanded,
		setExpanded = State.setExpanded,
		getOnClick = State.getOnClick,
		setOnClick = State.setOnClick,
		getType = State.getType,
		setType = State.setType,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		setAppTopBanner = ApiFunction(State, p1).setAppTopBanner
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("AppBanners.AppTopBanner", create).get
})