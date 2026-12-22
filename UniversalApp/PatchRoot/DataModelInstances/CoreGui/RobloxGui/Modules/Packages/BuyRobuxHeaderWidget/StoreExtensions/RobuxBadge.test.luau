local BuyRobuxHeaderWidget = script:FindFirstAncestor("BuyRobuxHeaderWidget")
local Parent = BuyRobuxHeaderWidget.Parent
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function _()
	-- upvalues: BuyRobuxHeaderWidget (copy)
	return require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
end

local function setup(p1, VirtualItemRobuxBadgeAcknowledgeTime)
	-- upvalues: Callback (copy), EncodeJsonModule (copy)
	local CallbackResult = Callback()
	local config = { requests = 0, host = CallbackResult }
	CallbackResult.set.userId(1)
	CallbackResult.storageValues.VirtualItemRobuxBadgeAcknowledgeTime = VirtualItemRobuxBadgeAcknowledgeTime
	CallbackResult.respond(function()
		-- upvalues: config (copy), p1 (copy), CallbackResult (copy), EncodeJsonModule (upval)
		config.requests += 1
		local v1 = p1[CallbackResult.identity.userId(false)]
		
		return if v1 == nil then { ok = false, status = 500, body = "", headers = {} } else {
			ok = true,
			status = 200,
			body = EncodeJsonModule(v1),
			headers = {}
		}
	end)
	
	return config, p1
end

local _ = function(Active_virtual_item_start_time_seconds_utc)
	return {
		is_virtual_item_available = true,
		active_virtual_item_start_time_seconds_utc = Active_virtual_item_start_time_seconds_utc
	}
end

ItFunction("shows the dot when a virtual item is available and the device never acknowledged one", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	}).host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(true)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(true)
end)
ItFunction("shows the dot when the acknowledge time is older than the item's start", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	}, "99").host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(true)
end)
ItFunction("shows no dot when the acknowledge time is the item's start", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	}, "100").host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(false)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(true)
end)
ItFunction("shows no dot when no virtual item is available, and still marks the session fetched", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	setup({
		[1] = {
			is_virtual_item_available = false,
			active_virtual_item_start_time_seconds_utc = 100
		}
	}).host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(false)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(true)
end)
ItFunction("sends one request however many ViewModels load after a valid response", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	})
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	SetupResult.host.advance(0)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(1)
end)
ItFunction("changes nothing for a response missing a field, and the next load retries", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult, SetupResult2 = setup({ [1] = { is_virtual_item_available = true } })
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(false)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(false)
	SetupResult2[1] = {
		is_virtual_item_available = true,
		active_virtual_item_start_time_seconds_utc = 100
	}
	SetupResult.host.advance(600000)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(2)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(true)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(true)
end)
ItFunction("changes nothing for a failed request, and the next load retries", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult, SetupResult2 = setup({})
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(false)
	SetupResult2[1] = {
		is_virtual_item_available = true,
		active_virtual_item_start_time_seconds_utc = 100
	}
	SetupResult.host.advance(600000)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(true)
end)
ItFunction("does not count a load inside the failed fetch's backoff as a response, and the load after it retries", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult, SetupResult2 = setup({})
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(false)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(1)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(false)
	SetupResult2[1] = {
		is_virtual_item_available = true,
		active_virtual_item_start_time_seconds_utc = 100
	}
	SetupResult.host.advance(600000)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(2)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(true)
end)
ItFunction("reads the new user's badge after an account switch, and never keeps the old user's dot", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		},
		[2] = {
			is_virtual_item_available = false,
			active_virtual_item_start_time_seconds_utc = 50
		}
	})
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(true)
	SetupResult.host.set.userId(2)
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(false)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(true)
	ExpectFunction(SetupResult.requests).toBe(2)
end)
ItFunction("shows the new user's dot after a switch from a user with none", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({
		[1] = {
			is_virtual_item_available = false,
			active_virtual_item_start_time_seconds_utc = 50
		},
		[2] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	})
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(false)
	SetupResult.host.set.userId(2)
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(true)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(true)
end)
ItFunction("fetches nothing while signed out", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	})
	SetupResult.host.set.userId(nil)
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(false)
end)
ItFunction("fetches nothing when a ViewModel loads the badge while signed out", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	})
	SetupResult.host.set.userId(nil)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getHasFetched(false)).toBe(false)
end)
ItFunction("acknowledges a press: saves the current UTC seconds and hides the dot", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	})
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	SetupResult.host.setWallTimeMillis(1700000123456)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().acknowledge()
	ExpectFunction(SetupResult.host.storageValues.VirtualItemRobuxBadgeAcknowledgeTime).toBe("1700000123")
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(false)
end)
ItFunction("keeps the saved time when the item started before it, and still hides the dot", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local _500 = setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	}, "500")
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	_500.host.advance(0)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().load()
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().setShowBadge(true)
	_500.host.setWallTimeMillis(900000)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().acknowledge()
	ExpectFunction(_500.host.storageValues.VirtualItemRobuxBadgeAcknowledgeTime).toBe("500")
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(false)
end)
ItFunction("acknowledges nothing before a valid badge response", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({})
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	SetupResult.host.setWallTimeMillis(900000)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().acknowledge()
	ExpectFunction(SetupResult.host.storageValues.VirtualItemRobuxBadgeAcknowledgeTime).toBe(nil)
end)
ItFunction("acknowledges nothing when no virtual item is available", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({
		[1] = {
			is_virtual_item_available = false,
			active_virtual_item_start_time_seconds_utc = 50
		}
	})
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.advance(0)
	SetupResult.host.setWallTimeMillis(900000)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().acknowledge()
	ExpectFunction(SetupResult.host.storageValues.VirtualItemRobuxBadgeAcknowledgeTime).toBe(nil)
end)
ItFunction("drops a press made before the badge response lands, as lua-apps clears its click flag with no data", function()
	-- upvalues: setup (copy), BuyRobuxHeaderWidget (copy), ExpectFunction (copy)
	local SetupResult = setup({
		[1] = {
			is_virtual_item_available = true,
			active_virtual_item_start_time_seconds_utc = 100
		}
	})
	local _ = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	SetupResult.host.setWallTimeMillis(300000)
	require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().acknowledge()
	ExpectFunction(SetupResult.host.storageValues.VirtualItemRobuxBadgeAcknowledgeTime).toBe(nil)
	SetupResult.host.advance(0)
	ExpectFunction(require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge(false)).toBe(true)
end)