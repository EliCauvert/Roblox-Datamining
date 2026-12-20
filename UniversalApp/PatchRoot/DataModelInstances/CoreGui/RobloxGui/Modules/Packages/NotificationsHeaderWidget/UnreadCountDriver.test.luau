local NotificationsHeaderWidget = script:FindFirstAncestor("NotificationsHeaderWidget")
local Parent = NotificationsHeaderWidget.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeNotificationServiceModule = require(Parent.Dev.RealtimeDev.createFakeNotificationService)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local v1 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), v1 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: v1 (upval), GetServiceFunction (upval)
		return if p1 == "NotificationService" then v1 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function countResponse(UnreadNotifications)
	-- upvalues: EncodeJsonModule (copy)
	return {
		ok = true,
		status = 200,
		body = EncodeJsonModule({
			statusMessage = "",
			unreadNotifications = UnreadNotifications
		}),
		headers = {}
	}
end

local function unreadCount()
	-- upvalues: NotificationsHeaderWidget (copy)
	return require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
end

local function _(p1, p2, p3)
	-- upvalues: v1 (ref), EncodeJsonModule (copy)
	v1.fire(p1, EncodeJsonModule(p2), p3)
end

local function setup(p1)
	-- upvalues: Callback (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), countResponse (copy)
	local CallbackResult = Callback()
	v1 = CreateFakeNotificationServiceModule()
	local config = { requests = 0, userId = 1, host = CallbackResult }
	CallbackResult.set.userId(1)
	CallbackResult.respond(function()
		-- upvalues: config (copy), countResponse (upval), p1 (copy), CallbackResult (copy)
		config.requests += 1
		
		return (countResponse(p1[CallbackResult.identity.userId(false)] or 0))
	end)
	
	return config, p1
end

ItFunction("loads the signed-in user's count when the store is first read, and not before", function()
	-- upvalues: setup (copy), ExpectFunction (copy), NotificationsHeaderWidget (copy), unreadCount (copy)
	local SetupResult = setup({ [1] = 7 })
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(0)
	local _ = require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(1)
	ExpectFunction(unreadCount()).toBe(7)
end)
ItFunction("shows the new user's count after an account switch", function()
	-- upvalues: setup (copy), NotificationsHeaderWidget (copy), ExpectFunction (copy), unreadCount (copy)
	local SetupResult = setup({ [1] = 7, [2] = 3 })
	local _ = require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
	SetupResult.host.advance(0)
	ExpectFunction(unreadCount()).toBe(7)
	SetupResult.host.set.userId(2)
	SetupResult.host.advance(0)
	ExpectFunction(unreadCount()).toBe(3)
end)
ItFunction("fetches nothing while signed out", function()
	-- upvalues: setup (copy), NotificationsHeaderWidget (copy), ExpectFunction (copy), unreadCount (copy)
	local SetupResult = setup({ [1] = 7 })
	SetupResult.host.set.userId(nil)
	local _ = require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(0)
	ExpectFunction(unreadCount()).toBe(0)
end)
ItFunction("sets the count from a NotificationIcon badge event and ignores another detail type", function()
	-- upvalues: setup (copy), NotificationsHeaderWidget (copy), v1 (ref), EncodeJsonModule (copy), ExpectFunction (copy), unreadCount (copy)
	local _ = require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
	setup({ [1] = 7 }).host.advance(0)
	v1.fire("UpdateNotificationBadge", EncodeJsonModule({ badgeString = "12" }), "NotificationIcon")
	ExpectFunction(unreadCount()).toBe(12)
	v1.fire("UpdateNotificationBadge", EncodeJsonModule({ badgeString = "40" }), "Other")
	ExpectFunction(unreadCount()).toBe(12)
	v1.fire("UpdateNotificationBadge", EncodeJsonModule({ badgeString = "not a number" }), "NotificationIcon")
	ExpectFunction(unreadCount()).toBe(0)
end)
ItFunction("sets 0 when the stream reports its notifications read, and reads the count again on any other stream event", function()
	-- upvalues: setup (copy), NotificationsHeaderWidget (copy), v1 (ref), EncodeJsonModule (copy), ExpectFunction (copy), unreadCount (copy)
	local SetupResult, SetupResult2 = setup({ [1] = 7 })
	local _ = require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
	SetupResult.host.advance(0)
	v1.fire("NotificationStream", EncodeJsonModule({}), "NotificationsRead")
	ExpectFunction(unreadCount()).toBe(0)
	ExpectFunction(SetupResult.requests).toBe(1)
	SetupResult2[1] = 9
	v1.fire("NotificationStream", EncodeJsonModule({}), "NewNotification")
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(2)
	ExpectFunction(unreadCount()).toBe(9)
end)
ItFunction("reads the count again when a reconnect reports missed stream events", function()
	-- upvalues: setup (copy), NotificationsHeaderWidget (copy), v1 (ref), EncodeJsonModule (copy), ExpectFunction (copy), unreadCount (copy)
	local SetupResult, SetupResult2 = setup({ [1] = 7 })
	local _ = require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
	SetupResult.host.advance(0)
	SetupResult2[1] = 11
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Connected, "5", EncodeJsonModule({ NotificationStream = 5 }))
	SetupResult.host.advance(0)
	ExpectFunction(unreadCount()).toBe(11)
end)
ItFunction("reads the count again when the app resumes after a pause, and not on a reconnect alone", function()
	-- upvalues: setup (copy), NotificationsHeaderWidget (copy), ExpectFunction (copy), v1 (ref), unreadCount (copy)
	local SetupResult, SetupResult2 = setup({ [1] = 7 })
	local _ = require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(1)
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Disconnected)
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Connected)
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(1)
	SetupResult2[1] = 4
	SetupResult.host.hide()
	SetupResult.host.show()
	SetupResult.host.advance(0)
	ExpectFunction(SetupResult.requests).toBe(2)
	ExpectFunction(unreadCount()).toBe(4)
end)
ItFunction("keeps the shown count when a fetch fails", function()
	-- upvalues: setup (copy), NotificationsHeaderWidget (copy), ExpectFunction (copy), unreadCount (copy), v1 (ref), EncodeJsonModule (copy)
	local SetupResult = setup({ [1] = 7 })
	local _ = require(NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount(false)
	SetupResult.host.advance(0)
	ExpectFunction(unreadCount()).toBe(7)
	SetupResult.host.respond(function()
		return { ok = false, status = 500, body = "", headers = {} }
	end)
	v1.fire("NotificationStream", EncodeJsonModule({}), "NewNotification")
	SetupResult.host.advance(0)
	ExpectFunction(unreadCount()).toBe(7)
end)