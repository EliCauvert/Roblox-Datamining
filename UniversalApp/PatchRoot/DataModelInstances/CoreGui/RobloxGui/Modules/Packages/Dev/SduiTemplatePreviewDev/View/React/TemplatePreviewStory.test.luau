local SduiTemplatePreviewDev = script:FindFirstAncestor("SduiTemplatePreviewDev")
local Parent = SduiTemplatePreviewDev.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CollectionService = game:GetService("CollectionService")
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactRobloxModule = require(Parent.ReactRoblox)
local StoryFrameModule = require(Parent.Dev.PageRuntimeDev.View.React.StoryFrame)
Jest.mock(Parent.RobloxAppHost.createRobloxAppHost, function()
	-- upvalues: CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy)
	return function(_)
		-- upvalues: CreateTestRobloxAppHostModule (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
		TestRobloxAppHostModule.transport = {
			request = function(_, Callback: (any) -> ())
				Callback({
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
local Story = require(SduiTemplatePreviewDev.Generated.Stories.View.React["TemplatePreview.story"]).story
local _Vector2 = Vector2.new(900, 700)
local UseOverlayResult = nil

local function OverlayProbe()
	-- upvalues: TypedFoundationHooksReactModule (copy), UseOverlayResult (ref)
	UseOverlayResult = TypedFoundationHooksReactModule.useOverlay()
	
	return nil
end

DescribeFunction("the TemplatePreview story in the storybook's frame", function()
	-- upvalues: AfterEachFunction (copy), _Vector2 (copy), ReactRobloxModule (copy), TypedReactModule (copy), StoryFrameModule (copy), Story (copy), OverlayProbe (copy), WaitForLayoutModule (copy), ItFunction (copy), CollectionService (copy), ExpectFunction (copy), UseOverlayResult (ref)
	local List = {}
	AfterEachFunction(function()
		-- upvalues: List (ref)
		for i = #List, 1, -1 do
			List[i]()
		end
		List = {}
	end)
	
	local function mountInPane()
		-- upvalues: _Vector2 (upval), ReactRobloxModule (upval), TypedReactModule (upval), StoryFrameModule (upval), Story (upval), OverlayProbe (upval), List (ref), WaitForLayoutModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y)
		Frame.BackgroundTransparency = 1
		Frame.Parent = ScreenGui
		local Root = ReactRobloxModule.createRoot(Frame)
		ReactRobloxModule.act(function()
			-- upvalues: Root (copy), TypedReactModule (upval), StoryFrameModule (upval), Story (upval), OverlayProbe (upval)
			Root:render(TypedReactModule.createElement(StoryFrameModule, nil, {
				Story = TypedReactModule.createElement(Story),
				Probe = TypedReactModule.createElement(OverlayProbe)
			}))
		end)
		table.insert(List, function()
			-- upvalues: ReactRobloxModule (upval), Root (copy), ScreenGui (copy)
			ReactRobloxModule.act(function()
				-- upvalues: Root (upval)
				Root:unmount()
			end)
			ScreenGui:Destroy()
		end)
		WaitForLayoutModule(Frame)
		
		return Frame
	end
	
	ItFunction("SHOULD give every scroller in the preview a drawn size", function()
		-- upvalues: mountInPane (copy), CollectionService (upval), ExpectFunction (upval)
		local MountInPaneResult = mountInPane()
		local List = {}
		local Count = 0
		
		for _, Frame in CollectionService:GetTagged("data-testid=--foundation-scroll-view") do
			if Frame:IsDescendantOf(MountInPaneResult) then
				Count += 1
				local AbsoluteSize = Frame.AbsoluteSize
				
				if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
					table.insert(List, `{Frame:GetFullName()} {AbsoluteSize}`)
				end
			end
		end
		ExpectFunction(Count).toBeGreaterThanOrEqual(2)
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("SHOULD portal Foundation's transients into the pane, never into CoreGui", function()
		-- upvalues: mountInPane (copy), ExpectFunction (upval), UseOverlayResult (upval)
		local MountInPaneResult = mountInPane()
		ExpectFunction(UseOverlayResult).never.toBeNil()
		ExpectFunction(UseOverlayResult and UseOverlayResult:IsDescendantOf(MountInPaneResult)).toBe(true)
		ExpectFunction(game:GetService("CoreGui"):FindFirstChild("FoundationOverlay")).toBeNil()
	end)
end)