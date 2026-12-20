local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ProcessClientHintsModule = require(Parent.SduiPage.processClientHints)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local InstallAppSduiModule = require(AppSdui.installAppSdui)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function tile(Universe_id)
	return { kind = { value = { universe_id = Universe_id } } }
end

ItFunction("SHOULD send one batched game-icon request for the carousels that ask for prewarm_icon", function()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), InstallAppSduiModule (copy), ProcessClientHintsModule (copy), tile (copy), ExpectFunction (copy)
	local CallbackResult = Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	CallbackResult.set.userId(1)
	InstallAppSduiModule()
	local List = {}
	CallbackResult.respond(function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1.url)
		
		return {
			ok = true,
			status = 200,
			body = "{\"data\":[]}",
			headers = {}
		}
	end)
	local config = {
		Feed = { kind = { value = {} } },
		GameCarousel = {
			kind = {
				value = {
					shared = { data = { client_hints = { "prewarm_icon" } } }
				}
			}
		},
		WideRow = { kind = { value = {} } }
	}
	ProcessClientHintsModule({
		pageEntries = {
			{
				robloxComponentType = "Feed",
				componentInputData = {
					rows = {
						{
							roblox_component = "GameCarousel",
							items = { tile("11"), (tile("12")) }
						},
						{ roblox_component = "WideRow", items = { (tile("99")) } },
						{
							roblox_component = "GameCarousel",
							items = { tile("12"), (tile("13")) }
						}
					}
				}
			}
		},
		getTemplateForRobloxComponent = function(p1)
			-- upvalues: config (copy)
			return config[p1]
		end,
		getKnownTemplates = function()
			-- upvalues: config (copy)
			return { config.Feed, config.GameCarousel, config.WideRow }
		end
	})
	CallbackResult.advance(0)
	ExpectFunction(#List).toBe(1)
	
	for _, value in { "11", "12", "13" } do
		ExpectFunction((string.find(List[1], value, 1, true))).never.toBeNil()
	end
	ExpectFunction((string.find(List[1], "99", 1, true))).toBeNil()
end)