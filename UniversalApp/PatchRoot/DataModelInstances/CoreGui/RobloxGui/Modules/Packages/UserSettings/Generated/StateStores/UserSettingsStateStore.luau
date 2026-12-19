local UserSettings = script:FindFirstAncestor("UserSettings")
local Parent = UserSettings.Parent
local CreateQueryStoreModule = require(Parent.Data.createQueryStore)
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local UserSettingsRequestsModule = require(UserSettings.Generated.UserSettingsRequests)

local function _()
	return {}
end

local function createState(p1)
	-- upvalues: SignalsModule (copy), UserSettingsRequestsModule (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(({}).accountTheme)
	local Count = 0
	
	local function fetchRequest()
		-- upvalues: UserSettingsRequestsModule (upval), SignalsExperimentalModule (upval), Signal2 (copy)
		return {
			send = function()
				-- upvalues: UserSettingsRequestsModule (upval)
				return (UserSettingsRequestsModule.GetUserSettings())
			end,
			apply = function(p2)
				-- upvalues: SignalsExperimentalModule (upval), Signal2 (upval)
				SignalsExperimentalModule.batch(function()
					-- upvalues: Signal2 (upval), p2 (copy)
					Signal2(p2.accountTheme)
				end)
				
				return p2
			end
		}
	end
	
	return {
		getAccountTheme = Signal,
		setAccountTheme = Signal2,
		status = p1.status("fetch"),
		fetch = function()
			-- upvalues: p1 (copy), fetchRequest (copy)
			return p1.fetchIfNeeded("fetch", (fetchRequest())):andThen(function() end)
		end,
		refetch = function()
			-- upvalues: p1 (copy)
			p1.refetch("fetch")
		end,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy)
			local t = {}
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), t (copy)
				Signal2(t.accountTheme)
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
	-- upvalues: CreateQueryStoreModule (copy), createState (copy), ObserveIdentityFunction (copy)
	local QueryStoreModule = CreateQueryStoreModule(p1, {})
	local State, State2 = createState(QueryStoreModule)
	local Clear = ObserveIdentityFunction(p1.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy), QueryStoreModule (copy)
		Clear()
		State2()
		QueryStoreModule.dispose()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("UserSettings.UserSettings", create).get
})