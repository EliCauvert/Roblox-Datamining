local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local APPVIEWMODELROOTModule = require(Parent.PageRuntime.APP_VIEW_MODEL_ROOT)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local CreateJsonAdapterModule = require(Parent.PageRuntime.createJsonAdapter)
local SignalsModule = require(Parent.Signals)
local config = { ok = false, status = 500, body = "", headers = {} }
local LocaleTexts = {
	["CommonUI.Messages.Response.PageError"] = "Test page error title",
	["Feature.Toast.NetworkingError.SomethingIsWrong"] = "Test page error body",
	["InGame.CommonUI.Button.Retry"] = "Test retry"
}

local function _(Text)
	return {
		ok = true,
		status = 200,
		body = "{\"message\":\"" .. Text .. "\"}",
		headers = {}
	}
end

local function createViewModel(p1)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	return {
		message = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), Signal (copy)
			local DataResult = p1.data(p2)
			local SignalResult = Signal(p2)
			
			if not SignalResult then
				if DataResult then
					return DataResult.message
				end
				SignalResult = nil
			end
			return SignalResult
		end),
		onRename = function(p2)
			-- upvalues: Signal2 (copy)
			Signal2(p2)
		end
	}
end

local function setup(Callback)
	-- upvalues: CreatePageFunction (copy), CreateJsonAdapterModule (copy), createViewModel (copy), CreatePageViewModelModule (copy)
	local CallbackResult = Callback()
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "Conformance",
			data = {
				request = {
					name = "GetConformance",
					method = "GET",
					base = "apis",
					path = "/conformance/v1"
				}
			}
		}),
		adapter = CreateJsonAdapterModule()
	})
	
	return CallbackResult, Page, (CreatePageViewModelModule({ resource = Page, create = createViewModel }))
end

local function callsTo(p1, Method)
	local List = {}
	
	for _, call in p1.calls do
		if call.method == Method then
			table.insert(List, call.arguments)
		end
	end
	return List
end

local _ = function()
	return { created = 0, disposed = 0, connected = 0, live = 0 }
end

local _ = function(p2, p3)
	-- upvalues: SignalsModule (copy)
	return {
		name = "ConformanceLabel",
		viewModel = function(p4)
			-- upvalues: p2 (copy), SignalsModule (upval)
			p2.created += 1
			p4.scope.onDispose(function()
				-- upvalues: p2 (upval)
				p2.disposed += 1
			end)
			p4.whileAttached(function(p5)
				-- upvalues: p2 (upval)
				p2.connected += 1
				p2.live += 1
				p5.onDispose(function()
					-- upvalues: p2 (upval)
					p2.live -= 1
				end)
			end)
			
			return {
				label = SignalsModule.createComputed(function(p5)
					-- upvalues: p4 (copy)
					return p4.inputs(p5).label
				end)
			}
		end,
		key = if p3 then function(p4)
			return p4.label
		end else nil
	}
end

local _ = function(Attached)
	-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = APPVIEWMODELROOTModule, attached = Attached })
	
	return ViewModelParentModule, ViewModelParentModule2, function(): number
		-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
		local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
		
		return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
	end
end

return {
	localeTexts = LocaleTexts,
	cases = {
		{
			name = "shows the loading slot until the response lands, then the body with the data",
			run = function(p2, Callback, p3)
				-- upvalues: setup (copy)
				local SetupResult, SetupResult2, SetupResult3 = setup(p3)
				local List = {}
				
				function SetupResult.transport:request(p4)
					-- upvalues: List (copy)
					table.insert(List, p4)
					
					return function() end
				end
				
				local RenderResult = p2.render(SetupResult2, SetupResult3)
				Callback(RenderResult.hasTestId("PageBody")).toBe(true)
				Callback(RenderResult.hasText("Test body")).toBe(false)
				Callback(RenderResult.hasText("hi")).toBe(false)
				RenderResult.act(function()
					-- upvalues: List (copy)
					List[1]({
						ok = true,
						status = 200,
						body = "{\"message\":\"hi\"}",
						headers = {}
					})
				end)
				Callback(RenderResult.hasText("Test body")).toBe(true)
				Callback(RenderResult.hasText("hi")).toBe(true)
			end
		},
		{
			name = "shows the error slot when the load fails, and its retry sends again",
			run = function(p2, Callback, p3)
				-- upvalues: setup (copy), config (copy), LocaleTexts (copy), callsTo (copy)
				local SetupResult, SetupResult2, SetupResult3 = setup(p3)
				SetupResult.respond(function()
					-- upvalues: config (upval)
					return config
				end)
				local RenderResult = p2.render(SetupResult2, SetupResult3)
				Callback(RenderResult.hasText(LocaleTexts["CommonUI.Messages.Response.PageError"])).toBe(true)
				Callback(RenderResult.hasTestId("PageBody")).toBe(true)
				Callback(#callsTo(SetupResult, "markPageLoaded")).toBe(0)
				SetupResult.respond(function()
					return {
						ok = true,
						status = 200,
						body = "{\"message\":\"back\"}",
						headers = {}
					}
				end)
				RenderResult.click(LocaleTexts["InGame.CommonUI.Button.Retry"])
				Callback(RenderResult.hasText("back")).toBe(true)
				Callback(#callsTo(SetupResult, "request")).toBe(2)
			end
		},
		{
			name = "marks the page loaded once, after the body shows",
			run = function(p2, Callback, p3)
				-- upvalues: setup (copy), callsTo (copy)
				local SetupResult, SetupResult2, SetupResult3 = setup(p3)
				SetupResult.respond(function()
					return {
						ok = true,
						status = 200,
						body = "{\"message\":\"hi\"}",
						headers = {}
					}
				end)
				local RenderResult = p2.render(SetupResult2, SetupResult3)
				Callback(RenderResult.hasText("hi")).toBe(true)
				RenderResult.act(function()
					-- upvalues: SetupResult2 (copy)
					SetupResult2.refresh()
				end)
				Callback((callsTo(SetupResult, "markPageLoaded"))).toEqual({ { "Conformance" } })
			end
		},
		{
			name = "re-renders the body when a ViewModel value changes",
			run = function(p2, Callback, p3)
				-- upvalues: setup (copy)
				local SetupResult, SetupResult2, SetupResult3 = setup(p3)
				SetupResult.respond(function()
					return {
						ok = true,
						status = 200,
						body = "{\"message\":\"hi\"}",
						headers = {}
					}
				end)
				local RenderResult = p2.render(SetupResult2, SetupResult3)
				Callback(RenderResult.hasText("hi")).toBe(true)
				RenderResult.act(function()
					-- upvalues: SetupResult3 (copy)
					SetupResult3.onRename("renamed")
				end)
				Callback(RenderResult.hasText("renamed")).toBe(true)
				Callback(RenderResult.hasText("hi")).toBe(false)
			end
		}
	},
	componentCases = {
		{
			name = "a child is created once by its owner, is in the tree under it, and takes new inputs at once",
			run = function(p2, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = nil, rootKey = APPVIEWMODELROOTModule })
				
				local function childCount(): number
					-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
					local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
					
					return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
				end
				
				local Signal, Signal2 = SignalsModule.createSignal({ label = "One" })
				local RenderResult = p2.render({
					ViewModelParentModule.createChild({
						name = "ConformanceLabel",
						key = nil,
						viewModel = function(p3)
							-- upvalues: config (copy), SignalsModule (upval)
							config.created += 1
							p3.scope.onDispose(function()
								-- upvalues: config (upval)
								config.disposed += 1
							end)
							p3.whileAttached(function(p4)
								-- upvalues: config (upval)
								config.connected += 1
								config.live += 1
								p4.onDispose(function()
									-- upvalues: config (upval)
									config.live -= 1
								end)
							end)
							
							return {
								label = SignalsModule.createComputed(function(p4)
									-- upvalues: p3 (copy)
									return p3.inputs(p4).label
								end)
							}
						end
					}, Signal)(false)
				})
				Callback1(RenderResult.hasText("One")).toBe(true)
				Callback1(childCount()).toBe(1)
				RenderResult.act(function()
					-- upvalues: Signal2 (copy)
					Signal2({ label = "Two" })
				end)
				Callback1(RenderResult.hasText("Two")).toBe(true)
				Callback1(config.created).toBe(1)
				ViewModelParentModule2()
			end
		},
		{
			name = "an optional child is disposed when its inputs go nil and created fresh when they return",
			run = function(p2, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = nil, rootKey = APPVIEWMODELROOTModule })
				
				local function childCount(): number
					-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
					local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
					
					return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
				end
				
				local Signal, Signal2 = SignalsModule.createSignal({ label = "One" })
				local ConformanceLabel = ViewModelParentModule.createOptionalChild({
					name = "ConformanceLabel",
					key = nil,
					viewModel = function(p3)
						-- upvalues: config (copy), SignalsModule (upval)
						config.created += 1
						p3.scope.onDispose(function()
							-- upvalues: config (upval)
							config.disposed += 1
						end)
						p3.whileAttached(function(p4)
							-- upvalues: config (upval)
							config.connected += 1
							config.live += 1
							p4.onDispose(function()
								-- upvalues: config (upval)
								config.live -= 1
							end)
						end)
						
						return {
							label = SignalsModule.createComputed(function(p4)
								-- upvalues: p3 (copy)
								return p3.inputs(p4).label
							end)
						}
					end
				}, Signal)
				local ConformanceLabelResult = ConformanceLabel(false)
				local RenderResult = p2.render({ ConformanceLabelResult })
				Callback1(RenderResult.hasText("One")).toBe(true)
				Signal2(nil)
				Callback1(ConformanceLabel(false)).toBeNil()
				Callback1(config.disposed).toBe(1)
				Callback1(childCount()).toBe(0)
				RenderResult.rerender({})
				Callback1(RenderResult.hasText("One")).toBe(false)
				Signal2({ label = "Again" })
				local ConformanceLabelResult1 = ConformanceLabel(false)
				Callback1(ConformanceLabelResult1).never.toBe(ConformanceLabelResult)
				Callback1(config.created).toBe(2)
				RenderResult.rerender({ ConformanceLabelResult1 })
				Callback1(RenderResult.hasText("Again")).toBe(true)
				ViewModelParentModule2()
			end
		},
		{
			name = "keyed children reconcile: an added item is created, a kept one is the same ViewModel, a removed one is disposed",
			run = function(p2, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = nil, rootKey = APPVIEWMODELROOTModule })
				
				local function childCount(): number
					-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
					local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
					
					return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
				end
				
				local Signal, Signal2 = SignalsModule.createSignal({ "a", "b" })
				local Children, Children2 = ViewModelParentModule.createChildren(Signal, {
					identity = function(p3)
						return p3
					end,
					definition = {
						name = "ConformanceLabel",
						key = nil,
						viewModel = function(p3)
							-- upvalues: config (copy), SignalsModule (upval)
							config.created += 1
							p3.scope.onDispose(function()
								-- upvalues: config (upval)
								config.disposed += 1
							end)
							p3.whileAttached(function(p4)
								-- upvalues: config (upval)
								config.connected += 1
								config.live += 1
								p4.onDispose(function()
									-- upvalues: config (upval)
									config.live -= 1
								end)
							end)
							
							return {
								label = SignalsModule.createComputed(function(p4)
									-- upvalues: p3 (copy)
									return p3.inputs(p4).label
								end)
							}
						end
					},
					inputs = function(Label)
						return { label = Label }
					end
				})
				
				local function _()
					-- upvalues: Children (copy)
					local List = {}
					
					for _, value in Children(false) do
						table.insert(List, value.viewModel)
					end
					return List
				end
				
				local A = Children2("a")
				local RenderFunction = p2.render
				local List = {}
				
				for _, value in Children(false) do
					table.insert(List, value.viewModel)
				end
				local RenderResult = RenderFunction(List)
				Callback1(RenderResult.hasText("a")).toBe(true)
				Callback1(RenderResult.hasText("b")).toBe(true)
				Signal2({ "a", "c" })
				Callback1(Children2("a")).toBe(A)
				Callback1(Children2("b")).toBeNil()
				Callback1(config.created).toBe(3)
				Callback1(config.disposed).toBe(1)
				Callback1(childCount()).toBe(2)
				local RerenderFunction: (any) -> () = RenderResult.rerender
				local List1 = {}
				
				for _, value1 in Children(false) do
					table.insert(List1, value1.viewModel)
				end
				RerenderFunction(List1)
				Callback1(RenderResult.hasText("b")).toBe(false)
				Callback1(RenderResult.hasText("c")).toBe(true)
				ViewModelParentModule2()
			end
		},
		{
			name = "a lazy keyed child is created on first attach, kept with its state while detached, and its whileAttached work runs again on reattach",
			run = function(p3, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = nil, rootKey = APPVIEWMODELROOTModule })
				
				local function _(): number
					-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
					local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
					
					return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
				end
				
				local Signal = SignalsModule.createSignal({ "a", "b" })
				local A, A2 = SignalsModule.createSignal("a")
				local _, Children2 = ViewModelParentModule.createChildren(Signal, {
					lazy = "onAttach",
					identity = function(p4)
						return p4
					end,
					definition = {
						name = "ConformanceLabel",
						key = nil,
						viewModel = function(p4)
							-- upvalues: config (copy), SignalsModule (upval)
							config.created += 1
							p4.scope.onDispose(function()
								-- upvalues: config (upval)
								config.disposed += 1
							end)
							p4.whileAttached(function(p5)
								-- upvalues: config (upval)
								config.connected += 1
								config.live += 1
								p5.onDispose(function()
									-- upvalues: config (upval)
									config.live -= 1
								end)
							end)
							
							return {
								label = SignalsModule.createComputed(function(p5)
									-- upvalues: p4 (copy)
									return p4.inputs(p5).label
								end)
							}
						end
					},
					inputs = function(Label)
						return { label = Label }
					end,
					attached = function(p4, p5): boolean
						-- upvalues: A (copy)
						return A(p5) == p4
					end
				})
				Callback1(Children2("b")).toBeNil()
				Callback1(config.created).toBe(1)
				local A1 = Children2("a")
				Callback1(p3.render({ A1 }).hasText("a")).toBe(true)
				Callback1(config.live).toBe(1)
				A2("b")
				Callback1(config.created).toBe(2)
				Callback1(Children2("a")).toBe(A1)
				Callback1(config.live).toBe(1)
				Callback1(config.disposed).toBe(0)
				A2("a")
				Callback1(Children2("a")).toBe(A1)
				Callback1(config.connected).toBe(3)
				Callback1(config.live).toBe(1)
				ViewModelParentModule2()
			end
		},
		{
			name = "a child whose key changes is disposed and created fresh",
			run = function(p3, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = nil, rootKey = APPVIEWMODELROOTModule })
				
				local function childCount(): number
					-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
					local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
					
					return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
				end
				
				local Signal, Signal2 = SignalsModule.createSignal({ label = "One" })
				local ConformanceLabel = ViewModelParentModule.createChild({
					name = "ConformanceLabel",
					viewModel = function(p4)
						-- upvalues: config (copy), SignalsModule (upval)
						config.created += 1
						p4.scope.onDispose(function()
							-- upvalues: config (upval)
							config.disposed += 1
						end)
						p4.whileAttached(function(p5)
							-- upvalues: config (upval)
							config.connected += 1
							config.live += 1
							p5.onDispose(function()
								-- upvalues: config (upval)
								config.live -= 1
							end)
						end)
						
						return {
							label = SignalsModule.createComputed(function(p5)
								-- upvalues: p4 (copy)
								return p4.inputs(p5).label
							end)
						}
					end,
					key = function(p4)
						return p4.label
					end
				}, Signal)
				local ConformanceLabelResult = ConformanceLabel(false)
				local RenderResult = p3.render({ ConformanceLabelResult })
				Callback1(RenderResult.hasText("One")).toBe(true)
				Signal2({ label = "Two" })
				local ConformanceLabelResult1 = ConformanceLabel(false)
				Callback1(ConformanceLabelResult1).never.toBe(ConformanceLabelResult)
				Callback1(config.created).toBe(2)
				Callback1(config.disposed).toBe(1)
				Callback1(childCount()).toBe(1)
				RenderResult.rerender({ ConformanceLabelResult1 })
				Callback1(RenderResult.hasText("Two")).toBe(true)
				ViewModelParentModule2()
			end
		},
		{
			name = "owner disposal disposes the subtree",
			run = function(p3, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = nil, rootKey = APPVIEWMODELROOTModule })
				
				local function childCount(): number
					-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
					local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
					
					return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
				end
				
				local RenderResult = p3.render({
					ViewModelParentModule.createChild({
						name = "ConformanceLabel",
						key = nil,
						viewModel = function(p4)
							-- upvalues: config (copy), SignalsModule (upval)
							config.created += 1
							p4.scope.onDispose(function()
								-- upvalues: config (upval)
								config.disposed += 1
							end)
							p4.whileAttached(function(p5)
								-- upvalues: config (upval)
								config.connected += 1
								config.live += 1
								p5.onDispose(function()
									-- upvalues: config (upval)
									config.live -= 1
								end)
							end)
							
							return {
								label = SignalsModule.createComputed(function(p5)
									-- upvalues: p4 (copy)
									return p4.inputs(p5).label
								end)
							}
						end
					}, (SignalsModule.createSignal({ label = "One" })))(false)
				})
				Callback1(RenderResult.hasText("One")).toBe(true)
				ViewModelParentModule2()
				Callback1(config.disposed).toBe(1)
				Callback1(config.live).toBe(0)
				Callback1(childCount()).toBe(0)
				RenderResult.unmount()
			end
		},
		{
			name = "mounting and unmounting a View creates and disposes nothing",
			run = function(p3, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = nil, rootKey = APPVIEWMODELROOTModule })
				
				local function childCount(): number
					-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
					local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
					
					return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
				end
				
				local ConformanceLabel = ViewModelParentModule.createChild({
					name = "ConformanceLabel",
					key = nil,
					viewModel = function(p4)
						-- upvalues: config (copy), SignalsModule (upval)
						config.created += 1
						p4.scope.onDispose(function()
							-- upvalues: config (upval)
							config.disposed += 1
						end)
						p4.whileAttached(function(p5)
							-- upvalues: config (upval)
							config.connected += 1
							config.live += 1
							p5.onDispose(function()
								-- upvalues: config (upval)
								config.live -= 1
							end)
						end)
						
						return {
							label = SignalsModule.createComputed(function(p5)
								-- upvalues: p4 (copy)
								return p4.inputs(p5).label
							end)
						}
					end
				}, (SignalsModule.createSignal({ label = "One" })))
				local ConformanceLabelResult = ConformanceLabel(false)
				local RenderResult = p3.render({ ConformanceLabelResult })
				Callback1(config.created).toBe(1)
				Callback1(config.connected).toBe(1)
				Callback1(childCount()).toBe(1)
				RenderResult.unmount()
				Callback1(config.created).toBe(1)
				Callback1(config.disposed).toBe(0)
				Callback1(config.live).toBe(1)
				Callback1(childCount()).toBe(1)
				Callback1(ConformanceLabel(false)).toBe(ConformanceLabelResult)
				ViewModelParentModule2()
			end
		},
		{
			name = "a component View mounts no provider and runs no effect",
			run = function(p3, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), GetFunction (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = nil, rootKey = APPVIEWMODELROOTModule })
				
				local function _(): number
					-- upvalues: GetFunction (upval), APPVIEWMODELROOTModule (upval)
					local RootsResultEntry = GetFunction().roots()[APPVIEWMODELROOTModule]
					
					return if RootsResultEntry == nil then 0 else #RootsResultEntry.children
				end
				
				local ConformanceLabel = ViewModelParentModule.createChild({
					name = "ConformanceLabel",
					key = nil,
					viewModel = function(p4)
						-- upvalues: config (copy), SignalsModule (upval)
						config.created += 1
						p4.scope.onDispose(function()
							-- upvalues: config (upval)
							config.disposed += 1
						end)
						p4.whileAttached(function(p5)
							-- upvalues: config (upval)
							config.connected += 1
							config.live += 1
							p5.onDispose(function()
								-- upvalues: config (upval)
								config.live -= 1
							end)
						end)
						
						return {
							label = SignalsModule.createComputed(function(p5)
								-- upvalues: p4 (copy)
								return p4.inputs(p5).label
							end)
						}
					end
				}, (SignalsModule.createSignal({ label = "One" })))
				local RenderResult = p3.render({ ConformanceLabel(false) })
				RenderResult.rerender({ ConformanceLabel(false) })
				RenderResult.unmount()
				local BindingWorkResult = RenderResult.bindingWork()
				Callback1(BindingWorkResult.providers).toBe(0)
				Callback1(BindingWorkResult.effects).toBe(0)
				ViewModelParentModule2()
			end
		}
	},
	focusCases = {
		{
			name = "a default-focus target's View gets the entry's ref only while its ViewModel is the resolved target",
			run = function(p3, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), SignalsModule (copy)
				Callback()
				
				local function DefaultFocusRef() end
				
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
					rootKey = APPVIEWMODELROOTModule,
					defaultFocusRef = DefaultFocusRef
				})
				local Signal, Signal2 = SignalsModule.createSignal(true)
				local ConformanceLabel = ViewModelParentModule.createChild({
					name = "ConformanceLabel",
					key = nil,
					viewModel = function(p4)
						-- upvalues: config (copy), SignalsModule (upval)
						config.created += 1
						p4.scope.onDispose(function()
							-- upvalues: config (upval)
							config.disposed += 1
						end)
						p4.whileAttached(function(p5)
							-- upvalues: config (upval)
							config.connected += 1
							config.live += 1
							p5.onDispose(function()
								-- upvalues: config (upval)
								config.live -= 1
							end)
						end)
						
						return {
							label = SignalsModule.createComputed(function(p5)
								-- upvalues: p4 (copy)
								return p4.inputs(p5).label
							end)
						}
					end
				}, (SignalsModule.createSignal({ label = "One" })))
				ViewModelParentModule.defaultFocus({ target = ConformanceLabel, ready = Signal })
				local RenderResult = p3.render((ConformanceLabel(false)))
				Callback1(RenderResult.receivedRef()).toBe(DefaultFocusRef)
				RenderResult.act(function()
					-- upvalues: Signal2 (copy)
					Signal2(false)
				end)
				Callback1(RenderResult.receivedRef()).toBeNil()
				ViewModelParentModule2()
			end
		}
	},
	slotCases = {
		{
			name = "a declared slot reaches the View beside the ViewModel's props; an undeclared prop does not",
			run = function(p3, Callback1, Callback: () -> ())
				-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), SignalsModule (copy)
				Callback()
				local config = { created = 0, disposed = 0, connected = 0, live = 0 }
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = APPVIEWMODELROOTModule })
				local Badge = p3.render(ViewModelParentModule.createChild({
					name = "ConformanceLabel",
					key = nil,
					viewModel = function(p4)
						-- upvalues: config (copy), SignalsModule (upval)
						config.created += 1
						p4.scope.onDispose(function()
							-- upvalues: config (upval)
							config.disposed += 1
						end)
						p4.whileAttached(function(p5)
							-- upvalues: config (upval)
							config.connected += 1
							config.live += 1
							p5.onDispose(function()
								-- upvalues: config (upval)
								config.live -= 1
							end)
						end)
						
						return {
							label = SignalsModule.createComputed(function(p5)
								-- upvalues: p4 (copy)
								return p4.inputs(p5).label
							end)
						}
					end
				}, (SignalsModule.createSignal({ label = "One" })))(false), "Badge", "Extra")
				Callback1(Badge.hasText("One")).toBe(true)
				Callback1(Badge.hasText("Badge")).toBe(true)
				Callback1(Badge.hasText("Extra")).toBe(false)
				ViewModelParentModule2()
			end
		}
	}
}