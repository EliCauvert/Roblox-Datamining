local Parent = script:FindFirstAncestor("PageRuntime").Parent
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateSheetRouteModule = require(Parent.Host.createSheetRoute)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function _(Name, p1, AutoRefresh)
	-- upvalues: JsonAdapterModule (copy), CreatePageFunction (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy)
	return function(Entry, ShellContext)
		-- upvalues: JsonAdapterModule (upval), p1 (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
		local Frozen = JsonAdapterModule
		
		if p1 then
			local Records = p1.records
			Frozen = table.freeze({
				encoding = "json",
				decode = JsonAdapterModule.decode,
				apply = JsonAdapterModule.apply,
				timing = {
					sink = {
						done = function(p2)
							-- upvalues: Records (copy)
							table.insert(Records, p2)
						end
					}
				}
			})
		end
		local Resource = CreatePageFunction({
			definition = table.freeze({
				name = Name,
				title = Name,
				autoRefresh = AutoRefresh,
				data = {
					request = {
						method = "GET",
						base = "apis",
						encoding = "json",
						name = Name,
						path = `/{Name}/v1`
					}
				}
			}),
			adapter = Frozen
		})
		
		if p1 then
			p1.resources[Entry.key] = Resource
		end
		return CreateEntryViewModelModule({
			resource = Resource,
			fieldReaders = TestFieldReadersModule,
			create = function(p2)
				local Flag = false
				p2.scope.onDispose(function()
					-- upvalues: Flag (ref)
					Flag = true
				end)
				p2.setBackHandler(function(): boolean
					return true
				end)
				
				return {
					routeParameters = p2.routeParameters,
					entryKey = p2.entryKey,
					attached = p2.attached,
					disposed = function()
						-- upvalues: Flag (ref)
						return Flag
					end
				}
			end,
			entry = Entry,
			shellContext = ShellContext
		})
	end
end

DescribeFunction("createEntryViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), JsonAdapterModule (copy), CreatePageFunction (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), GetFunction (copy), ExpectFunction (copy), CreateTransientRequestsModule (copy), CreateSheetRouteModule (copy), PageOfModule (copy), GetMainCollectionLayoutStoreModule (copy), Parent (copy)
	ItFunction("builds the entry's ViewModel when the shell creates the entry, and disposes it with the entry", function()
		-- upvalues: Callback (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), GetFunction (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		local v1 = nil
		local Name = "Home"
		local AutoRefresh = nil
		local Home = AppLayoutsModule.page("Home", nil, nil, nil, function(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), v1 (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if v1 then
				local Records = v1.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name,
					title = Name,
					autoRefresh = AutoRefresh,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name,
							path = `/{Name}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if v1 then
				v1.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end)
		local v2 = nil
		local Name1 = "Details"
		local AutoRefresh1 = nil
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = {
				Home,
				AppLayoutsModule.page("Details", nil, nil, nil, function(Entry, ShellContext)
					-- upvalues: JsonAdapterModule (upval), v2 (copy), CreatePageFunction (upval), Name1 (copy), AutoRefresh1 (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
					local Frozen = JsonAdapterModule
					
					if v2 then
						local Records = v2.records
						Frozen = table.freeze({
							encoding = "json",
							decode = JsonAdapterModule.decode,
							apply = JsonAdapterModule.apply,
							timing = {
								sink = {
									done = function(p1)
										-- upvalues: Records (copy)
										table.insert(Records, p1)
									end
								}
							}
						})
					end
					local Resource = CreatePageFunction({
						definition = table.freeze({
							name = Name1,
							title = Name1,
							autoRefresh = AutoRefresh1,
							data = {
								request = {
									method = "GET",
									base = "apis",
									encoding = "json",
									name = Name1,
									path = `/{Name1}/v1`
								}
							}
						}),
						adapter = Frozen
					})
					
					if v2 then
						v2.resources[Entry.key] = Resource
					end
					return CreateEntryViewModelModule({
						resource = Resource,
						fieldReaders = TestFieldReadersModule,
						create = function(p1)
							local Flag = false
							p1.scope.onDispose(function()
								-- upvalues: Flag (ref)
								Flag = true
							end)
							p1.setBackHandler(function(): boolean
								return true
							end)
							
							return {
								routeParameters = p1.routeParameters,
								entryKey = p1.entryKey,
								attached = p1.attached,
								disposed = function()
									-- upvalues: Flag (ref)
									return Flag
								end
							}
						end,
						entry = Entry,
						shellContext = ShellContext
					})
				end)
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		local GetResult = GetFunction()
		ExpectFunction(AppShellModule.state.viewModelOf(AppShellModule.state.pageStack(false)[1].key)).never.toBeNil()
		AppShellModule.commands.navigate("Details", { id = "a" })
		local PageStackResultEntry = AppShellModule.state.pageStack(false)[2]
		local ViewModelOfResult = AppShellModule.state.viewModelOf(PageStackResultEntry.key)
		ExpectFunction(GetResult.roots()[PageStackResultEntry.key].viewModel).toBe(ViewModelOfResult)
		ExpectFunction(ViewModelOfResult.routeParameters(false)).toEqual({ id = "a" })
		ExpectFunction(AppShellModule.state.getBackHandler(PageStackResultEntry.key)).never.toBeNil()
		AppShellModule.commands.navigate("Details", { id = "b" })
		local PageStackResultEntry1 = AppShellModule.state.pageStack(false)[3]
		local ViewModelOfResult1 = AppShellModule.state.viewModelOf(PageStackResultEntry1.key)
		ExpectFunction(ViewModelOfResult1).never.toBe(ViewModelOfResult)
		ExpectFunction(ViewModelOfResult.routeParameters(false)).toEqual({ id = "a" })
		ExpectFunction(ViewModelOfResult1.routeParameters(false)).toEqual({ id = "b" })
		AppShellModule.commands.goBack()
		ExpectFunction(ViewModelOfResult1.disposed()).toBe(true)
		ExpectFunction(ViewModelOfResult.disposed()).toBe(false)
		ExpectFunction(AppShellModule.state.viewModelOf(PageStackResultEntry1.key)).toBeNil()
		ExpectFunction(GetResult.roots()[PageStackResultEntry1.key]).toBeNil()
		AppShellModule.commands.goBack()
		ExpectFunction(ViewModelOfResult.disposed()).toBe(true)
		ExpectFunction(AppShellModule.state.viewModelOf(PageStackResultEntry.key)).toBeNil()
		ExpectFunction(GetResult.roots()[PageStackResultEntry.key]).toBeNil()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	ItFunction("holds a Sheet request's payload in its token for the entry, read by the entry key", function()
		-- upvalues: Callback (upval), CreateTransientRequestsModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), CreateSheetRouteModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 800) }, { createTransientRequests = CreateTransientRequestsModule })
		local t = {}
		
		local function _(Name)
			-- upvalues: JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), t (copy)
			local v1 = nil
			local AutoRefresh = nil
			
			local function v60(Entry, ShellContext)
				-- upvalues: JsonAdapterModule (upval), v1 (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
				local Frozen = JsonAdapterModule
				
				if v1 then
					local Records = v1.records
					Frozen = table.freeze({
						encoding = "json",
						decode = JsonAdapterModule.decode,
						apply = JsonAdapterModule.apply,
						timing = {
							sink = {
								done = function(p1)
									-- upvalues: Records (copy)
									table.insert(Records, p1)
								end
							}
						}
					})
				end
				local Resource = CreatePageFunction({
					definition = table.freeze({
						name = Name,
						title = Name,
						autoRefresh = AutoRefresh,
						data = {
							request = {
								method = "GET",
								base = "apis",
								encoding = "json",
								name = Name,
								path = `/{Name}/v1`
							}
						}
					}),
					adapter = Frozen
				})
				
				if v1 then
					v1.resources[Entry.key] = Resource
				end
				return CreateEntryViewModelModule({
					resource = Resource,
					fieldReaders = TestFieldReadersModule,
					create = function(p1)
						local Flag = false
						p1.scope.onDispose(function()
							-- upvalues: Flag (ref)
							Flag = true
						end)
						p1.setBackHandler(function(): boolean
							return true
						end)
						
						return {
							routeParameters = p1.routeParameters,
							entryKey = p1.entryKey,
							attached = p1.attached,
							disposed = function()
								-- upvalues: Flag (ref)
								return Flag
							end
						}
					end,
					entry = Entry,
					shellContext = ShellContext
				})
			end
			
			return function(p1, ShellContext)
				-- upvalues: v60 (copy), t (upval), Name (copy)
				local v2 = v60(p1, ShellContext)
				t[Name] = v2
				
				return v2
			end
		end
		
		local v1 = nil
		local Name = "Home"
		local AutoRefresh = nil
		
		local function v44(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), v1 (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if v1 then
				local Records = v1.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name,
					title = Name,
					autoRefresh = AutoRefresh,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name,
							path = `/{Name}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if v1 then
				v1.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end
		
		local v2 = "Home"
		local Pages = {
			AppLayoutsModule.page("Home", nil, nil, nil, function(p1, ShellContext)
				-- upvalues: v44 (copy), t (copy), v2 (copy)
				local v3 = v44(p1, ShellContext)
				t[v2] = v3
				
				return v3
			end)
		}
		local v3 = nil
		local Name1 = "Menu"
		local AutoRefresh1 = nil
		
		local function v50(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), v3 (copy), CreatePageFunction (upval), Name1 (copy), AutoRefresh1 (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if v3 then
				local Records = v3.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name1,
					title = Name1,
					autoRefresh = AutoRefresh1,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name1,
							path = `/{Name1}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if v3 then
				v3.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end
		
		local v4 = "Menu"
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = Pages,
			transients = {
				AppLayoutsModule.transient("Menu", { sheet = {} }, nil, nil, function(p1, ShellContext)
					-- upvalues: v50 (copy), t (copy), v4 (copy)
					local v5 = v50(p1, ShellContext)
					t[v4] = v5
					
					return v5
				end)
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		local config = { filter = "top" }
		local Menu = CreateSheetRouteModule("Menu")
		local ShowSheetRouteResult: () -> () = CallbackResult.showSheetRoute(Menu, nil, nil, config)
		task.wait()
		ExpectFunction(Menu.payloadOf(t.Menu.entryKey)).toBe(config)
		ExpectFunction(t.Home.entryKey).never.toBe(nil)
		ShowSheetRouteResult()
		task.wait()
		ExpectFunction(Menu.payloadOf(t.Menu.entryKey)).toBeNil()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	ItFunction("gives a Sheet's page the width derived for its body, not the main store's, and a page its region's", function()
		-- upvalues: Callback (upval), CreateTransientRequestsModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), PageOfModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ExpectFunction (upval), GetMainCollectionLayoutStoreModule (upval)
		local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 800) }, { createTransientRequests = CreateTransientRequestsModule })
		local t = {}
		
		local function _(Name)
			-- upvalues: JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), t (copy)
			local v1 = nil
			local AutoRefresh = nil
			
			local function v86(Entry, ShellContext)
				-- upvalues: JsonAdapterModule (upval), v1 (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
				local Frozen = JsonAdapterModule
				
				if v1 then
					local Records = v1.records
					Frozen = table.freeze({
						encoding = "json",
						decode = JsonAdapterModule.decode,
						apply = JsonAdapterModule.apply,
						timing = {
							sink = {
								done = function(p1)
									-- upvalues: Records (copy)
									table.insert(Records, p1)
								end
							}
						}
					})
				end
				local Resource = CreatePageFunction({
					definition = table.freeze({
						name = Name,
						title = Name,
						autoRefresh = AutoRefresh,
						data = {
							request = {
								method = "GET",
								base = "apis",
								encoding = "json",
								name = Name,
								path = `/{Name}/v1`
							}
						}
					}),
					adapter = Frozen
				})
				
				if v1 then
					v1.resources[Entry.key] = Resource
				end
				return CreateEntryViewModelModule({
					resource = Resource,
					fieldReaders = TestFieldReadersModule,
					create = function(p1)
						local Flag = false
						p1.scope.onDispose(function()
							-- upvalues: Flag (ref)
							Flag = true
						end)
						p1.setBackHandler(function(): boolean
							return true
						end)
						
						return {
							routeParameters = p1.routeParameters,
							entryKey = p1.entryKey,
							attached = p1.attached,
							disposed = function()
								-- upvalues: Flag (ref)
								return Flag
							end
						}
					end,
					entry = Entry,
					shellContext = ShellContext
				})
			end
			
			return function(p1, ShellContext)
				-- upvalues: v86 (copy), t (upval), Name (copy)
				local v2 = v86(p1, ShellContext)
				t[Name] = v2
				
				return v2
			end
		end
		
		local _ = function(p1)
			-- upvalues: PageOfModule (upval), t (copy)
			return PageOfModule(t[p1])
		end
		
		local v1 = nil
		local Name = "Home"
		local AutoRefresh = nil
		
		local function v70(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), v1 (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if v1 then
				local Records = v1.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name,
					title = Name,
					autoRefresh = AutoRefresh,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name,
							path = `/{Name}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if v1 then
				v1.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end
		
		local v2 = "Home"
		local Pages = {
			AppLayoutsModule.page("Home", nil, nil, nil, function(p1, ShellContext)
				-- upvalues: v70 (copy), t (copy), v2 (copy)
				local v3 = v70(p1, ShellContext)
				t[v2] = v3
				
				return v3
			end)
		}
		local v3 = nil
		local Name1 = "Menu"
		local AutoRefresh1 = nil
		
		local function v76(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), v3 (copy), CreatePageFunction (upval), Name1 (copy), AutoRefresh1 (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if v3 then
				local Records = v3.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name1,
					title = Name1,
					autoRefresh = AutoRefresh1,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name1,
							path = `/{Name1}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if v3 then
				v3.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end
		
		local v4 = "Menu"
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = Pages,
			transients = {
				AppLayoutsModule.transient("Menu", { sheet = {} }, nil, nil, function(p1, ShellContext)
					-- upvalues: v76 (copy), t (copy), v4 (copy)
					local v5 = v76(p1, ShellContext)
					t[v4] = v5
					
					return v5
				end)
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		CallbackResult.showSheet("Menu")
		task.wait()
		ExpectFunction(t.Menu).never.toBeNil()
		local ContainerWidth = GetMainCollectionLayoutStoreModule().getContainerWidth(false)
		ExpectFunction(ContainerWidth).toBe(RootLayoutModule.composition(false).regions.content.width)
		local SurfacesResult = RootLayoutModule.surfaces(false)
		local v5 = RootLayoutModule.entryWidthOf((SurfacesResult.transients[1] or SurfacesResult.appTransients[1]).entry)(false)
		ExpectFunction(v5).never.toBe(0)
		ExpectFunction(PageOfModule(t.Menu).layoutStore.getContainerWidth(false)).toBe(v5)
		ExpectFunction(v5).never.toBe(ContainerWidth)
		ExpectFunction(PageOfModule(t.Home).layoutStore.getContainerWidth(false)).never.toBe(0)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	ItFunction("gives a page at 1400 wide the composition's capped, margin-less content width, not the entry's (the views row's width)", function()
		-- upvalues: Callback (upval), CreateTransientRequestsModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), Parent (upval), PageOfModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1400, 800) }, { createTransientRequests = CreateTransientRequestsModule })
		local v1 = nil
		local v2 = nil
		local Name = "Home"
		local AutoRefresh = nil
		
		local function v94(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), v2 (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if v2 then
				local Records = v2.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name,
					title = Name,
					autoRefresh = AutoRefresh,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name,
							path = `/{Name}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if v2 then
				v2.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end
		
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = {
				AppLayoutsModule.page("Home", nil, nil, nil, function(p1, ShellContext)
					-- upvalues: v1 (ref), v94 (copy)
					v1 = v94(p1, ShellContext)
					
					return v1
				end)
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		task.wait()
		local v3: number = RootLayoutModule.entryWidthOf(RootLayoutModule.surfaces(false).main[1].entry)(false)
		local v4 = require(Parent.AppComposition.getCompositionLayout)()
		local SmallestDelta = math.min(v3, v4.getMaxWidths(false).discovery) - 2 * v4.getLayout(false).margin
		local PageOfModuleResult = PageOfModule(v1)
		assert(PageOfModuleResult, "the shell gives the entry its page handle")
		ExpectFunction(PageOfModuleResult.contentWidth(false)).toBe(SmallestDelta)
		ExpectFunction(SmallestDelta).never.toBe(v3)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	ItFunction("sends an auto refresh from an entry of a page declaring autoRefresh only while the entry is uncovered", function()
		-- upvalues: Callback (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback()
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		local config = { records = {}, resources = {} }
		local AutoRefresh = { intervalSec = 60 }
		local Name = "Home"
		local Home = AppLayoutsModule.page("Home", nil, nil, nil, function(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), config (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if config then
				local Records = config.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name,
					title = Name,
					autoRefresh = AutoRefresh,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name,
							path = `/{Name}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if config then
				config.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end)
		local v1 = nil
		local Name1 = "Details"
		local AutoRefresh1 = nil
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = {
				Home,
				AppLayoutsModule.page("Details", nil, nil, nil, function(Entry, ShellContext)
					-- upvalues: JsonAdapterModule (upval), v1 (copy), CreatePageFunction (upval), Name1 (copy), AutoRefresh1 (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
					local Frozen = JsonAdapterModule
					
					if v1 then
						local Records = v1.records
						Frozen = table.freeze({
							encoding = "json",
							decode = JsonAdapterModule.decode,
							apply = JsonAdapterModule.apply,
							timing = {
								sink = {
									done = function(p1)
										-- upvalues: Records (copy)
										table.insert(Records, p1)
									end
								}
							}
						})
					end
					local Resource = CreatePageFunction({
						definition = table.freeze({
							name = Name1,
							title = Name1,
							autoRefresh = AutoRefresh1,
							data = {
								request = {
									method = "GET",
									base = "apis",
									encoding = "json",
									name = Name1,
									path = `/{Name1}/v1`
								}
							}
						}),
						adapter = Frozen
					})
					
					if v1 then
						v1.resources[Entry.key] = Resource
					end
					return CreateEntryViewModelModule({
						resource = Resource,
						fieldReaders = TestFieldReadersModule,
						create = function(p1)
							local Flag = false
							p1.scope.onDispose(function()
								-- upvalues: Flag (ref)
								Flag = true
							end)
							p1.setBackHandler(function(): boolean
								return true
							end)
							
							return {
								routeParameters = p1.routeParameters,
								entryKey = p1.entryKey,
								attached = p1.attached,
								disposed = function()
									-- upvalues: Flag (ref)
									return Flag
								end
							}
						end,
						entry = Entry,
						shellContext = ShellContext
					})
				end)
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		
		local function homeRequests(): number
			-- upvalues: CallbackResult (copy)
			local Count = 0
			
			for _, call in CallbackResult.calls do
				if call.method == "request" and string.find(call.arguments[1].url, "/Home/v1", 1, true) then
					Count += 1
				end
			end
			return Count
		end
		
		ExpectFunction((homeRequests())).toBe(1)
		CallbackResult.advance(59)
		ExpectFunction((homeRequests())).toBe(1)
		CallbackResult.advance(1)
		ExpectFunction((homeRequests())).toBe(2)
		AppShellModule.commands.navigate("Details")
		CallbackResult.advance(120)
		ExpectFunction((homeRequests())).toBe(2)
		AppShellModule.commands.goBack()
		ExpectFunction((homeRequests())).toBe(3)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	ItFunction("detaches an entry under an opaque page and attaches it again on pop", function()
		-- upvalues: Callback (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		local v2 = nil
		local Name = "Home"
		local AutoRefresh = nil
		local Home = AppLayoutsModule.page("Home", nil, nil, nil, function(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), v2 (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if v2 then
				local Records = v2.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name,
					title = Name,
					autoRefresh = AutoRefresh,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name,
							path = `/{Name}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if v2 then
				v2.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end)
		local v3 = nil
		local Name1 = "Details"
		local AutoRefresh1 = nil
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = {
				Home,
				AppLayoutsModule.page("Details", nil, nil, nil, function(Entry, ShellContext)
					-- upvalues: JsonAdapterModule (upval), v3 (copy), CreatePageFunction (upval), Name1 (copy), AutoRefresh1 (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
					local Frozen = JsonAdapterModule
					
					if v3 then
						local Records = v3.records
						Frozen = table.freeze({
							encoding = "json",
							decode = JsonAdapterModule.decode,
							apply = JsonAdapterModule.apply,
							timing = {
								sink = {
									done = function(p1)
										-- upvalues: Records (copy)
										table.insert(Records, p1)
									end
								}
							}
						})
					end
					local Resource = CreatePageFunction({
						definition = table.freeze({
							name = Name1,
							title = Name1,
							autoRefresh = AutoRefresh1,
							data = {
								request = {
									method = "GET",
									base = "apis",
									encoding = "json",
									name = Name1,
									path = `/{Name1}/v1`
								}
							}
						}),
						adapter = Frozen
					})
					
					if v3 then
						v3.resources[Entry.key] = Resource
					end
					return CreateEntryViewModelModule({
						resource = Resource,
						fieldReaders = TestFieldReadersModule,
						create = function(p1)
							local Flag = false
							p1.scope.onDispose(function()
								-- upvalues: Flag (ref)
								Flag = true
							end)
							p1.setBackHandler(function(): boolean
								return true
							end)
							
							return {
								routeParameters = p1.routeParameters,
								entryKey = p1.entryKey,
								attached = p1.attached,
								disposed = function()
									-- upvalues: Flag (ref)
									return Flag
								end
							}
						end,
						entry = Entry,
						shellContext = ShellContext
					})
				end)
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		local ViewModelOfResult = AppShellModule.state.viewModelOf(AppShellModule.state.pageStack(false)[1].key)
		ExpectFunction(ViewModelOfResult.attached(false)).toBe(true)
		AppShellModule.commands.navigate("Details")
		ExpectFunction(ViewModelOfResult.attached(false)).toBe(false)
		AppShellModule.commands.goBack()
		ExpectFunction(ViewModelOfResult.attached(false)).toBe(true)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	ItFunction("starts each entry's page timer at its navigation call, a re-entry's too, and the initial entry's at its load", function()
		-- upvalues: Callback (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback()
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		local config = { records = {}, resources = {} }
		local Name = "Home"
		local AutoRefresh = nil
		local Home = AppLayoutsModule.page("Home", nil, nil, nil, function(Entry, ShellContext)
			-- upvalues: JsonAdapterModule (upval), config (copy), CreatePageFunction (upval), Name (copy), AutoRefresh (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
			local Frozen = JsonAdapterModule
			
			if config then
				local Records = config.records
				Frozen = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p1)
								-- upvalues: Records (copy)
								table.insert(Records, p1)
							end
						}
					}
				})
			end
			local Resource = CreatePageFunction({
				definition = table.freeze({
					name = Name,
					title = Name,
					autoRefresh = AutoRefresh,
					data = {
						request = {
							method = "GET",
							base = "apis",
							encoding = "json",
							name = Name,
							path = `/{Name}/v1`
						}
					}
				}),
				adapter = Frozen
			})
			
			if config then
				config.resources[Entry.key] = Resource
			end
			return CreateEntryViewModelModule({
				resource = Resource,
				fieldReaders = TestFieldReadersModule,
				create = function(p1)
					local Flag = false
					p1.scope.onDispose(function()
						-- upvalues: Flag (ref)
						Flag = true
					end)
					p1.setBackHandler(function(): boolean
						return true
					end)
					
					return {
						routeParameters = p1.routeParameters,
						entryKey = p1.entryKey,
						attached = p1.attached,
						disposed = function()
							-- upvalues: Flag (ref)
							return Flag
						end
					}
				end,
				entry = Entry,
				shellContext = ShellContext
			})
		end)
		local Name1 = "Details"
		local AutoRefresh1 = nil
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = {
				Home,
				AppLayoutsModule.page("Details", nil, nil, nil, function(Entry, ShellContext)
					-- upvalues: JsonAdapterModule (upval), config (copy), CreatePageFunction (upval), Name1 (copy), AutoRefresh1 (copy), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval)
					local Frozen = JsonAdapterModule
					
					if config then
						local Records = config.records
						Frozen = table.freeze({
							encoding = "json",
							decode = JsonAdapterModule.decode,
							apply = JsonAdapterModule.apply,
							timing = {
								sink = {
									done = function(p1)
										-- upvalues: Records (copy)
										table.insert(Records, p1)
									end
								}
							}
						})
					end
					local Resource = CreatePageFunction({
						definition = table.freeze({
							name = Name1,
							title = Name1,
							autoRefresh = AutoRefresh1,
							data = {
								request = {
									method = "GET",
									base = "apis",
									encoding = "json",
									name = Name1,
									path = `/{Name1}/v1`
								}
							}
						}),
						adapter = Frozen
					})
					
					if config then
						config.resources[Entry.key] = Resource
					end
					return CreateEntryViewModelModule({
						resource = Resource,
						fieldReaders = TestFieldReadersModule,
						create = function(p1)
							local Flag = false
							p1.scope.onDispose(function()
								-- upvalues: Flag (ref)
								Flag = true
							end)
							p1.setBackHandler(function(): boolean
								return true
							end)
							
							return {
								routeParameters = p1.routeParameters,
								entryKey = p1.entryKey,
								attached = p1.attached,
								disposed = function()
									-- upvalues: Flag (ref)
									return Flag
								end
							}
						end,
						entry = Entry,
						shellContext = ShellContext
					})
				end),
				AppLayoutsModule.page("Profile")
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		local NowResult = CallbackResult.clock.now()
		local PageStackResultEntry = AppShellModule.state.pageStack(false)[1]
		config.resources[PageStackResultEntry.key].markPageLoaded(PageStackResultEntry.key)
		ExpectFunction(config.records[1].startSource).toBe("UiRequestQueued")
		ExpectFunction(config.records[1].startTime).toBe(NowResult)
		CallbackResult.advance(1)
		local NowResult1 = CallbackResult.clock.now()
		AppShellModule.commands.navigate("Details")
		CallbackResult.advance(0.5)
		local PageStackResultEntry1 = AppShellModule.state.pageStack(false)[2]
		config.resources[PageStackResultEntry1.key].markPageLoaded(PageStackResultEntry1.key)
		ExpectFunction(config.records[2].startSource).toBe("navigate")
		ExpectFunction(config.records[2].startTime).toBe(NowResult1)
		AppShellModule.commands.navigate("Profile")
		CallbackResult.advance(1)
		local NowResult2 = CallbackResult.clock.now()
		AppShellModule.commands.navigate("Details")
		CallbackResult.advance(0.5)
		local PageStackResultEntry2 = AppShellModule.state.pageStack(false)[4]
		config.resources[PageStackResultEntry2.key].markPageLoaded(PageStackResultEntry2.key)
		ExpectFunction(#config.records).toBe(3)
		ExpectFunction(config.records[3].startSource).toBe("navigate")
		ExpectFunction(config.records[3].startTime).toBe(NowResult2)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
end)