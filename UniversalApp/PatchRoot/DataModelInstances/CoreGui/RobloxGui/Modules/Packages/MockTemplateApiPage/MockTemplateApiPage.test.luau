local MockTemplateApiPage = script:FindFirstAncestor("MockTemplateApiPage")
local Parent = MockTemplateApiPage.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnModule = require(Parent.Dev.PlatformFlagsDev.allOn)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local HttpService = game:GetService("HttpService")
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local MockTemplateApiPageDefinitionModule = require(MockTemplateApiPage.Generated.MockTemplateApiPageDefinition)
local MockTemplateApiPagePageExtensionsModule = require(MockTemplateApiPage.MockTemplateApiPagePageExtensions)
local MockTemplateApiPageFixturesModule = require(MockTemplateApiPage.Data.Generated.MockTemplateApiPageFixtures)
local Path = MockTemplateApiPageDefinitionModule.data.request.path
local Path1 = MockTemplateApiPageDefinitionModule.sduiPage.dataRequest.data.request.path
local Callback = FakeRuntimeHostsModule(AfterEach)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function _(p1)
	local List = {}
	
	function p1.transport.request(Request, Callback)
		-- upvalues: List (copy)
		table.insert(List, {
			request = Request,
			complete = function(Body)
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 200, body = Body, headers = {} })
			end
		})
		
		return function() end
	end
	
	return List
end

local function sendTo(List, Pattern)
	for _, value in List do
		if string.find(value.request.url, Pattern, 1, true) then
			return value
		end
	end
	error(`no send to {Pattern}`)
end

local function templatesBytes()
	-- upvalues: ServiceContractsProtoModule (copy), HttpService (copy), MockTemplateApiPageFixturesModule (copy)
	return buffer.fromstring(buffer.tostring(ServiceContractsProtoModule.apppageplatform.templates.template_api_messages.GetTemplatesResponse.jsonDecode(HttpService:JSONDecode(MockTemplateApiPageFixturesModule.response)):encode()))
end

local function newPage()
	-- upvalues: CreatePageFunction (copy), MockTemplateApiPageDefinitionModule (copy), CreateSduiAdapterModule (copy), MockTemplateApiPagePageExtensionsModule (copy)
	return CreatePageFunction({
		definition = MockTemplateApiPageDefinitionModule,
		adapter = CreateSduiAdapterModule(MockTemplateApiPageDefinitionModule, MockTemplateApiPagePageExtensionsModule, {})
	})
end

DescribeFunction("MockTemplateApiPage", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), Jest (copy), GetSduiLoggerFunction (copy), newPage (copy), ExpectFunction (copy), sendTo (copy), Path (copy), Path1 (copy), templatesBytes (copy), MockTemplateApiPageFixturesModule (copy), HttpService (copy)
	ItFunction("SHOULD send both requests at once and build its feed of sorts once both are in", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), Jest (upval), GetSduiLoggerFunction (upval), newPage (upval), ExpectFunction (upval), sendTo (upval), Path (upval), Path1 (upval), templatesBytes (upval), MockTemplateApiPageFixturesModule (upval), HttpService (upval)
		local CallbackResult = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
		local List = {}
		
		function CallbackResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end
			})
			
			return function() end
		end
		
		local Page = newPage()
		Page.load()
		ExpectFunction(#List).toBe(2)
		local SendToResult = sendTo(List, Path)
		local SendToResult1 = sendTo(List, Path1)
		ExpectFunction(SendToResult.request.method).toBe("POST")
		ExpectFunction(SendToResult1.request.method).toBe("GET")
		SendToResult.complete(templatesBytes())
		ExpectFunction(Page.uiStatus(false)).toBe("Loading")
		ExpectFunction(Page.data(false)).toBeNil()
		SendToResult1.complete(buffer.fromstring(MockTemplateApiPageFixturesModule.sortsMetadata))
		ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
		local DataResult = Page.data(false)
		local MockTemplateApiPageMockTemplateApiFeed = DataResult.entries.MockTemplateApiPage_mock_template_api_feed
		ExpectFunction(MockTemplateApiPageMockTemplateApiFeed).never.toBeNil()
		ExpectFunction(MockTemplateApiPageMockTemplateApiFeed.config).never.toBeNil()
		ExpectFunction(MockTemplateApiPageMockTemplateApiFeed.config.componentType).toBe("VerticalFeed")
		local SortMetadata = HttpService:JSONDecode(MockTemplateApiPageFixturesModule.sortsMetadata).sortMetadata
		local GetResult = DataResult.inputData.MockTemplateApiPage_mock_template_api_feed.get(false)
		ExpectFunction(#SortMetadata > 1).toBe(true)
		ExpectFunction(#GetResult.entry_order).toBe(#SortMetadata)
		
		for i, value in SortMetadata do
			ExpectFunction(GetResult.entry_order[i]).toBe(value.sortId)
			local Entry = GetResult.entry_map[value.sortId]
			ExpectFunction(Entry.roblox_component).toBe("SelectorOption")
			ExpectFunction(Entry.display_name).toBe(value.sortDisplayName)
			ExpectFunction(Entry.id).toBe(value.sortId)
		end
		Page.refresh({ cause = "pull" })
		ExpectFunction(#List).toBe(4)
		local list = { List[3], List[4] }
		ExpectFunction(sendTo(list, Path)).never.toBeNil()
		ExpectFunction(sendTo(list, Path1)).never.toBeNil()
	end)
end)