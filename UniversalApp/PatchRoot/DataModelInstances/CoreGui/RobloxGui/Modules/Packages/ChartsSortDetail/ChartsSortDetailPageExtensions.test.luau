local ChartsSortDetail = script:FindFirstAncestor("ChartsSortDetail")
local Parent = ChartsSortDetail.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local ChartsScopeFieldsModule = require(Parent.DiscoverySdui.Charts.chartsScopeFields)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ChartsSortDetailPageExtensionsModule = require(ChartsSortDetail.ChartsSortDetailPageExtensions)
local ChartsSortDetailDefinitionModule = require(ChartsSortDetail.Generated.ChartsSortDetailDefinition)
local GetChartsSortDetailPageKeyModule = require(ChartsSortDetail.getChartsSortDetailPageKey)
local GetChartsSortDetailRequest = ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsSortDetailRequest
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)
local v1 = nil

local function _()
	-- upvalues: v1 (ref), GetSduiClientPageScopeModule (copy), ChartsSortDetailDefinitionModule (copy)
	v1 = GetSduiClientPageScopeModule(ChartsSortDetailDefinitionModule.sduiPage.inheritedScopeKey)
end

local _ = function(p1, p2)
	-- upvalues: CreateSduiAdapterModule (copy), ChartsSortDetailDefinitionModule (copy), ChartsSortDetailPageExtensionsModule (copy), GetChartsSortDetailRequest (copy)
	return GetChartsSortDetailRequest.decode(CreateSduiAdapterModule(ChartsSortDetailDefinitionModule, ChartsSortDetailPageExtensionsModule, p1).encodeRequest(ChartsSortDetailDefinitionModule.data.request, nil, nil, p2).request.message:encode())
end

DescribeFunction("ChartsSortDetail data hooks", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ChartsSortDetailDefinitionModule (copy), ChartsSortDetailPageExtensionsModule (copy), GetChartsSortDetailPageKeyModule (copy), v1 (ref), GetSduiClientPageScopeModule (copy), ChartsScopeFieldsModule (copy), Callback (copy), CreateSduiAdapterModule (copy), GetChartsSortDetailRequest (copy), InstallTestEnvironmentModule (copy)
	ItFunction("SHOULD declare lua-apps' surface key and surface load time event, and key its timers by its page key", function()
		-- upvalues: ExpectFunction (upval), ChartsSortDetailDefinitionModule (upval), ChartsSortDetailPageExtensionsModule (upval)
		ExpectFunction(ChartsSortDetailDefinitionModule.sduiPage.surfaceKey).toBe("ChartsSortDetail")
		ExpectFunction(ChartsSortDetailDefinitionModule.surfaceLoadTime).toBe("ChartsSortDetail_SurfaceLoadTime")
		ExpectFunction(ChartsSortDetailPageExtensionsModule.dataKey({ sortId = "sort-a" })).toBe("ChartsSortDetail-sort-a")
	end)
	ItFunction("SHOULD key the page by the sort and the Charts page's filters, sorted by id", function()
		-- upvalues: ExpectFunction (upval), GetChartsSortDetailPageKeyModule (upval), v1 (upval), GetSduiClientPageScopeModule (upval), ChartsSortDetailDefinitionModule (upval), ChartsScopeFieldsModule (upval), ChartsSortDetailPageExtensionsModule (upval)
		ExpectFunction(GetChartsSortDetailPageKeyModule(nil, nil, nil)).toBe("ChartsSortDetail-Unknown")
		ExpectFunction(GetChartsSortDetailPageKeyModule("top", "b", {})).toBe("ChartsSortDetail-top-b")
		v1 = GetSduiClientPageScopeModule(ChartsSortDetailDefinitionModule.sduiPage.inheritedScopeKey)
		v1.set(ChartsScopeFieldsModule.FilterSelections, { device = "computer", ageGroup = "9_12" })
		ExpectFunction(ChartsSortDetailPageExtensionsModule.dataKey({ sortId = "top" })).toBe("ChartsSortDetail-top?ageGroup=9_12&device=computer")
	end)
	ItFunction("SHOULD read the Charts page's filters once per route entry, so its key stays the opening one", function()
		-- upvalues: Callback (upval), v1 (upval), GetSduiClientPageScopeModule (upval), ChartsSortDetailDefinitionModule (upval), ChartsScopeFieldsModule (upval), ChartsSortDetailPageExtensionsModule (upval), ExpectFunction (upval), CreateSduiAdapterModule (upval), GetChartsSortDetailRequest (upval)
		Callback({ viewport = Vector2.new(1200, 800) })
		v1 = GetSduiClientPageScopeModule(ChartsSortDetailDefinitionModule.sduiPage.inheritedScopeKey)
		v1.set(ChartsScopeFieldsModule.FilterSelections, { device = "computer" })
		local config = { sortId = "top" }
		local DataKeyResult = ChartsSortDetailPageExtensionsModule.dataKey(config)
		ExpectFunction(DataKeyResult).toBe("ChartsSortDetail-top?device=computer")
		GetSduiClientPageScopeModule(DataKeyResult).set(ChartsScopeFieldsModule.SafeGenre, "horror")
		v1.set(ChartsScopeFieldsModule.FilterSelections, { device = "phone" })
		ExpectFunction(ChartsSortDetailPageExtensionsModule.dataKey(config)).toBe(DataKeyResult)
		ExpectFunction(GetChartsSortDetailRequest.decode(CreateSduiAdapterModule(ChartsSortDetailDefinitionModule, ChartsSortDetailPageExtensionsModule, config).encodeRequest(ChartsSortDetailDefinitionModule.data.request, nil, nil, { refresh = true }).request.message:encode()).selected_genre).toBe("horror")
		ExpectFunction(ChartsSortDetailPageExtensionsModule.dataKey({ sortId = "top" })).toBe("ChartsSortDetail-top?device=phone")
	end)
	ItFunction("SHOULD send the sort, the send's Charts session and the inherited filters, and clear the sticky genre on a load", function()
		-- upvalues: Callback (upval), v1 (upval), GetSduiClientPageScopeModule (upval), ChartsSortDetailDefinitionModule (upval), ChartsScopeFieldsModule (upval), ChartsSortDetailPageExtensionsModule (upval), CreateSduiAdapterModule (upval), GetChartsSortDetailRequest (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(1200, 800) })
		v1 = GetSduiClientPageScopeModule(ChartsSortDetailDefinitionModule.sduiPage.inheritedScopeKey)
		v1.set(ChartsScopeFieldsModule.FilterSelections, {
			device = "computer",
			ageGroup = "9_12",
			audience = "teens",
			country = ""
		})
		local config = { sortId = "top" }
		local SduiClientPageScopeModule = GetSduiClientPageScopeModule((ChartsSortDetailPageExtensionsModule.dataKey(config)))
		SduiClientPageScopeModule.set(ChartsScopeFieldsModule.DesiredGenre, "horror")
		SduiClientPageScopeModule.set(ChartsScopeFieldsModule.SafeGenre, "roleplay")
		local DecodeResult = GetChartsSortDetailRequest.decode(CreateSduiAdapterModule(ChartsSortDetailDefinitionModule, ChartsSortDetailPageExtensionsModule, config).encodeRequest(ChartsSortDetailDefinitionModule.data.request, nil, nil, { refresh = true }).request.message:encode())
		ExpectFunction(DecodeResult.sort_id).toBe("top")
		ExpectFunction(DecodeResult.session_id).never.toBe("")
		ExpectFunction(DecodeResult.device).toBe("computer")
		ExpectFunction(DecodeResult.age_group).toBe("9_12")
		ExpectFunction(DecodeResult.audience).toBe("teens")
		ExpectFunction(DecodeResult.country).toBe("")
		ExpectFunction(DecodeResult.selected_genre).toBe("horror")
		ExpectFunction(DecodeResult.content_page_token).toBe("")
		SduiClientPageScopeModule.set(ChartsScopeFieldsModule.DesiredGenre, "roleplay")
		ExpectFunction(GetChartsSortDetailRequest.decode(CreateSduiAdapterModule(ChartsSortDetailDefinitionModule, ChartsSortDetailPageExtensionsModule, config).encodeRequest(ChartsSortDetailDefinitionModule.data.request, nil, nil, { refresh = true }).request.message:encode()).selected_genre).toBe("roleplay")
		ExpectFunction(GetChartsSortDetailRequest.decode(CreateSduiAdapterModule(ChartsSortDetailDefinitionModule, ChartsSortDetailPageExtensionsModule, config).encodeRequest(ChartsSortDetailDefinitionModule.data.request, nil, nil, { refresh = false }).request.message:encode()).selected_genre).toBe("")
		ExpectFunction(SduiClientPageScopeModule.get(ChartsScopeFieldsModule.DesiredGenre)).toBeNil()
		ExpectFunction(SduiClientPageScopeModule.get(ChartsScopeFieldsModule.SafeGenre)).toBeNil()
	end)
	ItFunction("SHOULD post the next page with the declared token and the page's fields", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), GetSduiClientPageScopeModule (upval), ChartsSortDetailPageExtensionsModule (upval), ChartsScopeFieldsModule (upval), CreateSduiAdapterModule (upval), ChartsSortDetailDefinitionModule (upval), GetChartsSortDetailRequest (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(1200, 800) })
		InstallTestEnvironmentModule()
		local config = { sortId = "top" }
		GetSduiClientPageScopeModule(ChartsSortDetailPageExtensionsModule.dataKey(config)).set(ChartsScopeFieldsModule.SafeGenre, "horror")
		local SduiAdapterModule = CreateSduiAdapterModule(ChartsSortDetailDefinitionModule, ChartsSortDetailPageExtensionsModule, config)
		local DecodeResult = GetChartsSortDetailRequest.decode(SduiAdapterModule.encodeRequest(ChartsSortDetailDefinitionModule.data.request, (assert(SduiAdapterModule.nextPage(SduiAdapterModule.apply({
			next_content_page_token = "token-2",
			page_entries = {
				{
					page_entry = { roblox_component = "Title", identifier = "" }
				}
			},
			templates = {
				page = {
					roblox_component = "Title",
					template = {
						kind = {
							type = "Synthetic",
							value = {
								shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
								props = {}
							}
						}
					}
				}
			}
		}, nil), {}), "the response carries a token"))).request.message:encode())
		ExpectFunction(DecodeResult.content_page_token).toBe("token-2")
		ExpectFunction(DecodeResult.sort_id).toBe("top")
		ExpectFunction(DecodeResult.selected_genre).toBe("horror")
		ExpectFunction(DecodeResult.cached_roblox_component_to_template_id).never.toBeNil()
		ExpectFunction(DecodeResult.client_capabilities).never.toBeNil()
	end)
end)