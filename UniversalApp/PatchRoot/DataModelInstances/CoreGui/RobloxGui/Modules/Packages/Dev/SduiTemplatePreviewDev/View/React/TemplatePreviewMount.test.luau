local Parent = script:FindFirstAncestor("SduiTemplatePreviewDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local HttpService = game:GetService("HttpService")
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiTemplatePreviewViewModule = require(Parent.SduiTemplatePreview.View.React.SduiTemplatePreviewView)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)

local function ok(Input)
	-- upvalues: HttpService (copy)
	return {
		ok = true,
		status = 200,
		body = HttpService:JSONEncode(Input),
		headers = {}
	}
end

local v1 = nil
Jest.mock(Parent.PageRuntime.createViewModelParent, function()
	-- upvalues: v1 (ref), CreateViewModelParentModule (copy)
	return function(p1)
		-- upvalues: v1 (upval), CreateViewModelParentModule (upval)
		v1 = p1
		
		return CreateViewModelParentModule(p1)
	end
end)
local Config = {}
Jest.mock(Parent.RobloxAppHost.createRobloxAppHost, function()
	-- upvalues: CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), Config (ref)
	return function(_)
		-- upvalues: CreateTestRobloxAppHostModule (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), Config (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
		TestRobloxAppHostModule.transport = {
			request = function(p1, Callback: (any) -> ())
				-- upvalues: Config (upval)
				Callback(Config[string.sub(p1.url, 95)] or {
					ok = false,
					status = 404,
					body = "{\"message\":\"no route\"}",
					headers = {}
				})
				
				return function() end
			end
		}
		
		return TestRobloxAppHostModule
	end
end)
local TemplatePreviewMountModule = require(script.Parent.Parent.Parent.TemplatePreviewMount)

local function listOf(...)
	-- upvalues: ok (copy)
	local Templates = {}
	
	for _, TemplateId in { ... } do
		table.insert(Templates, {
			template = { status = "ACTIVE", templateId = TemplateId },
			robloxComponents = { TemplateId }
		})
	end
	return (ok({ templates = Templates }))
end

local function _(TemplateId, UiComponentSchema)
	-- upvalues: ok (copy)
	return (ok({
		template = {
			status = "ACTIVE",
			templateId = TemplateId,
			uiComponentSchema = UiComponentSchema
		}
	}))
end

local FeedItems = { itemList = { items = { { robloxComponent = "Row" } } } }
local UiComponentSchema = {
	verticalFeed = {
		shared = { componentType = 500 },
		props = {
			feedTopMargin = nil,
			feedItems = FeedItems,
			stickyItems = FeedItems
		}
	}
}
local UiComponentSchema1 = {
	text = {
		shared = { componentType = 202 },
		props = {
			text = { literal = "Row text" },
			tag = { literal = "auto-xy text-body-large content-default" }
		}
	}
}
DescribeFunction("TemplatePreviewMount", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), Config (ref), TemplatePreviewMountModule (copy), ItFunction (copy), listOf (copy), ok (copy), v1 (ref), ExpectFunction (copy), UiComponentSchema (copy), UiComponentSchema1 (copy), TypedReactModule (copy), FoundationModule (copy), SduiTemplatePreviewViewModule (copy)
	local List = {}
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), List (ref), Config (upval)
		ReactTestingLibraryModule.cleanup()
		
		for i = #List, 1, -1 do
			List[i]()
		end
		List = {}
		Config = {}
	end)
	
	local function _()
		-- upvalues: TemplatePreviewMountModule (upval), List (ref)
		return TemplatePreviewMountModule(function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end)
	end
	
	ItFunction("SHOULD give its ViewModel a page that follows the canvas width", function()
		-- upvalues: Config (upval), listOf (upval), ok (upval), TemplatePreviewMountModule (upval), List (ref), v1 (upval), ExpectFunction (upval)
		Config = {
			["/templates?pageSize=100"] = listOf(),
			["/template-id-mappings"] = ok({})
		}
		TemplatePreviewMountModule(function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end).onCanvasSizeChanged({ width = 320, height = nil })
		local Page = v1 and v1.page
		ExpectFunction(Page).never.toBeNil()
		ExpectFunction(Page and Page.contentWidth(false)).toBe(320)
		ExpectFunction(Page and Page.layoutStore.getContainerWidth(false)).toBe(320)
	end)
	ItFunction("SHOULD hand a previewed root feed's sticky header and top inset to the ViewModel for the View to draw", function()
		-- upvalues: Config (upval), listOf (upval), UiComponentSchema (upval), ok (upval), UiComponentSchema1 (upval), TemplatePreviewMountModule (upval), List (ref), ExpectFunction (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiTemplatePreviewViewModule (upval), v1 (upval)
		Config = {
			["/templates?pageSize=100"] = listOf("feed-1", "Row"),
			["/templates/feed-1/details"] = ok({
				template = {
					templateId = "feed-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema
				}
			}),
			["/templates/Row/details"] = ok({
				template = {
					templateId = "Row",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema1
				}
			}),
			["/template-id-mappings"] = ok({})
		}
		local TemplatePreviewMountModuleResult = TemplatePreviewMountModule(function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end)
		task.wait()
		TemplatePreviewMountModuleResult.onTemplateSelected("feed-1")
		task.wait()
		ExpectFunction(TemplatePreviewMountModuleResult.errors(false)).toEqual({})
		ExpectFunction(TemplatePreviewMountModuleResult.stickyHeader(false)).never.toBeNil()
		ExpectFunction(TemplatePreviewMountModuleResult.topInset(false)).toBeGreaterThan(0)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			View = TypedReactModule.createElement(SduiTemplatePreviewViewModule, { viewModel = TemplatePreviewMountModuleResult })
		}))
		ExpectFunction(#RenderResult.queryAllByText("Row text")).toBe(2)
		local Page = v1 and v1.page
		local ScrollingFrame = Page and Page.scrollStore.getScrollingFrame(false)
		ExpectFunction(ScrollingFrame).never.toBeNil()
		local Count = 0
		
		for _, value in RenderResult.queryAllByText("Row text") do
			if ScrollingFrame and value:IsDescendantOf(ScrollingFrame) then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD size the preview to its content unless a height is typed, and the sticky header to the typed width", function()
		-- upvalues: Config (upval), listOf (upval), UiComponentSchema (upval), ok (upval), UiComponentSchema1 (upval), TemplatePreviewMountModule (upval), List (ref), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiTemplatePreviewViewModule (upval), ExpectFunction (upval)
		Config = {
			["/templates?pageSize=100"] = listOf("feed-1", "Row"),
			["/templates/feed-1/details"] = ok({
				template = {
					templateId = "feed-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema
				}
			}),
			["/templates/Row/details"] = ok({
				template = {
					templateId = "Row",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema1
				}
			}),
			["/template-id-mappings"] = ok({})
		}
		local TemplatePreviewMountModuleResult = TemplatePreviewMountModule(function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end)
		task.wait()
		TemplatePreviewMountModuleResult.onTemplateSelected("feed-1")
		task.wait()
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			View = TypedReactModule.createElement(SduiTemplatePreviewViewModule, { viewModel = TemplatePreviewMountModuleResult })
		}))
		local PreviewFrameByTestId = RenderResult.getByTestId("PreviewFrame")
		ExpectFunction(PreviewFrameByTestId.AutomaticSize).toBe(Enum.AutomaticSize.Y)
		ExpectFunction(PreviewFrameByTestId.ClipsDescendants).toBe(true)
		ReactTestingLibraryModule.act(function()
			-- upvalues: TemplatePreviewMountModuleResult (copy)
			TemplatePreviewMountModuleResult.onCanvasSizeChanged({ width = 320, height = 300 })
		end)
		local PreviewFrameByTestId1 = RenderResult.getByTestId("PreviewFrame")
		ExpectFunction(PreviewFrameByTestId1.AutomaticSize).toBe(Enum.AutomaticSize.None)
		ExpectFunction(PreviewFrameByTestId1.ClipsDescendants).toBe(true)
		ExpectFunction(PreviewFrameByTestId1.Size).toEqual(UDim2.fromOffset(320, 300))
		ExpectFunction(RenderResult.getByTestId("StickyHeader").Size.X).toEqual(UDim.new(0, 320))
	end)
	ItFunction("SHOULD keep a throwing sticky item inside the preview's error boundary", function()
		-- upvalues: Config (upval), listOf (upval), UiComponentSchema (upval), ok (upval), UiComponentSchema1 (upval), TemplatePreviewMountModule (upval), List (ref), ExpectFunction (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiTemplatePreviewViewModule (upval)
		Config = {
			["/templates?pageSize=100"] = listOf("feed-1", "Row"),
			["/templates/feed-1/details"] = ok({
				template = {
					templateId = "feed-1",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema
				}
			}),
			["/templates/Row/details"] = ok({
				template = {
					templateId = "Row",
					status = "ACTIVE",
					uiComponentSchema = UiComponentSchema1
				}
			}),
			["/template-id-mappings"] = ok({})
		}
		local TemplatePreviewMountModuleResult = TemplatePreviewMountModule(function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end)
		task.wait()
		TemplatePreviewMountModuleResult.onTemplateSelected("feed-1")
		task.wait()
		ExpectFunction((TemplatePreviewMountModuleResult.stickyHeader(false))).never.toBeNil()
		local Count = 0
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			View = TypedReactModule.createElement(SduiTemplatePreviewViewModule, {
				viewModel = setmetatable({
					stickyHeader = function()
						return {
							component = {
								react = function()
									return function()
										error("sticky boom")
									end
								end
							},
							viewModel = {}
						}
					end,
					onRenderFailed = function()
						-- upvalues: Count (ref)
						Count += 1
					end
				}, { __index = TemplatePreviewMountModuleResult })
			})
		}))
		ExpectFunction(Count).toBeGreaterThan(0)
	end)
end)