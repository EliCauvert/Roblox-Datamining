local MockSduiPage = script:FindFirstAncestor("MockSduiPage")
local Parent = MockSduiPage.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local GetHydrationSourceFunction = require(Parent.SduiBuilder.getContentSources).getHydrationSource
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local MockSduiPageFixturesModule = require(MockSduiPage.Data.Generated.MockSduiPageFixtures)
local ReactResult = require(MockSduiPage.MockSduiPage).react()
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function pageBody(p1, SandboxContent, HydrationData, Callback: (any) -> ())
	-- upvalues: HttpService (copy), MockSduiPageFixturesModule (copy)
	local Data = HttpService:JSONDecode(MockSduiPageFixturesModule[p1])
	local UiComponentSchema = Data.fallback.uiComponentSchema
	
	if Callback then
		Callback(UiComponentSchema)
	end
	return HttpService:JSONEncode({
		templates = {
			[Data.fallback.templateId] = {
				template = UiComponentSchema,
				robloxComponent = Data.robloxComponent
			}
		},
		pageEntries = {
			{
				pageEntry = { robloxComponent = Data.robloxComponent },
				inputData = { sandboxContent = SandboxContent }
			}
		},
		hydrationData = HydrationData
	})
end

local function renderPage(Fixtures)
	-- upvalues: CreateTestRobloxAppHostModule (copy), Flags (copy), Jest (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback1 (copy), MockSduiPage (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ flags = Flags, fixtures = Fixtures })
	local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Page = Callback1(require(MockSduiPage.MockSduiPage)).element(ReactResult)
		})
	})), Request
end

local function requestsTo(p1, Replaced)
	local List = {}
	
	for _, call in p1.mock.calls do
		local Url: string = call[1].url
		
		if string.gsub(string.gsub(Url, "^%a+://[^/]*", ""), "%?.*$", "") == Replaced then
			table.insert(List, Url)
		end
	end
	return List
end

DescribeFunction("MockSduiPageHydration", function()
	-- upvalues: ItFunction (copy), renderPage (copy), pageBody (copy), HttpService (copy), Callback (copy), ExpectFunction (copy), InstallAppSduiModule (copy), GetHydrationSourceFunction (copy), requestsTo (copy)
	ItFunction("SHOULD render HomeGameTile's hydrated universe name and rating and its fetched icon", function()
		-- upvalues: renderPage (upval), pageBody (upval), HttpService (upval), Callback (upval), ExpectFunction (upval), InstallAppSduiModule (upval), GetHydrationSourceFunction (upval), requestsTo (upval)
		local RenderPageResult, RenderPageResult2 = renderPage({
			["/mock-sdui-page/v1/page"] = {
				status = 200,
				body = pageBody("HomeGameTile", { universe_id = "4924922222" }, {
					universe = {
						["4924922222"] = {
							id = "4924922222",
							name = "Brookhaven",
							root_place_id = "4924922222",
							player_count = 12345,
							total_up_votes = 90,
							total_down_votes = 10
						}
					}
				})
			},
			["/v1/games/icons"] = {
				status = 200,
				body = HttpService:JSONEncode({
					data = {
						{
							state = "Completed",
							imageUrl = "rbxassetid://1818",
							targetId = tonumber("4924922222")
						}
					}
				})
			}
		})
		Callback(function()
			-- upvalues: ExpectFunction (upval), RenderPageResult (copy)
			ExpectFunction(RenderPageResult.queryByText("Brookhaven")).never.toBeNil()
		end)
		ExpectFunction(RenderPageResult.queryByText("Brookhaven")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("90%")).never.toBeNil()
		InstallAppSduiModule()
		local Universe = GetHydrationSourceFunction("universe")
		ExpectFunction((Universe.resolveField({ "universe", "rating_text_no_percent" }, "4924922222", false))).toBe("90")
		
		local function _()
			-- upvalues: Universe (copy)
			return (Universe.resolveField({ "universe", "icon" }, "4924922222", false))
		end
		
		Callback(function()
			-- upvalues: ExpectFunction (upval), Universe (copy)
			ExpectFunction((Universe.resolveField({ "universe", "icon" }, "4924922222", false))).toBe("rbxassetid://1818")
		end)
		ExpectFunction((Universe.resolveField({ "universe", "icon" }, "4924922222", false))).toBe("rbxassetid://1818")
		local Icons = requestsTo(RenderPageResult2, "/v1/games/icons")
		ExpectFunction(#Icons).toBe(1)
		ExpectFunction((string.find(Icons[1], "universeIds=4924922222", 1, true))).never.toBeNil()
		ExpectFunction(#requestsTo(RenderPageResult2, "/v1/games")).toBe(0)
	end)
	ItFunction("SHOULD render HomeMarketplaceItemTile's hydrated marketplace asset name and price", function()
		-- upvalues: renderPage (upval), pageBody (upval), ExpectFunction (upval)
		local RenderPageResult = renderPage({
			["/mock-sdui-page/v1/page"] = {
				status = 200,
				body = pageBody("HomeMarketplaceItemTile", { item_id = "607702162", item_type = "Asset" }, {
					marketplace_asset = {
						["607702162"] = {
							id = "607702162",
							name = "Red Baseball Cap",
							creator_name = "Roblox",
							asset_type = "Hat",
							price = 75
						}
					}
				})
			}
		})
		ExpectFunction(RenderPageResult.queryByText("Red Baseball Cap")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("75")).never.toBeNil()
	end)
	ItFunction("SHOULD fetch a clientFetch universe with no hydrated record in one batched request", function()
		-- upvalues: renderPage (upval), pageBody (upval), Callback (upval), ExpectFunction (upval), requestsTo (upval)
		local _, RenderPageResult2 = renderPage({
			["/mock-sdui-page/v1/page"] = {
				status = 200,
				body = pageBody("HomeGameTile", { universe_id = "4924922222" }, {}, function(p2)
					p2.gameTile.shared.data[1].clientFetch = true
				end)
			}
		})
		Callback(function()
			-- upvalues: ExpectFunction (upval), requestsTo (upval), RenderPageResult2 (copy)
			ExpectFunction(#requestsTo(RenderPageResult2, "/v1/games")).toBeGreaterThan(0)
		end)
		local Games = requestsTo(RenderPageResult2, "/v1/games")
		ExpectFunction(#Games).toBe(1)
		ExpectFunction((string.find(Games[1], "universeIds=4924922222", 1, true))).never.toBeNil()
	end)
end)