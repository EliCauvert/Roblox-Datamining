local MockBundledSduiPage = script:FindFirstAncestor("MockBundledSduiPage")
local Parent = MockBundledSduiPage.Parent
local Route = require(MockBundledSduiPage.Generated.MockBundledSduiPageDefinition).route
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local config = { id = "en-us" }

local function toTemplateLocale(Text: string): string
	return (string.gsub(string.lower(Text), "-", "_"))
end

Jest.mock(Parent.SduiBuilder.templateLocale, function()
	-- upvalues: toTemplateLocale (copy), config (copy)
	return table.freeze({
		FALLBACK = "en_us",
		toTemplateLocale = toTemplateLocale,
		currentLocaleId = function()
			-- upvalues: config (upval)
			return config.id
		end,
		current = function(): string
			-- upvalues: config (upval)
			return (string.gsub(string.lower(config.id), "-", "_"))
		end
	})
end)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local HttpService = game:GetService("HttpService")
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local SduiTemplateBundleModule = require(Parent.SduiBuilder.sduiTemplateBundle)
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local ReactResult = require(MockBundledSduiPage.MockBundledSduiPage).react()
local UiComponentSchema = ServiceContractsProtoModule.apppageplatform.shared.ui_component_schema
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), config (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	config.id = "en-us"
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function bodyJson(List)
	local Items = {}
	
	for _, value in List do
		local config = { component_type = 202 }
		
		if value.capability then
			config.is_component_filtered = {
				conditional = {
					options = {
						{
							literal = false,
							condition = {
								comparison = {
									bool_value = true,
									op = "OP_E",
									field = `capability.{value.capability}`
								}
							}
						},
						{ literal = true }
					}
				}
			}
		end
		table.insert(Items, {
			inline_component = {
				text = {
					shared = config,
					props = {
						text = if value.mapKey then {
							translation = {
								namespace = "Feature.Bundled",
								key = value.mapKey,
								map_key = value.mapKey
							}
						} else { literal = value.text }
					}
				}
			}
		})
	end
	return {
		view = {
			shared = { component_type = 203 },
			props = { children = { item_list = { items = Items } } }
		}
	}
end

local function pageResponse(LocalizedLiterals)
	-- upvalues: HttpService (copy)
	return HttpService:JSONEncode({
		pageEntries = { { pageEntry = { robloxComponent = "MockBundledBody" } } },
		localizedLiterals = LocalizedLiterals
	})
end

local function bundledBody(p1)
	-- upvalues: UiComponentSchema (copy), bodyJson (copy)
	return {
		compression = "none",
		body = buffer.tostring(UiComponentSchema.UiComponentSchema.jsonDecode((bodyJson(p1))):encode())
	}
end

local function bundleOf(p1, p2, p3)
	-- upvalues: Route (copy), bundledBody (copy)
	return {
		bundleId = "test-bundle",
		mappings = { [Route] = { MockBundledBody = "bundled-body-v1" } },
		templates = {
			["bundled-body-v1"] = function()
				-- upvalues: p3 (copy), bundledBody (upval), p1 (copy)
				return if p3 and p3.isBodyBroken then { body = "\n\127truncated", compression = "none" } else bundledBody(p1)
			end
		},
		literals = function()
			-- upvalues: p2 (copy)
			return p2 or {}
		end
	}
end

local function renderPage(p1, p2, LocalizedLiterals, p3)
	-- upvalues: CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), pageResponse (copy), Jest (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), SduiTemplateBundleModule (copy), bundleOf (copy), Callback (copy), MockBundledSduiPage (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = {
			["/mock-bundled-sdui-page/v1/page"] = { status = 200, body = pageResponse(LocalizedLiterals) }
		}
	})
	local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	SduiTemplateBundleModule.set((bundleOf(p1, p2, p3)))
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Page = Callback(require(MockBundledSduiPage.MockBundledSduiPage)).element(ReactResult)
		})
	})), Request
end

local function _(p1, p2)
	-- upvalues: ReactTestingLibraryModule (copy), GetSduiTemplateStoreModule (copy), TemplateLocaleModule (copy)
	ReactTestingLibraryModule.act(function()
		-- upvalues: GetSduiTemplateStoreModule (upval), TemplateLocaleModule (upval), p1 (copy), p2 (copy)
		GetSduiTemplateStoreModule().applyLive({
			surfaceKey = "OtherSurface",
			isCompleteMapping = false,
			locale = TemplateLocaleModule.current(),
			literals = { [p1] = p2 }
		})
	end)
end

DescribeFunction("MockBundledSduiPage", function()
	-- upvalues: ItFunction (copy), Jest (copy), GetSduiLoggerFunction (copy), renderPage (copy), ExpectFunction (copy), ServiceContractsProtoModule (copy), SduiErrorsModule (copy), ReactTestingLibraryModule (copy), GetSduiTemplateStoreModule (copy), Route (copy), TemplateLocaleModule (copy), UiComponentSchema (copy), bodyJson (copy)
	ItFunction("SHOULD render the bundled template the response omits, and advertise it", function()
		-- upvalues: Jest (upval), GetSduiLoggerFunction (upval), renderPage (upval), ExpectFunction (upval), ServiceContractsProtoModule (upval), SduiErrorsModule (upval)
		local ReportError = Jest.spyOn(GetSduiLoggerFunction(), "reportError")
		local RenderPageResult, RenderPageResult2 = renderPage({ { text = "From the bundle" } })
		ExpectFunction(RenderPageResult.queryByText("From the bundle")).never.toBeNil()
		ExpectFunction(#RenderPageResult2.mock.calls).toBe(1)
		local Body = RenderPageResult2.mock.calls[1][1].body
		ExpectFunction(ServiceContractsProtoModule.apppageplatform.home.home_page.HomePageRequest.decode(if typeof(Body) == "string" then buffer.fromstring(Body) else Body).cached_roblox_component_to_template_id).toEqual({ MockBundledBody = "bundled-body-v1" })
		
		for _, call in ReportError.mock.calls do
			ExpectFunction(call[1]).never.toBe(SduiErrorsModule.SduiErrorType.MissingCachedTemplate)
		end
	end)
	ItFunction("SHOULD replace the shown bundled template at once when a live one differs, sending nothing", function()
		-- upvalues: renderPage (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), GetSduiTemplateStoreModule (upval), Route (upval), TemplateLocaleModule (upval), UiComponentSchema (upval), bodyJson (upval)
		local RenderPageResult, RenderPageResult2 = renderPage({ { text = "From the bundle" } })
		ExpectFunction(RenderPageResult.queryByText("From the bundle")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: GetSduiTemplateStoreModule (upval), Route (upval), TemplateLocaleModule (upval), UiComponentSchema (upval), bodyJson (upval)
			GetSduiTemplateStoreModule().applyLive({
				isCompleteMapping = true,
				surfaceKey = Route,
				locale = TemplateLocaleModule.current(),
				templates = {
					["live-body-v2"] = UiComponentSchema.UiComponentSchema.jsonDecode((bodyJson({ { text = "Live" } })))
				},
				mapping = { MockBundledBody = "live-body-v2" }
			})
		end)
		ExpectFunction(RenderPageResult.queryByText("Live")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("From the bundle")).toBeNil()
		ExpectFunction(#RenderPageResult2.mock.calls).toBe(1)
	end)
	ItFunction("SHOULD keep an item hidden when the client lacks the capability its condition names", function()
		-- upvalues: renderPage (upval), ExpectFunction (upval)
		local RenderPageResult = renderPage({
			{ text = "Always" },
			{
				text = "Supported",
				capability = "CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS"
			},
			{
				text = "Unsupported",
				capability = "CAPABILITY_NOT_IN_THIS_CLIENT"
			}
		})
		ExpectFunction(RenderPageResult.queryByText("Always")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("Supported")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("Unsupported")).toBeNil()
	end)
	ItFunction("SHOULD show a bundled literal for a translation, and a page response's literal for a key the pin lacked", function()
		-- upvalues: renderPage (upval), ExpectFunction (upval)
		local RenderPageResult = renderPage({ { mapKey = "pinned" }, { mapKey = "unpinned" } }, { pinned = "Pinned text" }, { unpinned = "From the page response" })
		ExpectFunction(RenderPageResult.queryByText("Pinned text")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("From the page response")).never.toBeNil()
	end)
	ItFunction("SHOULD replace a shown bundled literal at once when live text differs, sending nothing", function()
		-- upvalues: renderPage (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), GetSduiTemplateStoreModule (upval), TemplateLocaleModule (upval)
		local RenderPageResult, RenderPageResult2 = renderPage({ { mapKey = "pinned" } }, { pinned = "Pinned text" })
		ExpectFunction(RenderPageResult.queryByText("Pinned text")).never.toBeNil()
		local v1 = "pinned"
		local v2 = "Live text"
		ReactTestingLibraryModule.act(function()
			-- upvalues: GetSduiTemplateStoreModule (upval), TemplateLocaleModule (upval), v1 (copy), v2 (copy)
			GetSduiTemplateStoreModule().applyLive({
				surfaceKey = "OtherSurface",
				isCompleteMapping = false,
				locale = TemplateLocaleModule.current(),
				literals = { [v1] = v2 }
			})
		end)
		ExpectFunction(RenderPageResult.queryByText("Live text")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("Pinned text")).toBeNil()
		ExpectFunction(#RenderPageResult2.mock.calls).toBe(1)
	end)
	ItFunction("SHOULD report a bundled body that does not decode once, and show none of its content", function()
		-- upvalues: GetSduiLoggerFunction (upval), SduiErrorsModule (upval), renderPage (upval), ExpectFunction (upval)
		local SduiLogger = GetSduiLoggerFunction()
		local ReportErrorFunction = SduiLogger.reportError
		local Count = 0
		
		function SduiLogger.reportError(FailedToAddTemplates, p1, p2)
			-- upvalues: SduiErrorsModule (upval), Count (ref), ReportErrorFunction (copy)
			if FailedToAddTemplates == SduiErrorsModule.SduiErrorType.FailedToAddTemplates then
				Count += 1
			end
			ReportErrorFunction(FailedToAddTemplates, p1, p2)
		end
		
		SduiLogger.reportError = ReportErrorFunction
		ExpectFunction(renderPage({ { text = "From the bundle" } }, nil, nil, { isBodyBroken = true }).queryByText("From the bundle")).toBeNil()
		ExpectFunction(Count).toBe(1)
	end)
end)