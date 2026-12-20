local AppThemeKeys = script:FindFirstAncestor("AppThemeKeys")
local Parent = AppThemeKeys.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

local function _()
	return {}
end

local function createState()
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(({}).syncedUserId)
	local Count = 0
	
	return {
		getSyncedUserId = Signal,
		setSyncedUserId = Signal2,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy)
			local t = {}
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), t (copy)
				Signal2(t.syncedUserId)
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

local function create(Host)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy)
	local State, State2 = createState()
	local Clear = ObserveIdentityFunction(Host.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy)
		Clear()
		State2()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("AppThemeKeys.AccountThemeSync", function(Host)
		-- upvalues: create (copy), AppThemeKeys (copy)
		local CreateResult = create(Host)
		local StartResult = require(AppThemeKeys.AccountThemeSyncDriver)({ host = Host, store = CreateResult }).start()
		local DisposeFunction = CreateResult.dispose
		
		function CreateResult.dispose()
			-- upvalues: StartResult (copy), DisposeFunction (copy)
			StartResult()
			DisposeFunction()
		end
		
		return CreateResult
	end).get
})