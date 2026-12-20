local Parent = script:FindFirstAncestor("SduiPage").Parent
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiRetryPolicyFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiRetryPolicy
local CreateSduiEntryViewModelModule = require(Parent.SduiPage.createSduiEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local SduiPageLazyModule = require(Parent.SduiPage.View.React.SduiPageLazy)
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function _(): number
	-- upvalues: GetSduiRetryPolicyFunction (copy)
	return GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2
end

local function sentMissingRoots(p1)
	-- upvalues: SduiPageTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == SduiPageTelemetryModule.eventNames.Sdui_MissingRoot then
			local CounterHasCustomFields = assert(assert(value.data, "counter has data").customFields, "counter has customFields")
			table.insert(List, {
				CounterHasCustomFields.surface,
				CounterHasCustomFields.status,
				CounterHasCustomFields.inFlight == "true"
			})
		end
	end
	return List
end

DescribeFunction("SduiPage missing root", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), GetSduiLoggerFunction (copy), Callback1 (copy), TestFieldReadersModule (copy), CreateSduiEntryViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiPageLazyModule (copy), GetSduiRetryPolicyFunction (copy), ExpectFunction (copy), sentMissingRoots (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD send from the entry point when the page failed to load", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), GetSduiLoggerFunction (upval), Callback1 (upval), TestFieldReadersModule (upval), CreateSduiEntryViewModelModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), GetSduiRetryPolicyFunction (upval), ExpectFunction (upval), sentMissingRoots (upval)
		local CallbackResult = Callback()
		InstallTestEnvironmentModule({
			getDependencies = function()
				-- upvalues: GetSduiLoggerFunction (upval)
				return { logger = GetSduiLoggerFunction() }
			end
		})
		local Definition = {
			name = "MissingRootPage",
			route = "Games",
			title = "Missing Root Page",
			adapter = "sdui",
			data = {
				request = {
					name = "GetMissingRoot",
					method = "POST",
					base = "apis",
					path = "/missing-root/v1",
					bodyField = "message",
					encoding = "protobuf",
					responseEncoding = "json"
				}
			},
			sduiPage = {
				surfaceKey = "MissingRootSurface",
				proto = {
					package = "apppageplatform.home.home_page",
					response = "HomePageResponse"
				}
			}
		}
		local Page = {
			data = nil,
			hasBodyReplacement = false,
			viewModel = function(_)
				return {}
			end
		}
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: Definition (copy), Page (copy), TestFieldReadersModule (upval), CreateSduiEntryViewModelModule (upval)
					return CreateSduiEntryViewModelModule({
						definition = Definition,
						page = Page,
						fieldReaders = TestFieldReadersModule,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}).element(SduiPageLazyModule, { definition = Definition, page = Page })
		}))
		CallbackResult.advance(GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2)
		ExpectFunction((sentMissingRoots(CallbackResult))).toEqual({ { "MissingRootSurface", "Failed", false } })
	end)
end)