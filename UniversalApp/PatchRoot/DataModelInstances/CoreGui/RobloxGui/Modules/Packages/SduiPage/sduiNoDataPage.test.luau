local Parent = script:FindFirstAncestor("SduiPage").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnModule = require(Parent.Dev.PlatformFlagsDev.allOn)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local SduiTemplateBundleModule = require(Parent.SduiBuilder.sduiTemplateBundle)
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local UiComponentSchema = require(Parent.ServiceContractsProto).apppageplatform.shared.ui_component_schema
local Callback = FakeRuntimeHostsModule(AfterEach)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function textSchema(Literal)
	-- upvalues: UiComponentSchema (copy)
	return UiComponentSchema.UiComponentSchema.jsonDecode({
		text = {
			shared = { component_type = 202 },
			props = { text = { literal = Literal } }
		}
	})
end

local function installHost(p1)
	-- upvalues: Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), Jest (copy), GetSduiLoggerFunction (copy), textSchema (copy), SduiTemplateBundleModule (copy)
	local CallbackResult = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
	InstallTestEnvironmentModule()
	local MockImplementationResult = Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
	local List = {}
	
	function CallbackResult.transport.request(p2, _)
		-- upvalues: List (copy)
		table.insert(List, p2)
		
		return function() end
	end
	
	local Debug = textSchema("Debug")
	SduiTemplateBundleModule.set({
		bundleId = "test-bundle",
		mappings = { NoData = if p1 then { NoDataBody = "root-v1" } else {} },
		templates = {
			["root-v1"] = function()
				-- upvalues: Debug (copy)
				return {
					compression = "none",
					body = buffer.tostring(Debug:encode())
				}
			end
		},
		literals = function()
			return {}
		end
	})
	
	return List, MockImplementationResult
end

local function noDataPage(List)
	-- upvalues: ExpectFunction (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy)
	local Frozen = table.freeze({
		name = "NoDataPage",
		route = "NoDataPage",
		adapter = "sdui",
		sduiPage = {
			surfaceKey = "NoData",
			enableTemplateCache = true,
			clientCapabilities = true,
			noData = true,
			proto = {
				package = "apppageplatform.templates.template_api_messages",
				request = "GetTemplatesRequest",
				response = "GetTemplatesResponse"
			}
		}
	})
	
	return CreatePageFunction({
		definition = Frozen,
		adapter = CreateSduiAdapterModule(Frozen, {
			buildEntry = function(Callback, _)
				-- upvalues: ExpectFunction (upval)
				ExpectFunction(Callback(false)).toBeNil()
				
				return {
					robloxComponentType = "NoDataBody",
					componentInputData = {}
				}
			end,
			onEntryFailed = function(p1, _)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		}, {})
	})
end

local function _(p1)
	local Config = p1.data(false).entries.NoData.config
	local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
	
	return if Text then Text.data else Config.props.text
end

DescribeFunction("an SDUI page with no data of its own and no template source", function()
	-- upvalues: ItFunction (copy), installHost (copy), noDataPage (copy), ExpectFunction (copy), UiComponentSchema (copy), textSchema (copy), GetSduiTemplateStoreModule (copy), TemplateLocaleModule (copy), CountNodesModule (copy)
	ItFunction("SHOULD show the entry built from the bundled template at once, and send nothing on load, pull or retry", function()
		-- upvalues: installHost (upval), noDataPage (upval), ExpectFunction (upval)
		local InstallHostResult = installHost(true)
		local t = {}
		local NoDataPageResult = noDataPage(t)
		ExpectFunction(NoDataPageResult.uiStatus(false)).toBe("Resolved")
		local Config = NoDataPageResult.data(false).entries.NoData.config
		local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text then Text.data else Config.props.text).toBe("Debug")
		NoDataPageResult.load("mount")
		NoDataPageResult.refresh({ cause = "pull" })
		NoDataPageResult.refresh({ cause = "retry" })
		ExpectFunction(NoDataPageResult.uiStatus(false)).toBe("Resolved")
		local Config1 = NoDataPageResult.data(false).entries.NoData.config
		local Text1 = if getmetatable(Config1) == nil then nil else Config1:read("text", false)
		ExpectFunction(if Text1 then Text1.data else Config1.props.text).toBe("Debug")
		ExpectFunction(#InstallHostResult).toBe(0)
		ExpectFunction(t).toEqual({})
	end)
	ItFunction("SHOULD rebuild from a live change of its template, sending nothing", function()
		-- upvalues: installHost (upval), noDataPage (upval), ExpectFunction (upval), UiComponentSchema (upval), textSchema (upval), GetSduiTemplateStoreModule (upval), TemplateLocaleModule (upval)
		local InstallHostResult = installHost(true)
		local NoDataPageResult = noDataPage({})
		local Config = NoDataPageResult.data(false).entries.NoData.config
		local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text then Text.data else Config.props.text).toBe("Debug")
		GetSduiTemplateStoreModule().applyLive({
			surfaceKey = "NoData",
			isCompleteMapping = true,
			locale = TemplateLocaleModule.current(),
			templates = {
				["root-v2"] = UiComponentSchema.UiComponentSchema.decode(textSchema("Debug v2"):encode())
			},
			mapping = { NoDataBody = "root-v2" }
		})
		ExpectFunction(NoDataPageResult.uiStatus(false)).toBe("Resolved")
		local Config1 = NoDataPageResult.data(false).entries.NoData.config
		local Text1 = if getmetatable(Config1) == nil then nil else Config1:read("text", false)
		ExpectFunction(if Text1 then Text1.data else Config1.props.text).toBe("Debug v2")
		ExpectFunction(#InstallHostResult).toBe(0)
	end)
	ItFunction("SHOULD show the error state, report it and reach onEntryFailed when the template is missing, sending nothing", function()
		-- upvalues: installHost (upval), noDataPage (upval), ExpectFunction (upval)
		local InstallHostResult, InstallHostResult2 = installHost(false)
		local t = {}
		local NoDataPageResult = noDataPage(t)
		ExpectFunction(NoDataPageResult.uiStatus(false)).toBe("Error")
		ExpectFunction(NoDataPageResult.data(false)).toBeNil()
		ExpectFunction(InstallHostResult2).toHaveBeenCalled()
		ExpectFunction(t).toEqual({ "templates" })
		NoDataPageResult.refresh({ cause = "retry" })
		ExpectFunction(NoDataPageResult.uiStatus(false)).toBe("Error")
		ExpectFunction(t).toEqual({ "templates", "templates" })
		ExpectFunction(#InstallHostResult).toBe(0)
	end)
	ItFunction("SHOULD cost exactly its counted nodes to create and to pull", function()
		-- upvalues: installHost (upval), CountNodesModule (upval), noDataPage (upval), ExpectFunction (upval)
		installHost(true)
		local v1 = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v1 (ref), noDataPage (upval)
			v1 = noDataPage({})
		end)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: v1 (ref)
			v1.refresh({ cause = "pull" })
		end)
		ExpectFunction(CountNodesModuleResult).toEqual({ signals = 12, computeds = 0, effects = 3 })
		ExpectFunction(CountNodesModuleResult1).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
end)