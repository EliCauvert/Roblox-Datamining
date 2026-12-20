local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local v1 = require(Parent.Dev.RealtimeDev.createFakeNotificationService)()
local Count = 0
local ConnectFunction = v1.RobloxEventReceived.Connect

function v1.RobloxEventReceived.Connect(p1, p2)
	-- upvalues: Count (ref), ConnectFunction (copy)
	Count += 1
	
	return ConnectFunction(p1, p2)
end

Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: v1 (copy), GetServiceFunction (copy)
	if p1 == "NotificationService" then
		return v1
	elseif p1 == "HttpService" then
		local HttpService = GetServiceFunction(game, "HttpService")
		
		return (setmetatable({
			RequestInternal = function(_, _)
				return {
					Start = function() end,
					Cancel = function() end
				}
			end
		}, {
			__index = function(_, p2)
				-- upvalues: HttpService (copy)
				local HttpServiceEntry = HttpService[p2]
				
				return if type(HttpServiceEntry) == "function" then function(_, ...)
					-- upvalues: HttpServiceEntry (copy), HttpService (upval)
					return HttpServiceEntry(HttpService, ...)
				end else HttpServiceEntry
			end
		}))
	else
		return GetServiceFunction(game, p1)
	end
end)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local RobloxCoreScriptsModule = require(Parent.RobloxCoreScripts.RobloxCoreScripts)
DescribeFunction("the in-experience app's friends", function()
	-- upvalues: AfterEachFunction (copy), SetRuntimeHostFunction (copy), ItFunction (copy), RobloxCoreScriptsModule (copy), Parent (copy), ExpectFunction (copy), Count (ref), CreateViewModelParentModule (copy), Jest (copy)
	AfterEachFunction(function()
		-- upvalues: SetRuntimeHostFunction (upval)
		SetRuntimeHostFunction(nil)
	end)
	ItFunction("starts the presence driver on a Charts tile's first read and gives it the in-game friends", function()
		-- upvalues: RobloxCoreScriptsModule (upval), Parent (upval), ExpectFunction (upval), Count (upval), CreateViewModelParentModule (upval), Jest (upval)
		local RobloxCoreScripts = RobloxCoreScriptsModule.createRobloxCoreScripts({
			registry = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot),
			pageStrings = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesStrings)
		})
		task.wait()
		ExpectFunction(Count).toBe(0)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local v2 = ViewModelParentModule.createChild(require(Parent.GameTile.Components.GameTile).definition, function()
			-- upvalues: Jest (upval)
			return {
				universeId = "1",
				placeId = "2",
				analyticsContext = {},
				sduiContext = {
					appPage = "Charts",
					dependencies = {
						logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
					}
				}
			}
		end)()
		ExpectFunction(v2.hasFriendInGame(false)).toBe(false)
		ExpectFunction(Count > 0).toBe(true)
		require(Parent.Friends.Generated.StateStores.FriendshipsStateStore).get().applyPresences({
			{
				userId = 1,
				userPresenceType = "InGame",
				universeId = "1"
			}
		}, {})
		ExpectFunction(v2.hasFriendInGame(false)).toBe(true)
		ViewModelParentModule2()
		RobloxCoreScripts.destroy()
	end)
end)