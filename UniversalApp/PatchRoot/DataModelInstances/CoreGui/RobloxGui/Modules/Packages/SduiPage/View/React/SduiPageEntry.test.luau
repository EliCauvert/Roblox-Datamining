local Parent = script:FindFirstAncestor("SduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateSduiEntryViewModelModule = require(Parent.SduiPage.createSduiEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local SduiPageLazyModule = require(Parent.SduiPage.View.React.SduiPageLazy)
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local SignalsModule = require(Parent.Signals)
local CreateMountedKeysModule = require(Parent.PageRuntime.createMountedKeys)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local GetSduiListAdapterModule = require(Parent.SduiPage.List.getSduiListAdapter)

local function _(Definition, Page)
	-- upvalues: CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy)
	return {
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Definition (copy), Page (copy)
			return CreateSduiEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				definition = Definition,
				page = Page,
				entry = Entry,
				shellContext = ShellContext
			})
		end
	}
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local _ = function(p1)
	-- upvalues: Callback (copy), Flags (copy)
	return Callback(p1, { flags = Flags })
end

local Frozen = table.freeze({
	name = "SduiBodyPage",
	route = "Games",
	title = "SDUI Body Page",
	adapter = "sdui",
	data = {
		request = {
			name = "GetSduiBody",
			method = "POST",
			base = "apis",
			path = "/sdui-body/v1",
			bodyField = "message",
			encoding = "protobuf",
			responseEncoding = "json"
		}
	},
	sduiPage = {
		surfaceKey = "SduiBodySurface",
		proto = {
			package = "apppageplatform.home.home_page",
			response = "HomePageResponse"
		}
	}
})

local function withSduiPage(List)
	-- upvalues: Frozen (copy)
	local Copy = table.clone(Frozen.sduiPage)
	
	for i, value in List do
		Copy[i] = value
	end
	local Copy1 = table.clone(Frozen)
	Copy1.sduiPage = Copy
	
	return table.freeze(Copy1)
end

DescribeFunction("SduiPage", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), Frozen (copy), Callback1 (copy), CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiPageLazyModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD draw the page frame with no body title (lua-apps draws none; the route header has it)", function()
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), ExpectFunction (upval)
		local _ = Callback(nil, { flags = Flags })
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Frozen1 = table.freeze(Copy1)
		local Page = {
			viewModel = function()
				return {}
			end
		}
		ExpectFunction(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), Page (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen1,
						page = Page,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}).element(SduiPageLazyModule, { definition = Frozen1, page = Page })
		})).queryByText("SDUI Body Page")).toBeNil()
	end)
end)

local function ViewModelProbe(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local UseViewModelModuleResult = UseViewModelModule(p1.viewModel)
	
	return TypedReactModule.createElement(FoundationModule.Text, {
		tag = "auto-xy",
		Text = `{UseViewModelModuleResult(p1.viewModel.label)}/{UseViewModelModuleResult(p1.viewModel.sdui).definition.name}`
	})
end

DescribeFunction("SduiPage sticky header", function()
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), ItFunction (copy), Callback (copy), Flags (copy), withSduiPage (copy), Callback1 (copy), CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), SduiPageLazyModule (copy), ExpectFunction (copy), SignalsModule (copy), ViewModelProbe (copy), Frozen (copy)
	local function stickyPage()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval)
		return {
			viewModel = function()
				return {}
			end,
			stickyHeader = function()
				-- upvalues: TypedReactModule (upval), FoundationModule (upval)
				return function(_)
					-- upvalues: TypedReactModule (upval), FoundationModule (upval)
					return TypedReactModule.createElement(FoundationModule.Text, { Text = "Sticky probe", tag = "auto-xy" })
				end
			end
		}
	end
	
	ItFunction("SHOULD draw the page's sticky header when its layout is sticky", function()
		-- upvalues: Callback (upval), Flags (upval), withSduiPage (upval), stickyPage (copy), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), ExpectFunction (upval)
		local _ = Callback(nil, { flags = Flags })
		local Copy = table.clone(withSduiPage({}))
		Copy.layout = { composition = "none", content = "scroll", sticky = true }
		local Frozen = table.freeze(Copy)
		local StickyPageResult = stickyPage()
		ExpectFunction(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen (copy), StickyPageResult (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen,
						page = StickyPageResult,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}).element(SduiPageLazyModule, { definition = Frozen, page = StickyPageResult })
		})).queryByText("Sticky probe")).never.toBeNil()
	end)
	ItFunction("SHOULD give the sticky header the entry ViewModel: the page's own field and an SDUI field", function()
		-- upvalues: Callback (upval), Flags (upval), withSduiPage (upval), SignalsModule (upval), ViewModelProbe (upval), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), ExpectFunction (upval)
		local _ = Callback(nil, { flags = Flags })
		local Copy = table.clone(withSduiPage({}))
		Copy.layout = { composition = "none", content = "scroll", sticky = true }
		local Frozen = table.freeze(Copy)
		local Page = {
			viewModel = function()
				-- upvalues: SignalsModule (upval)
				return {
					label = SignalsModule.createComputed(function(): string
						return "mine"
					end)
				}
			end,
			stickyHeader = function()
				-- upvalues: ViewModelProbe (upval)
				return ViewModelProbe
			end
		}
		ExpectFunction(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen (copy), Page (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen,
						page = Page,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}).element(SduiPageLazyModule, { definition = Frozen, page = Page })
		})).queryByText("mine/SduiBodyPage")).never.toBeNil()
	end)
	ItFunction("SHOULD draw no sticky header when its layout is not sticky", function()
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), stickyPage (copy), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), ExpectFunction (upval)
		local _ = Callback(nil, { flags = Flags })
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Frozen1 = table.freeze(Copy1)
		local StickyPageResult = stickyPage()
		ExpectFunction(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), StickyPageResult (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen1,
						page = StickyPageResult,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}).element(SduiPageLazyModule, { definition = Frozen1, page = StickyPageResult })
		})).queryByText("Sticky probe")).toBeNil()
	end)
end)
DescribeFunction("SduiPage body replacement", function()
	-- upvalues: SignalsModule (copy), TypedReactModule (copy), FoundationModule (copy), Callback (copy), Flags (copy), Frozen (copy), Callback1 (copy), CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), SduiPageLazyModule (copy), WaitUntilModule (copy), StepFramesModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function contentPage(p1, HasBodyReplacement)
		-- upvalues: SignalsModule (upval), TypedReactModule (upval), FoundationModule (upval)
		return {
			viewModel = function()
				-- upvalues: SignalsModule (upval), p1 (copy)
				return {
					replacesBody = SignalsModule.createComputed(function()
						-- upvalues: p1 (upval)
						return p1
					end)
				}
			end,
			hasBodyReplacement = HasBodyReplacement,
			bodyReplacement = if HasBodyReplacement then function()
				-- upvalues: TypedReactModule (upval), FoundationModule (upval)
				return function(_)
					-- upvalues: TypedReactModule (upval), FoundationModule (upval)
					return TypedReactModule.createElement(FoundationModule.Text, { Text = "Content probe", tag = "auto-xy" })
				end
			end else nil
		}
	end
	
	local function draw(Page, p1)
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), WaitUntilModule (upval), StepFramesModule (upval)
		local CallbackResult = Callback(nil, { flags = Flags })
		local Flag = false
		
		function CallbackResult.transport:request(Callback: (any) -> ())
			-- upvalues: Flag (ref), p1 (copy)
			Flag = true
			
			if p1 then
				Callback({ isOk = false, status = 500, body = "", headers = {} })
			else
				Callback({ isOk = true, status = 200, body = "{}", headers = {} })
			end
			return function() end
		end
		
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Frozen1 = table.freeze(Copy1)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), Page (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen1,
						page = Page,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}).element(SduiPageLazyModule, { definition = Frozen1, page = Page })
		}))
		WaitUntilModule(function()
			-- upvalues: Flag (ref)
			return Flag
		end, "the entry opens and sends the page's data request")
		StepFramesModule(2, "the answered request is applied to the page")
		
		return RenderResult
	end
	
	ItFunction("SHOULD draw the page's content view in the body's place while its ViewModel says it is shown", function()
		-- upvalues: ExpectFunction (upval), draw (copy), contentPage (copy)
		ExpectFunction(draw((contentPage(true, true))).queryByText("Content probe")).never.toBeNil()
	end)
	ItFunction("SHOULD draw the content view in every status while the page's ViewModel says it is shown, a failed request included", function()
		-- upvalues: ExpectFunction (upval), draw (copy), contentPage (copy)
		ExpectFunction(draw(contentPage(true, true), true).queryByText("Content probe")).never.toBeNil()
	end)
	ItFunction("SHOULD keep the SDUI body when the page's content is not shown or it declares no content view", function()
		-- upvalues: ExpectFunction (upval), draw (copy), contentPage (copy), ReactTestingLibraryModule (upval), SignalsModule (upval)
		ExpectFunction(draw((contentPage(false, true))).queryByText("Content probe")).toBeNil()
		ReactTestingLibraryModule.cleanup()
		local v1 = true
		ExpectFunction(draw({
			hasBodyReplacement = false,
			bodyReplacement = nil,
			viewModel = function()
				-- upvalues: SignalsModule (upval), v1 (copy)
				return {
					replacesBody = SignalsModule.createComputed(function()
						-- upvalues: v1 (upval)
						return v1
					end)
				}
			end
		}).queryByText("Content probe")).toBeNil()
	end)
	ItFunction("SHOULD release the reveal hold over in-flight data only for a page that declares a content view", function()
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), Callback1 (upval), SignalsModule (upval), TypedReactModule (upval), FoundationModule (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), SduiPageLazyModule (upval), ExpectFunction (upval)
		local function isReleasedWhileLoading(HasBodyReplacement)
			-- upvalues: Callback (upval), Flags (upval), Frozen (upval), Callback1 (upval), SignalsModule (upval), TypedReactModule (upval), FoundationModule (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), SduiPageLazyModule (upval)
			Callback(nil, { flags = Flags }).transport.request = function(_, _)
				return function() end
			end
			
			local Callback2 = nil
			local Copy = table.clone(Frozen.sduiPage)
			
			for i, value in {} do
				Copy[i] = value
			end
			local Copy1 = table.clone(Frozen)
			Copy1.sduiPage = Copy
			local Frozen1 = table.freeze(Copy1)
			local v1 = true
			local Page = {
				viewModel = function()
					-- upvalues: SignalsModule (upval), v1 (copy)
					return {
						replacesBody = SignalsModule.createComputed(function()
							-- upvalues: v1 (upval)
							return v1
						end)
					}
				end,
				hasBodyReplacement = HasBodyReplacement,
				bodyReplacement = if HasBodyReplacement then function()
					-- upvalues: TypedReactModule (upval), FoundationModule (upval)
					return function(_)
						-- upvalues: TypedReactModule (upval), FoundationModule (upval)
						return TypedReactModule.createElement(FoundationModule.Text, { Text = "Content probe", tag = "auto-xy" })
					end
				end else nil
			}
			local v2 = true
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Page = Callback1({
					createEntryViewModel = function(Entry, ShellContext)
						-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), Page (copy)
						return CreateSduiEntryViewModelModule({
							fieldReaders = TestFieldReadersModule,
							definition = Frozen1,
							page = Page,
							entry = Entry,
							shellContext = ShellContext
						})
					end
				}, {
					presentation = "spotlightContained",
					waitsForData = function(): boolean
						return true
					end,
					holdReveal = function(p2)
						-- upvalues: Callback2 (ref)
						Callback2 = p2
						
						return function()
							-- upvalues: Callback2 (upval)
							Callback2 = nil
						end
					end
				}).element(SduiPageLazyModule, {
					definition = Frozen1,
					page = {
						viewModel = function()
							-- upvalues: SignalsModule (upval), v2 (copy)
							return {
								replacesBody = SignalsModule.createComputed(function()
									-- upvalues: v2 (upval)
									return v2
								end)
							}
						end,
						hasBodyReplacement = HasBodyReplacement,
						bodyReplacement = if HasBodyReplacement then function()
							-- upvalues: TypedReactModule (upval), FoundationModule (upval)
							return function(_)
								-- upvalues: TypedReactModule (upval), FoundationModule (upval)
								return TypedReactModule.createElement(FoundationModule.Text, { Text = "Content probe", tag = "auto-xy" })
							end
						end else nil
					}
				})
			}))
			
			return Callback2(false)
		end
		
		ExpectFunction(isReleasedWhileLoading(false)).toBe(false)
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(isReleasedWhileLoading(true)).toBe(true)
	end)
end)

local _ = function(p2, Key, p3)
	local v1 = p2[Key]
	
	p2[Key] = function(...)
		-- upvalues: p3 (copy), v1 (copy)
		p3()
		
		return v1(...)
	end
	
	return function()
		-- upvalues: p2 (copy), Key (copy), v1 (copy)
		p2[Key] = v1
	end
end

DescribeFunction("SduiPage owned fields", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), Frozen (copy), ExpectFunction (copy), Callback1 (copy), CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy)
	ItFunction("SHOULD raise an error when the page's own ViewModel declares a field the SDUI page owns", function()
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), ExpectFunction (upval), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval)
		local _ = Callback(nil, { flags = Flags })
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Frozen1 = table.freeze(Copy1)
		local config = {
			viewModel = function()
				return { content = "mine" }
			end
		}
		ExpectFunction(function()
			-- upvalues: Callback1 (upval), Frozen1 (copy), config (copy), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval)
			Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), config (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen1,
						page = config,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			})
		end).toThrow("a field the SDUI page owns")
	end)
end)
DescribeFunction("SduiPage budget", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), Frozen (copy), SignalsReactModule (copy), Callback1 (copy), CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiPageLazyModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD read at most 2 signals in its own render (sdui, componentReady)", function()
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), SignalsReactModule (upval), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), ExpectFunction (upval)
		local _ = Callback(nil, { flags = Flags })
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Frozen1 = table.freeze(Copy1)
		local Page = {
			viewModel = function()
				return {}
			end
		}
		local Count = 0
		
		local function v74()
			-- upvalues: Count (ref)
			if string.match(debug.info(3, "s"), "%.SduiPageEntry$") then
				Count += 1
			end
		end
		
		local UseSignalStateFunction = SignalsReactModule.useSignalState
		
		function SignalsReactModule.useSignalState(...)
			-- upvalues: v74 (copy), UseSignalStateFunction (copy)
			v74()
			
			return UseSignalStateFunction(...)
		end
		
		local v1 = "useSignalState"
		
		local function v76()
			-- upvalues: SignalsReactModule (copy), v1 (copy), UseSignalStateFunction (copy)
			SignalsReactModule[v1] = UseSignalStateFunction
		end
		
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), Page (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen1,
						page = Page,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}).element(SduiPageLazyModule, { definition = Frozen1, page = Page })
		}))
		v76()
		ExpectFunction(Count).toBeGreaterThan(0)
		ExpectFunction(Count).toBeLessThanOrEqual(2)
	end)
end)
DescribeFunction("SduiPage isStub", function()
	-- upvalues: Callback (copy), Flags (copy), Frozen (copy), Jest (copy), Callback1 (copy), CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiPageLazyModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function isHomeStub(p2): boolean
		return p2.sortKind == "home"
	end
	
	local function renderWith(SortKind)
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), Jest (upval), isHomeStub (copy), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval)
		local _ = Callback(nil, { flags = Flags })
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Frozen1 = table.freeze(Copy1)
		local FnResult = Jest.fn(function()
			return {}
		end)
		local Page = {
			viewModel = function()
				return {}
			end,
			data = { requestFields = FnResult, isStub = isHomeStub }
		}
		
		return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), Page (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen1,
						page = Page,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}, { routeParameters = { sortKind = SortKind } }).element(SduiPageLazyModule, { definition = Frozen1, page = Page })
		})), FnResult
	end
	
	ItFunction("SHOULD draw the stub and send no request while the parameter matches", function()
		-- upvalues: renderWith (copy), ExpectFunction (upval)
		local Home, Home2 = renderWith("home")
		ExpectFunction(Home.queryByTestId("SduiPageStub")).never.toBeNil()
		ExpectFunction(Home2).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report settled through its entry, as the page frame would", function()
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), Jest (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), isHomeStub (copy), ExpectFunction (upval)
		local _ = Callback(nil, { flags = Flags })
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local FnResult = Jest.fn()
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = TypedReactModule.createElement(SduiPageLazyModule, {
				entry = {
					routeParameters = { sortKind = "home" },
					reportSettled = FnResult
				},
				definition = table.freeze(Copy1),
				page = {
					viewModel = function() end,
					data = { isStub = isHomeStub }
				}
			})
		}))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD draw the page frame, not the stub, for any other value", function()
		-- upvalues: renderWith (copy), ExpectFunction (upval)
		ExpectFunction(renderWith("charts").queryByTestId("SduiPageStub")).toBeNil()
	end)
end)
DescribeFunction("SduiPage stub entries and owned emptiness", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), Frozen (copy), Callback1 (copy), CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiPageLazyModule (copy), StepFramesModule (copy), ExpectFunction (copy), GetSduiListAdapterModule (copy), SignalsModule (copy), CreateMountedKeysModule (copy), withSduiPage (copy)
	local function isHomeStub(p2): boolean
		return p2.sortKind == "home"
	end
	
	ItFunction("SHOULD send no request for a stub entry once it opens", function()
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), isHomeStub (copy), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), StepFramesModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback(nil, { flags = Flags })
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Frozen1 = table.freeze(Copy1)
		local Page = {
			viewModel = function()
				return {}
			end,
			data = { isStub = isHomeStub }
		}
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), Page (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen1,
						page = Page,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}, { routeParameters = { sortKind = "home" } }).element(SduiPageLazyModule, { definition = Frozen1, page = Page })
		}))
		StepFramesModule(3, "the entry's open runs deferred")
		local Count = 0
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "transport" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD send no request when a stub entry is re-entered", function()
		-- upvalues: Callback (upval), Flags (upval), Frozen (upval), isHomeStub (copy), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Callback1 (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), StepFramesModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback(nil, { flags = Flags })
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in {} do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Frozen1 = table.freeze(Copy1)
		local Page = {
			viewModel = function()
				return {}
			end,
			data = { isStub = isHomeStub }
		}
		local v1 = nil
		local config = {
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen1 (copy), Page (copy)
				return CreateSduiEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					definition = Frozen1,
					page = Page,
					entry = Entry,
					shellContext = ShellContext
				})
			end
		}
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(p2, Tbl)
					-- upvalues: v1 (ref), config (copy)
					local Copy = table.clone(Tbl)
					
					function Copy.onReentered(p3)
						-- upvalues: v1 (upval)
						v1 = p3
						
						return function() end
					end
					
					return config.createEntryViewModel(p2, Copy)
				end
			}, { routeParameters = { sortKind = "home" } }).element(SduiPageLazyModule, { definition = Frozen1, page = Page })
		}))
		StepFramesModule(3, "the entry's open runs deferred")
		local Callback2: (any) -> () = v1
		
		if Callback2 then
			Callback2(0)
			StepFramesModule(3, "a load that the re-entry started")
		end
		local Count = 0
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "transport" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD hold no reveal for a stub entry on a List-default page (it mounts no List to release it)", function()
		-- upvalues: Callback (upval), Flags (upval), GetSduiListAdapterModule (upval), SignalsModule (upval), CreateMountedKeysModule (upval), withSduiPage (upval), isHomeStub (copy), Callback1 (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), ExpectFunction (upval)
		local _ = Callback(nil, { flags = Flags })
		GetSduiListAdapterModule().set(function()
			-- upvalues: SignalsModule (upval), CreateMountedKeysModule (upval)
			return {
				Row = function()
					return nil
				end,
				hasListContent = function(): boolean
					return true
				end,
				buildPageRows = function()
					-- upvalues: SignalsModule (upval), CreateMountedKeysModule (upval)
					return {
						items = SignalsModule.createComputed(function()
							return {}
						end),
						mounts = CreateMountedKeysModule(),
						sidecar = SignalsModule.createComputed(function()
							return nil
						end),
						focus = function()
							return {}
						end,
						overscan = function()
							return nil
						end
					}
				end
			}
		end)
		local Copy = table.clone(withSduiPage({}))
		Copy.layout = {
			composition = "Discovery.Default",
			content = "surfacing",
			contentDefault = "list"
		}
		local v2 = nil
		local Page = {
			viewModel = function()
				return {}
			end,
			data = { isStub = isHomeStub }
		}
		local Frozen = table.freeze(Copy)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Frozen (copy), Page (copy)
					return CreateSduiEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						definition = Frozen,
						page = Page,
						entry = Entry,
						shellContext = ShellContext
					})
				end
			}, {
				routeParameters = { sortKind = "home" },
				holdReveal = function(p2)
					-- upvalues: v2 (ref)
					v2 = p2
					
					return function() end
				end
			}).element(SduiPageLazyModule, { definition = Copy, page = Page })
		}))
		ExpectFunction(v2).toBeNil()
	end)
end)