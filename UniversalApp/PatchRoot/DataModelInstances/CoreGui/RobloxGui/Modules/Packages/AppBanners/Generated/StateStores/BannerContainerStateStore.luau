local AppBanners = script:FindFirstAncestor("AppBanners")
local Parent = AppBanners.Parent
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local BannerContainerModule = require(AppBanners.StoreExtensions.BannerContainer)

local function _()
	return { kinds = {} }
end

local function createState()
	-- upvalues: CreateSignalMapModule (copy), SignalsExperimentalModule (copy)
	local SignalMapModule = CreateSignalMapModule(({ kinds = {} }).kinds)
	local Count = 0
	
	return {
		getKinds = SignalMapModule.get,
		kindsMap = SignalMapModule,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), SignalMapModule (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: SignalMapModule (upval)
				SignalMapModule.clear()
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

local ApiFunction = BannerContainerModule.api

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Keep (copy), State2 (copy)
		Keep()
		State2()
	end
	
	return {
		getKinds = State.getKinds,
		kindsMap = State.kindsMap,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		register = ApiFunction(State, p1).register
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("AppBanners.BannerContainer", create).get
})