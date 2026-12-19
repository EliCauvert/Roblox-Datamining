local SduiTemplatePreview = script:FindFirstAncestor("SduiTemplatePreview")
local Parent = SduiTemplatePreview.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local FoundationModule = require(Parent.Foundation)
local HttpService = game:GetService("HttpService")
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())

local function _(p1)
	return p1
end

local _ = function(p1)
	return p1
end

local UiComponentSchema = {
	view = {
		shared = { componentType = 203 },
		props = {
			children = {
				itemList = { items = { { robloxComponent = "PreviewChild" } } }
			},
			tag = { literal = "auto-xy col" }
		}
	}
}
local UiComponentSchema1 = {
	text = {
		shared = { componentType = 202 },
		props = {
			text = { literal = "Nested hello" },
			tag = { literal = "auto-xy text-body-large content-default" }
		}
	}
}
local UiComponentSchema2 = {
	text = {
		shared = { componentType = 202 },
		props = {
			text = { bindingPath = "title" },
			tag = { literal = "auto-xy text-body-large content-default" }
		}
	}
}
local UiComponentSchema3 = {
	text = {
		shared = { componentType = 202 },
		props = {
			text = {
				translation = { namespace = "Preview", key = "Join", mapKey = "5a0b1c2d" }
			},
			tag = { literal = "auto-xy text-body-large content-default" }
		}
	}
}
local UiComponentSchema4 = {
	view = {
		shared = { componentType = 203 },
		props = { cornerRadius = { token = "Padding.Small" } }
	}
}

local function ok(Input)
	-- upvalues: HttpService (copy)
	return {
		ok = true,
		status = 200,
		body = HttpService:JSONEncode(Input),
		headers = {}
	}
end

local _ = function(TemplateId, UiComponentSchema)
	-- upvalues: ok (copy)
	return (ok({
		template = {
			status = "ACTIVE",
			templateId = TemplateId,
			uiComponentSchema = UiComponentSchema
		}
	}))
end

local function indexEntry(TemplateId, p1)
	return {
		template = { status = "ACTIVE", templateId = TemplateId },
		robloxComponents = { p1 }
	}
end

local function serve(p1)
	-- upvalues: CreateTestRobloxAppHostModule (copy), Flags (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ flags = Flags })
	local List = {}
	TestRobloxAppHostModule.transport = {
		request = function(p2, Callback: (any) -> ())
			-- upvalues: List (copy), p1 (copy)
			local Segment = string.sub(p2.url, 95)
			table.insert(List, Segment)
			Callback(p1[Segment] or {
				ok = false,
				status = 404,
				body = "{\"message\":\"no route\"}",
				headers = {}
			})
			
			return function() end
		end
	}
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	
	return function()
		-- upvalues: List (copy)
		return List
	end
end

local UiComponentSchema5 = {
	text = {
		shared = { componentType = 202 },
		props = {
			text = { literal = "Picked root" },
			tag = { literal = "auto-xy text-body-large content-default" }
		}
	}
}

local _ = function()
	-- upvalues: Callback (copy), SduiTemplatePreview (copy)
	return Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
end

local function renderPreview(ViewModel)
	-- upvalues: ExpectFunction (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	local PreviewRootResult = ViewModel.previewRoot(false)
	ExpectFunction(PreviewRootResult).never.toBeNil()
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Preview = TypedReactModule.createElement(SduiNodeModule, { node = PreviewRootResult })
	}))
end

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
DescribeFunction("SduiTemplatePreviewViewModel", function()
	-- upvalues: ItFunction (copy), serve (copy), ok (copy), indexEntry (copy), UiComponentSchema (copy), UiComponentSchema1 (copy), Callback (copy), SduiTemplatePreview (copy), ExpectFunction (copy), renderPreview (copy), UiComponentSchema5 (copy), UiComponentSchema2 (copy), UiComponentSchema3 (copy), GetLocalizationStoreFunction (copy), UiComponentSchema4 (copy), GetStoreModule (copy)
	ItFunction("SHOULD fetch the picked template and the template its nested RCT maps to, seed both and render them", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), UiComponentSchema (upval), UiComponentSchema1 (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval), renderPreview (upval)
		local ServeResult = serve({
			["/templates?pageSize=100"] = ok({
				templates = {
					indexEntry("root-1", "PreviewRoot"),
					(indexEntry("child-1", "PreviewChild"))
				}
			}),
			["/templates/root-1/details"] = ok({
				template = {
					templateId = "root-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema
				}
			}),
			["/templates/child-1/details"] = ok({
				template = {
					templateId = "child-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema1
				}
			}),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ExpectFunction(#ViewModel.templateIndex(false)).toBe(2)
		ViewModel.onTemplateSelected("root-1")
		task.wait()
		ExpectFunction(table.find(ServeResult(), "/templates/root-1/details")).never.toBeNil()
		ExpectFunction(table.find(ServeResult(), "/templates/child-1/details")).never.toBeNil()
		ExpectFunction(ViewModel.rootRct(false)).toBe("PreviewRoot")
		ExpectFunction(ViewModel.templatesInScope(false)).toEqual({ "root-1", "child-1" })
		ExpectFunction(ViewModel.errors(false)).toEqual({})
		ExpectFunction(renderPreview(ViewModel).queryByText("Nested hello")).never.toBeNil()
	end)
	ItFunction("SHOULD render the picked template under an RCT that no mapping names", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), UiComponentSchema (upval), UiComponentSchema1 (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval), renderPreview (upval)
		serve({
			["/templates?pageSize=100"] = ok({
				templates = {
					indexEntry("root-1", "PreviewRoot"),
					(indexEntry("child-1", "PreviewChild"))
				}
			}),
			["/templates/root-1/details"] = ok({
				template = {
					templateId = "root-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema
				}
			}),
			["/templates/child-1/details"] = ok({
				template = {
					templateId = "child-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema1
				}
			}),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ViewModel.onTemplateSelected("root-1")
		task.wait()
		ViewModel.onRctSelected("NotMapped")
		task.wait()
		ExpectFunction(ViewModel.rootRct(false)).toBe("NotMapped")
		ExpectFunction(ViewModel.errors(false)).toEqual({})
		ExpectFunction(renderPreview(ViewModel).queryByText("Nested hello")).never.toBeNil()
	end)
	ItFunction("SHOULD render the picked template when its lowercase-first RCT is mapped to another template", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), UiComponentSchema5 (upval), UiComponentSchema1 (upval), Callback (upval), SduiTemplatePreview (upval), renderPreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = ok({
				templates = {
					indexEntry("root-1", "gameItemsCard"),
					(indexEntry("child-1", "GameItemsCard"))
				}
			}),
			["/templates/root-1/details"] = ok({
				template = {
					templateId = "root-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema5
				}
			}),
			["/templates/child-1/details"] = ok({
				template = {
					templateId = "child-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema1
				}
			}),
			["/template-id-mappings"] = ok({
				displayLocationMappings = {
					Global = {
						componentTypeToTemplateId = { GameItemsCard = "child-1" }
					}
				}
			})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ViewModel.onTemplateSelected("root-1")
		task.wait()
		ViewModel.onRctSelected("gameItemsCard")
		task.wait()
		local RenderPreviewResult = renderPreview(ViewModel)
		ExpectFunction(RenderPreviewResult.queryByText("Picked root")).never.toBeNil()
		ExpectFunction(RenderPreviewResult.queryByText("Nested hello")).toBeNil()
	end)
	ItFunction("SHOULD seed again with the input data the Input pane commits", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), UiComponentSchema2 (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval), renderPreview (upval)
		serve({
			["/templates?pageSize=100"] = ok({ templates = { (indexEntry("title-1", "PreviewTitle")) } }),
			["/templates/title-1/details"] = ok({
				template = {
					templateId = "title-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema2
				}
			}),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ViewModel.onTemplateSelected("title-1")
		task.wait()
		local PreviewKeyResult = ViewModel.previewKey(false)
		ExpectFunction(ViewModel.neededInputPaths(false)).toEqual({ "title" })
		ViewModel.onInputTextCommitted("{\"sandboxContent\":{\"title\":\"Edited title\"}}")
		task.wait()
		ExpectFunction(ViewModel.previewKey(false)).never.toBe(PreviewKeyResult)
		ExpectFunction(ViewModel.errors(false)).toEqual({})
		ExpectFunction(renderPreview(ViewModel).queryByText("Edited title")).never.toBeNil()
	end)
	ItFunction("SHOULD list each binding path with its status and add a missing hydration read", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), UiComponentSchema2 (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = ok({ templates = { (indexEntry("title-1", "PreviewTitle")) } }),
			["/templates/title-1/details"] = ok({
				template = {
					templateId = "title-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema2
				}
			}),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ViewModel.onTemplateSelected("title-1")
		task.wait()
		ExpectFunction(ViewModel.inputRows(false)).toEqual({ { key = "title", text = "title: empty", isOk = false } })
		ViewModel.onInputTextCommitted("{\"staticContent\":{\"title\":\"Set\"}}")
		task.wait()
		ExpectFunction(ViewModel.inputRows(false)[1].text).toBe("title: set")
		ExpectFunction(ViewModel.inputRows(false)[1].isOk).toBe(true)
		ViewModel.onHydrationReadAdded("games", "42")
		ExpectFunction(ViewModel.hydrationText(false)).toContain("\"42\"")
	end)
	ItFunction("SHOULD draw a translation with the host's localized text", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), UiComponentSchema3 (upval), GetLocalizationStoreFunction (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval), renderPreview (upval)
		serve({
			["/templates?pageSize=100"] = ok({ templates = { (indexEntry("join-1", "PreviewJoin")) } }),
			["/templates/join-1/details"] = ok({
				template = {
					templateId = "join-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema3
				}
			}),
			["/template-id-mappings"] = ok({})
		})
		GetLocalizationStoreFunction().addStrings("en-us", { ["Preview.Join"] = "Join now" })
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ViewModel.onTemplateSelected("join-1")
		task.wait()
		ExpectFunction(renderPreview(ViewModel).queryByText("Join now")).never.toBeNil()
	end)
	ItFunction("SHOULD stop saying Loading when the picked template fetched but does not decode", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = ok({ templates = { (indexEntry("bad-1", "PreviewBad")) } }),
			["/templates/bad-1/details"] = ok({
				template = {
					templateId = "bad-1",
					status = "ACTIVE",
					uiComponentSchema = { text = 5 }
				}
			}),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ViewModel.onTemplateSelected("bad-1")
		task.wait()
		ExpectFunction(ViewModel.statusText(false)).toBe("Not rendered; see Errors")
		ExpectFunction(ViewModel.errors(false)[1].detail).toContain("bad-1")
	end)
	ItFunction("SHOULD own a control focus for each dropdown, so Back can close an open menu", function()
		-- upvalues: serve (upval), ok (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = ok({ templates = {} }),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		local DropdownFocusResult = ViewModel.dropdownFocus(false)
		local Environment = DropdownFocusResult.environment
		local RootRct = DropdownFocusResult.rootRct
		local Entry = DropdownFocusResult.entry
		local DisplayLocation = DropdownFocusResult.displayLocation
		ExpectFunction((typeof(Environment.instanceKey))).toBe("number")
		ExpectFunction(Environment.maxHeight).toBeGreaterThan(0)
		ExpectFunction(Environment.onMenuScroller).never.toBe(RootRct.onMenuScroller)
		ExpectFunction(Entry.onControlRef).never.toBe(DisplayLocation.onControlRef)
	end)
	ItFunction("SHOULD list a template that does not decode in the Errors", function()
		-- upvalues: serve (upval), ok (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = ok({ templates = {} }),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ViewModel.onTemplateTextCommitted("{\"notAComponent\":{}}")
		task.wait()
		local ErrorsResult = ViewModel.errors(false)
		ExpectFunction(#ErrorsResult).toBeGreaterThan(0)
		ExpectFunction(ErrorsResult[1].errorType).toBe("TemplateDecodeFailed")
		ExpectFunction(ErrorsResult[1].detail).toContain("no component")
	end)
	ItFunction("SHOULD offer the published mappings' display locations as dropdown choices, the global one last", function()
		-- upvalues: serve (upval), ok (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = ok({ templates = {} }),
			["/template-id-mappings"] = ok({
				displayLocationMappings = {
					Home = { componentTypeToTemplateId = {} },
					Charts = { componentTypeToTemplateId = {} },
					Global = { componentTypeToTemplateId = {} }
				}
			})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ExpectFunction(ViewModel.displayLocationChoices(false)).toEqual({
			{ id = "Charts", text = "Charts" },
			{ id = "Home", text = "Home" },
			{ id = "Global", text = "Global" }
		})
	end)
	ItFunction("SHOULD ask the server for the template owner's templates, and for all of them when the owner is empty", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		local ServeResult = serve({
			["/templates?pageSize=100"] = ok({ templates = { (indexEntry("all-1", "PreviewAll")) } }),
			["/templates?filter.templateOwnerId=7&pageSize=100"] = ok({ templates = { (indexEntry("mine-1", "PreviewMine")) } }),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ExpectFunction(ViewModel.templateIndex(false)[1].templateId).toBe("all-1")
		ViewModel.onTemplateOwnerIdChanged("7")
		task.wait()
		ExpectFunction(table.find(ServeResult(), "/templates?filter.templateOwnerId=7&pageSize=100")).never.toBeNil()
		ExpectFunction(ViewModel.templateIndex(false)[1].templateId).toBe("mine-1")
		ViewModel.onTemplateOwnerIdChanged("")
		task.wait()
		ExpectFunction(ViewModel.templateIndex(false)[1].templateId).toBe("all-1")
	end)
	ItFunction("SHOULD write the next override to the RCT last selected, falling back to the first one", function()
		-- upvalues: serve (upval), ok (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = ok({ templates = {} }),
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		ViewModel.onOverrideChanged("PreviewA", "t-a")
		ViewModel.onOverrideChanged("PreviewB", "t-b")
		ExpectFunction(ViewModel.activeRct(false)).toBe("PreviewA")
		ViewModel.onActiveRctSelected("PreviewB")
		ExpectFunction(ViewModel.activeRct(false)).toBe("PreviewB")
		ViewModel.onOverrideChanged("PreviewB", nil)
		ExpectFunction(ViewModel.activeRct(false)).toBe("PreviewA")
	end)
	ItFunction("SHOULD show the edit pane's tabs for the mode, the Errors tab counting the errors", function()
		-- upvalues: serve (upval), ok (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = {
				ok = false,
				status = 500,
				body = "{\"message\":\"Template service down\"}",
				headers = {}
			},
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		
		local function _()
			-- upvalues: ViewModel (copy)
			local List = {}
			
			for _, value in ViewModel.paneTabs(false) do
				table.insert(List, value.text)
			end
			return List
		end
		
		local List = {}
		
		for _, value in ViewModel.paneTabs(false) do
			table.insert(List, value.text)
		end
		ExpectFunction(List).toEqual({
			"Template",
			"Input",
			"Hydration",
			"Mappings",
			"Errors (1)"
		})
		ViewModel.onModeSelected("mock")
		local List1 = {}
		
		for _, value1 in ViewModel.paneTabs(false) do
			table.insert(List1, value1.text)
		end
		ExpectFunction(List1).toEqual({ "Page entries", "Hydration", "Mappings", "Errors (1)" })
	end)
	ItFunction("SHOULD read the host's design tokens, so a different token set gives the node a different value", function()
		-- upvalues: serve (upval), ok (upval), indexEntry (upval), UiComponentSchema4 (upval), GetStoreModule (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = ok({
				templates = { (indexEntry("radius-1", "PreviewRadius")) }
			}),
			["/templates/radius-1/details"] = ok({
				template = {
					templateId = "radius-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema4
				}
			}),
			["/template-id-mappings"] = ok({})
		})
		local StoreModule = GetStoreModule()
		local GetTokensFunction = StoreModule.getTokens
		
		local function radiusWithPaddingSmall(Small)
			-- upvalues: StoreModule (copy), GetTokensFunction (copy), Callback (upval), SduiTemplatePreview (upval)
			function StoreModule.getTokens(p1)
				-- upvalues: GetTokensFunction (upval), Small (copy)
				local Copy = table.clone((GetTokensFunction(p1)))
				Copy.Padding = table.clone(Copy.Padding)
				Copy.Padding.Small = Small
				
				return Copy
			end
			
			local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
			task.wait()
			ViewModel.onTemplateSelected("radius-1")
			task.wait()
			
			return ViewModel.previewRoot(false).props(false).cornerRadius
		end
		
		local RadiusWithPaddingSmallResult = radiusWithPaddingSmall(3)
		local RadiusWithPaddingSmallResult1 = radiusWithPaddingSmall(11)
		StoreModule.getTokens = GetTokensFunction
		ExpectFunction(RadiusWithPaddingSmallResult).toEqual(UDim.new(0, 3))
		ExpectFunction(RadiusWithPaddingSmallResult1).toEqual(UDim.new(0, 11))
	end)
	ItFunction("SHOULD show a failed request as its HTTP code and message in the Errors", function()
		-- upvalues: serve (upval), ok (upval), Callback (upval), SduiTemplatePreview (upval), ExpectFunction (upval)
		serve({
			["/templates?pageSize=100"] = {
				ok = false,
				status = 500,
				body = "{\"message\":\"Template service down\"}",
				headers = {}
			},
			["/template-id-mappings"] = ok({})
		})
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		local ErrorsResult = ViewModel.errors(false)
		ExpectFunction(#ErrorsResult).toBeGreaterThan(0)
		ExpectFunction(ErrorsResult[1].errorType).toBe("SourceFetchFailed")
		ExpectFunction(ErrorsResult[1].detail).toContain("HTTP 500")
		ExpectFunction(ErrorsResult[1].detail).toContain("Template service down")
		ExpectFunction(ViewModel.templateIndex(false)).toEqual({})
	end)
end)