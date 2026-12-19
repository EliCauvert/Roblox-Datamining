local Parent = script:FindFirstAncestor("ToastNotifications").Parent
local WithServiceFallbackModule = require(Parent.Dev.HostDev.withServiceFallback)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local GetFunction = require(Parent.AppShell.transientRequestsOf).get
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateApiModule = require(Parent.ToastNotifications.createApi)
local StartToastNotificationsModule = require(Parent.ToastNotifications.startToastNotifications)
local CreateFakeMessageBusModule = require(Parent.Dev.MessageBusDev.createFakeMessageBus)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local IOS = Enum.Platform.IOS
local v1 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), v1 (ref), WithServiceFallbackModule (copy), IOS (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: v1 (upval), WithServiceFallbackModule (upval), IOS (upval), GetServiceFunction (upval)
		return if p1 == "MessageBusService" then v1 elseif p1 == "UserInputService" then WithServiceFallbackModule({
			GetPlatform = function()
				-- upvalues: IOS (upval)
				return IOS
			end
		}, GetServiceFunction(game, "UserInputService")) else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), IOS (ref), v1 (ref)
	for _, value in List do
		value()
	end
	table.clear(List)
	IOS = Enum.Platform.IOS
	v1 = nil
end)
local Callback1 = nil

local function setup(p1)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), GetFunction (copy), CreateFakeMessageBusModule (copy), v1 (ref), Callback1 (ref), StartToastNotificationsModule (copy), List (copy)
	local CallbackResult = Callback({
		createTransientRequests = CreateTransientRequestsModule,
		shouldStartInExperience = if p1 then p1.shouldStartInExperience else nil
	})
	
	if p1 and p1.isSignedOut then
		CallbackResult.set.userId(nil)
	end
	local GetResult = GetFunction(CallbackResult)
	local FakeMessageBusModule = CreateFakeMessageBusModule()
	v1 = FakeMessageBusModule
	
	if p1 and p1.isDisplayPublishedBeforeStart then
		FakeMessageBusModule:Publish("ToastNotifications.displayToastNotification", Callback1())
	end
	local StartToastNotificationsModuleResult = StartToastNotificationsModule(CallbackResult, if p1 then p1.api else nil)
	table.insert(List, StartToastNotificationsModuleResult)
	
	local function advance(p2)
		-- upvalues: FakeMessageBusModule (copy), CallbackResult (copy)
		FakeMessageBusModule.flush()
		CallbackResult.advance(p2)
		FakeMessageBusModule.flush()
	end
	
	FakeMessageBusModule.flush()
	CallbackResult.advance(0)
	FakeMessageBusModule.flush()
	
	return {
		host = CallbackResult,
		requests = GetResult,
		bus = FakeMessageBusModule,
		stop = StartToastNotificationsModuleResult,
		advance = advance
	}
end

Callback1 = function(p1)
	return {
		deliverTimestamp = 1684188569014,
		notificationReceivedTimestampMs = 1684188569000,
		content = {
			id = "notification-1",
			notificationType = "PromptUserToRequest",
			priority = 1,
			minVersion = 1,
			currentState = p1 or "initial",
			clientEventsPayload = {
				sender_userid = "2",
				place_id = "1818",
				trigger = "test",
				is_launch_data_provided = "false"
			},
			states = {
				initial = {
					name = "initial",
					layoutKey = "default",
					timeOnScreenMs = 6000,
					visualItems = {
						{
							thumbnail = {
								id = "2",
								idType = "userThumbnail",
								visualItemType = "thumbnail"
							}
						},
						{
							textBody = {
								eventName = "bodyTapped",
								visualItemType = "textBody",
								title = { text = "A title" },
								label = { text = "A label" },
								actions = { { actionType = "updateState", nextState = "accepted" } }
							}
						},
						{
							button = {
								buttonStyle = "Growth",
								eventName = "acceptClicked",
								visualItemType = "button",
								label = { text = "Accept" },
								actions = { { actionType = "updateState", nextState = "accepted" } }
							}
						},
						{
							button = {
								buttonStyle = "Secondary",
								visualItemType = "button",
								label = { text = "Not now" },
								actions = { { actionType = "dismiss" } }
							}
						}
					}
				},
				accepted = {
					name = "accepted",
					layoutKey = "default",
					timeOnScreenMs = 3000,
					visualItems = {
						{
							textBody = {
								visualItemType = "textBody",
								title = { text = "Accepted" },
								label = { text = "Request sent" }
							}
						}
					}
				}
			}
		}
	}
end

local function _(p1, p2)
	-- upvalues: Callback1 (ref)
	p1.bus:Publish("ToastNotifications.displayToastNotification", Callback1(p2))
	p1.advance(1)
end

local function current(p1)
	return p1.requests.currentNotification(false)
end

local function toastEvents(p1)
	-- upvalues: ExpectFunction (copy)
	local List = {}
	
	for _, value in p1.host.recorded.telemetry do
		if value.method == "LogEvent" and value.config.eventName == "toastNotificationClientEvent" then
			ExpectFunction(value.config.backends).toEqual({ "EventIngest" })
			local ToastEventHasData = assert(value.data, "toast event has data")
			ExpectFunction(ToastEventHasData.eventContext).toBe("ToastNotification")
			ExpectFunction(ToastEventHasData.legacyOverrideTargetForEventIngest).toBe("mobile")
			table.insert(List, {
				name = "toastNotificationClientEvent",
				fields = assert(ToastEventHasData.customFields, "toast event has customFields")
			})
		end
	end
	return List
end

local function actionTypes(p2)
	-- upvalues: toastEvents (copy)
	local ActionTypes = {}
	
	for _, value in toastEvents(p2) do
		table.insert(ActionTypes, value.fields.action_type)
	end
	return ActionTypes
end

local function golden(Action_type, Time_to_action_timestamp)
	-- upvalues: GetServiceFunction (copy)
	return {
		name = "toastNotificationClientEvent",
		fields = {
			delivery_channel = "Toast",
			notification_type = "PromptUserToRequest",
			notification_id = "notification-1",
			recipient_userid = 1,
			client_destination = "InApp",
			deliver_timestamp = 1684188569014,
			snoozed = false,
			sender_userid = "2",
			place_id = "1818",
			trigger = "test",
			is_launch_data_provided = "false",
			action_type = Action_type,
			time_to_action_timestamp = Time_to_action_timestamp,
			playSessionId = GetServiceFunction(game, "RbxAnalyticsService"):GetPlaySessionId()
		}
	}
end

DescribeFunction("init", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), IOS (ref)
	ItFunction("publishes initializeToastNotifications with the app and dual channels, userId and platform target", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		ExpectFunction(setup().bus.publishedTo("ToastNotifications.initializeToastNotifications")).toEqual({
			{
				userId = "1",
				platform = "mobile",
				channels = {
					"toast-in-app-notifications",
					"toast-in-app-and-experience-notifications"
				}
			}
		})
	end)
	ItFunction("publishes nothing while signed out, and initializes once a user signs in", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ isSignedOut = true })
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.initializeToastNotifications")).toEqual({})
		SetupResult.host.set.identity(3, "signedIn")
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.initializeToastNotifications")[1].userId).toBe("3")
	end)
	ItFunction("subscribes the desktop channel only on Windows/macOS/UWP (exception)", function()
		-- upvalues: IOS (upval), setup (upval), ExpectFunction (upval)
		for _, value in {
			{
				shouldSubscribeDesktopChannel = true,
				target = "client",
				platform = Enum.Platform.Windows
			},
			{
				shouldSubscribeDesktopChannel = true,
				target = "client",
				platform = Enum.Platform.OSX
			},
			{
				shouldSubscribeDesktopChannel = true,
				target = "mobile",
				platform = Enum.Platform.UWP
			},
			{
				shouldSubscribeDesktopChannel = false,
				target = "mobile",
				platform = Enum.Platform.IOS
			},
			{
				shouldSubscribeDesktopChannel = false,
				target = "mobile",
				platform = Enum.Platform.Android
			},
			{
				shouldSubscribeDesktopChannel = false,
				target = "console",
				platform = Enum.Platform.XBoxOne
			},
			{
				shouldSubscribeDesktopChannel = false,
				target = "console",
				platform = Enum.Platform.PS4
			},
			{
				shouldSubscribeDesktopChannel = false,
				target = "unknownLuaEnum.Platform.None",
				platform = Enum.Platform.None
			}
		} do
			IOS = value.platform
			local SetupResult = setup()
			local ToastNotificationsInitializeToastNotification = SetupResult.bus.publishedTo("ToastNotifications.initializeToastNotifications")[1]
			local Channels = {
				"toast-in-app-notifications",
				"toast-in-app-and-experience-notifications"
			}
			
			if value.shouldSubscribeDesktopChannel then
				table.insert(Channels, "toast-in-app-and-experience-desktop-notifications")
			end
			ExpectFunction({
				platform = value.platform,
				channels = ToastNotificationsInitializeToastNotification.channels,
				target = ToastNotificationsInitializeToastNotification.platform
			}).toEqual({
				platform = value.platform,
				channels = Channels,
				target = value.target
			})
			SetupResult.stop()
		end
	end)
end)
DescribeFunction("display", function()
	-- upvalues: ItFunction (copy), setup (copy), Callback1 (ref), ExpectFunction (copy), toastEvents (copy), golden (copy), current (copy)
	ItFunction("maps the current state to a Notification and logs displayed", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), toastEvents (upval), golden (upval)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		local CurrentNotificationResult = SetupResult.requests.currentNotification(false)
		ExpectFunction(CurrentNotificationResult).never.toBeNil()
		ExpectFunction(CurrentNotificationResult.title).toBe("A title")
		ExpectFunction(CurrentNotificationResult.text).toBe("A label")
		ExpectFunction(CurrentNotificationResult.duration).toBe(6000)
		local Actions = CurrentNotificationResult.actions
		ExpectFunction(#Actions).toBe(2)
		ExpectFunction({ Actions[1].text, Actions[1].variant }).toEqual({ "Accept", "Growth" })
		ExpectFunction({ Actions[2].text, Actions[2].variant }).toEqual({ "Not now", "Secondary" })
		ExpectFunction((toastEvents(SetupResult))).toEqual({ (golden("displayed", 0)) })
	end)
	ItFunction("updates a known id in place and logs update", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), toastEvents (upval), golden (upval)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		local CurrentNotificationResult = SetupResult.requests.currentNotification(false)
		SetupResult.advance(1)
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1("accepted"))
		SetupResult.advance(0)
		local CurrentNotificationResult1 = SetupResult.requests.currentNotification(false)
		ExpectFunction(CurrentNotificationResult1.sequenceNumber).toBe(CurrentNotificationResult.sequenceNumber)
		ExpectFunction(CurrentNotificationResult1.title).toBe("Accepted")
		ExpectFunction(CurrentNotificationResult1.text).toBe("Request sent")
		ExpectFunction(CurrentNotificationResult1.duration).toBe(3000)
		ExpectFunction((toastEvents(SetupResult))).toEqual({ golden("displayed", 0), (golden("update", 0)) })
	end)
	ItFunction("ignores display messages after stop", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval)
		local SetupResult = setup()
		SetupResult.stop()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		ExpectFunction(current(SetupResult)).toBeNil()
	end)
end)
DescribeFunction("stop with a display in flight", function()
	-- upvalues: ItFunction (copy), setup (copy), Callback1 (ref), ExpectFunction (copy), current (copy)
	ItFunction("does not show a display delivered after stop (lua-apps unmounts on join, W:901-910)", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval)
		local SetupResult = setup()
		SetupResult.bus:Publish(SetupResult.bus:GetMessageId("ToastNotifications", "displayToastNotification"), Callback1())
		SetupResult.stop()
		SetupResult.advance(1)
		ExpectFunction(current(SetupResult)).toBeNil()
	end)
end)
DescribeFunction("toasts that have not been on screen yet", function()
	-- upvalues: ItFunction (copy), CreateApiModule (copy), setup (copy), Callback1 (ref), ExpectFunction (copy), actionTypes (copy)
	ItFunction("SHOULD swap a queued toast's request without logging update or reporting shown", function()
		-- upvalues: CreateApiModule (upval), setup (upval), Callback1 (upval), ExpectFunction (upval), actionTypes (upval)
		local ApiModule = CreateApiModule()
		local List = {}
		ApiModule.onShown("PromptUserToRequest", function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end)
		local SetupResult = setup({ api = ApiModule })
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1())
		SetupResult.advance(0)
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1("accepted"))
		SetupResult.advance(0)
		ExpectFunction((actionTypes(SetupResult))).toEqual({})
		ExpectFunction(List).toEqual({})
		SetupResult.advance(1)
		ExpectFunction((actionTypes(SetupResult))).toEqual({ "displayed" })
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].isUpdate).toBe(false)
		ExpectFunction(SetupResult.requests.currentNotification(false).title).toBe("Accepted")
	end)
end)
DescribeFunction("a message with its type only at the top level", function()
	-- upvalues: ItFunction (copy), CreateApiModule (copy), setup (copy), Callback1 (ref), ExpectFunction (copy), toastEvents (copy)
	ItFunction("SHOULD give user actions and analytics the top-level notificationType", function()
		-- upvalues: CreateApiModule (upval), setup (upval), Callback1 (upval), ExpectFunction (upval), toastEvents (upval)
		local ApiModule = CreateApiModule()
		local List = {}
		ApiModule.onUserAction("PromptUserToRequest", function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end)
		local SetupResult = setup({ api = ApiModule })
		local CallbackResult = Callback1()
		CallbackResult.notificationType = "PromptUserToRequest"
		CallbackResult.content.notificationType = nil
		CallbackResult.content.states.initial.visualItems[3].button.actionEventParams = "{}"
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", CallbackResult)
		SetupResult.advance(1)
		SetupResult.requests.currentNotification(false).actions[1].onActivated()
		SetupResult.advance(0)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(toastEvents(SetupResult)[1].fields.notification_type).toBe("PromptUserToRequest")
	end)
end)
DescribeFunction("started while in an experience", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), Callback1 (ref), current (copy)
	ItFunction("SHOULD listen only after the experience is left", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Callback1 (upval), current (upval)
		local SetupResult = setup({ shouldStartInExperience = true })
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.initializeToastNotifications")).toEqual({})
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		ExpectFunction(current(SetupResult)).toBeNil()
		SetupResult.host.emit("experienceLeave")
		SetupResult.advance(0)
		ExpectFunction(#SetupResult.bus.publishedTo("ToastNotifications.initializeToastNotifications")).toBe(1)
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		ExpectFunction(SetupResult.requests.currentNotification(false).title).toBe("A title")
	end)
end)
DescribeFunction("messages delivered after stop", function()
	-- upvalues: ItFunction (copy), CreateApiModule (copy), setup (copy), Callback1 (ref), ExpectFunction (copy)
	ItFunction("SHOULD NOT tell handlers about a dismiss or timer message published before stop", function()
		-- upvalues: CreateApiModule (upval), setup (upval), Callback1 (upval), ExpectFunction (upval)
		local ApiModule = CreateApiModule()
		local List = {}
		local List1 = {}
		ApiModule.onDismiss("PromptUserToRequest", function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end)
		ApiModule.onTimerElapsed("PromptUserToRequest", function(p3)
			-- upvalues: List1 (copy)
			table.insert(List1, p3)
		end)
		local SetupResult = setup({ api = ApiModule })
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.bus:Publish("ToastNotifications.dismissToastNotification", { notificationId = "notification-1" })
		SetupResult.bus:Publish("ToastNotifications.userActionOnToastNotification", {
			notificationType = "PromptUserToRequest",
			userActionType = "timerElapsed",
			notificationId = "notification-1"
		})
		SetupResult.stop()
		SetupResult.advance(0)
		ExpectFunction(List).toEqual({})
		ExpectFunction(List1).toEqual({})
	end)
end)
DescribeFunction("the received message", function()
	-- upvalues: ItFunction (copy), CreateApiModule (copy), setup (copy), Callback1 (ref), ExpectFunction (copy)
	ItFunction("SHOULD carry the message's deliverTimestamp", function()
		-- upvalues: CreateApiModule (upval), setup (upval), Callback1 (upval), ExpectFunction (upval)
		local ApiModule = CreateApiModule()
		local List = {}
		ApiModule.onReceive("PromptUserToRequest", function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end)
		local SetupResult = setup({ api = ApiModule })
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		ExpectFunction(List[1].deliverTimestamp).toBe(1684188569014)
	end)
end)
DescribeFunction("actions", function()
	-- upvalues: ItFunction (copy), setup (copy), Callback1 (ref), ExpectFunction (copy), current (copy), actionTypes (copy), toastEvents (copy), golden (copy)
	ItFunction("a dismiss action publishes dismissToastNotification, hides it and logs nothing", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval), actionTypes (upval)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.requests.currentNotification(false).actions[2].onActivated()
		SetupResult.advance(0)
		ExpectFunction(current(SetupResult)).toBeNil()
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({ { notificationId = "notification-1" } })
		ExpectFunction((actionTypes(SetupResult))).toEqual({ "displayed" })
	end)
	ItFunction("an updateState action publishes updateToastNotificationState and logs the button's eventName", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval), toastEvents (upval), golden (upval)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.advance(1)
		SetupResult.requests.currentNotification(false).actions[1].onActivated()
		SetupResult.advance(0)
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.updateToastNotificationState")).toEqual({
			{
				notificationId = "notification-1",
				stateName = "accepted"
			}
		})
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({})
		ExpectFunction(current(SetupResult)).never.toBeNil()
		ExpectFunction((toastEvents(SetupResult))).toEqual({ golden("displayed", 0), (golden("acceptClicked", 1000)) })
	end)
	ItFunction("a body tap logs its eventName and runs its actions", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), actionTypes (upval)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		local OnActivatedFunction: () -> () = SetupResult.requests.currentNotification(false).onActivated
		ExpectFunction(OnActivatedFunction).never.toBeNil()
		OnActivatedFunction()
		SetupResult.advance(0)
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.updateToastNotificationState")).toEqual({
			{
				notificationId = "notification-1",
				stateName = "accepted"
			}
		})
		ExpectFunction((actionTypes(SetupResult))).toEqual({ "displayed", "bodyTapped" })
	end)
end)
DescribeFunction("close, expiry and hover", function()
	-- upvalues: ItFunction (copy), setup (copy), Callback1 (ref), ExpectFunction (copy), current (copy), toastEvents (copy), golden (copy)
	local function sessionCalls(p3)
		local List = {}
		
		for _, call in p3.host.calls do
			if call.hostInterface == "session" then
				table.insert(List, { call.method, table.unpack(call.arguments) })
			end
		end
		return List
	end
	
	ItFunction("close or swipe logs dismissed and publishes dismissToastNotification", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval), toastEvents (upval), golden (upval), sessionCalls (copy)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.advance(3)
		SetupResult.requests.dismissCurrentNotification("user")
		SetupResult.advance(0)
		ExpectFunction(current(SetupResult)).toBeNil()
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({ { notificationId = "notification-1" } })
		ExpectFunction((toastEvents(SetupResult))).toEqual({ golden("displayed", 0), (golden("dismissed", 3000)) })
		ExpectFunction((sessionCalls(SetupResult))).toEqual({
			{
				"setSession",
				"level1",
				"toastNotification",
				"toastNotification"
			},
			{ "removeSession", "toastNotification" }
		})
	end)
	ItFunction("publishes dismissToastNotification on expiry and logs ignored", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval), toastEvents (upval), golden (upval), sessionCalls (copy)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.advance(6.9)
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({})
		SetupResult.advance(0.1)
		ExpectFunction(current(SetupResult)).toBeNil()
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({ { notificationId = "notification-1" } })
		ExpectFunction((toastEvents(SetupResult))).toEqual({ golden("displayed", 0), (golden("ignored", 7000)) })
		ExpectFunction(sessionCalls(SetupResult)[2]).toEqual({ "removeSession", "toastNotification" })
	end)
	ItFunction("hover logs hoverOver and publishes nothing", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), toastEvents (upval), golden (upval)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.advance(2)
		SetupResult.requests.currentNotification(false).onHover()
		SetupResult.advance(0)
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({})
		ExpectFunction((toastEvents(SetupResult))).toEqual({ golden("displayed", 0), (golden("hoverOver", 2000)) })
	end)
end)
DescribeFunction("sticky subscription", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("replays a display message published before toast notifications started", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ isDisplayPublishedBeforeStart = true })
		SetupResult.advance(1)
		ExpectFunction(SetupResult.requests.currentNotification(false).title).toBe("A title")
	end)
end)
DescribeFunction("experience", function()
	-- upvalues: ItFunction (copy), setup (copy), Callback1 (ref), ExpectFunction (copy), current (copy), actionTypes (copy), CreateApiModule (copy)
	ItFunction("join hides the Notification with nothing published or logged and stops listening", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval), actionTypes (upval)
		local SetupResult = setup()
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.host.emit("experienceJoin")
		SetupResult.advance(0)
		ExpectFunction(current(SetupResult)).toBeNil()
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({})
		ExpectFunction((actionTypes(SetupResult))).toEqual({ "displayed" })
		local CallbackResult = Callback1()
		CallbackResult.content.id = "notification-2"
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", CallbackResult)
		SetupResult.advance(1)
		ExpectFunction(current(SetupResult)).toBeNil()
	end)
	ItFunction("an account switch hides the shown toast silently and forgets its type", function()
		-- upvalues: CreateApiModule (upval), setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval), actionTypes (upval)
		local ApiModule = CreateApiModule()
		local List = {}
		ApiModule.onDismiss("PromptUserToRequest", function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end)
		local SetupResult = setup({ api = ApiModule })
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.host.set.identity(3, "signedIn")
		SetupResult.advance(0)
		ExpectFunction(current(SetupResult)).toBeNil()
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({})
		ExpectFunction((actionTypes(SetupResult))).toEqual({ "displayed" })
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.initializeToastNotifications")[2].userId).toBe("3")
		SetupResult.bus:Publish("ToastNotifications.dismissToastNotification", { notificationId = "notification-1" })
		SetupResult.advance(0)
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("leave starts again: init is published again and new display messages show", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.host.emit("experienceJoin")
		SetupResult.advance(0)
		SetupResult.host.emit("experienceLeave")
		SetupResult.advance(0)
		ExpectFunction(#SetupResult.bus.publishedTo("ToastNotifications.initializeToastNotifications")).toBe(2)
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		ExpectFunction(SetupResult.requests.currentNotification(false).title).toBe("A title")
	end)
end)
DescribeFunction("the toast API", function()
	-- upvalues: ItFunction (copy), CreateApiModule (copy), setup (copy), Callback1 (ref), ExpectFunction (copy), current (copy), actionTypes (copy)
	ItFunction("tells a type's handlers about its toast: received, shown, updated, and a tap on an item with actionEventParams", function()
		-- upvalues: CreateApiModule (upval), setup (upval), Callback1 (upval), ExpectFunction (upval)
		local ApiModule = CreateApiModule()
		local List = {}
		local List1 = {}
		local List2 = {}
		ApiModule.onReceive("PromptUserToRequest", function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end)
		ApiModule.onReceive("OtherType", function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end)
		ApiModule.onShown("PromptUserToRequest", function(p3)
			-- upvalues: List1 (copy)
			table.insert(List1, p3)
		end)
		ApiModule.onUserAction("PromptUserToRequest", function(p3)
			-- upvalues: List2 (copy)
			table.insert(List2, p3)
		end)
		local SetupResult = setup({ api = ApiModule })
		local CallbackResult = Callback1()
		CallbackResult.notificationId = "notification-1"
		CallbackResult.lifecycleData = "{\"a\":1}"
		CallbackResult.content.states.initial.visualItems[3].button.actionEventParams = "{\"experienceInviteId\":\"i\"}"
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", CallbackResult)
		SetupResult.advance(1)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].lifecycleData).toBe("{\"a\":1}")
		ExpectFunction(List[1].notificationId).toBe("notification-1")
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(List1[1].isUpdate).toBe(false)
		ExpectFunction(List1[1].currentState).toBe("initial")
		ExpectFunction(List1[1].firstButtonParameters).toBe("{\"experienceInviteId\":\"i\"}")
		SetupResult.requests.currentNotification(false).actions[1].onActivated()
		SetupResult.advance(0)
		ExpectFunction(#List2).toBe(1)
		ExpectFunction(List2[1].notificationId).toBe("notification-1")
		ExpectFunction(List2[1].eventName).toBe("acceptClicked")
		ExpectFunction(List2[1].parameters).toBe("{\"experienceInviteId\":\"i\"}")
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1("accepted"))
		SetupResult.advance(0)
		ExpectFunction(#List1).toBe(2)
		ExpectFunction(List1[2].isUpdate).toBe(true)
	end)
	ItFunction("tells a type's dismiss handlers about a dismiss message for its toast, and its timer handlers about a timerElapsed message", function()
		-- upvalues: CreateApiModule (upval), setup (upval), Callback1 (upval), ExpectFunction (upval)
		local ApiModule = CreateApiModule()
		local List = {}
		local List1 = {}
		ApiModule.onDismiss("PromptUserToRequest", function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end)
		ApiModule.onTimerElapsed("PromptUserToRequest", function(p3)
			-- upvalues: List1 (copy)
			table.insert(List1, p3)
		end)
		local SetupResult = setup({ api = ApiModule })
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		SetupResult.bus:Publish("ToastNotifications.dismissToastNotification", { notificationId = "unknown" })
		SetupResult.bus:Publish("ToastNotifications.dismissToastNotification", { notificationId = "notification-1" })
		SetupResult.bus:Publish("ToastNotifications.userActionOnToastNotification", {
			notificationType = "PromptUserToRequest",
			userActionType = "timerElapsed",
			notificationId = "notification-1",
			parameters = "{}"
		})
		SetupResult.bus:Publish("ToastNotifications.userActionOnToastNotification", {
			notificationType = "PromptUserToRequest",
			userActionType = "click"
		})
		SetupResult.advance(0)
		ExpectFunction(List).toEqual({ "notification-1" })
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(List1[1].notificationId).toBe("notification-1")
	end)
	ItFunction("updateState publishes updateToastNotificationState; dismiss closes the toast and publishes dismissToastNotification", function()
		-- upvalues: CreateApiModule (upval), setup (upval), Callback1 (upval), ExpectFunction (upval), current (upval), actionTypes (upval)
		local ApiModule = CreateApiModule()
		local SetupResult = setup({ api = ApiModule })
		SetupResult.bus:Publish("ToastNotifications.displayToastNotification", Callback1(nil))
		SetupResult.advance(1)
		ApiModule.updateState("notification-1", "waiting")
		ApiModule.dismiss("notification-1")
		SetupResult.advance(0)
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.updateToastNotificationState")).toEqual({
			{ notificationId = "notification-1", stateName = "waiting" }
		})
		ExpectFunction(SetupResult.bus.publishedTo("ToastNotifications.dismissToastNotification")).toEqual({ { notificationId = "notification-1" } })
		ExpectFunction(current(SetupResult)).toBeNil()
		ExpectFunction((actionTypes(SetupResult))).toEqual({ "displayed" })
	end)
end)