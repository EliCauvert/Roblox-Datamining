local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local UserInfoHeaderWidgetSampleModule = require(Parent.Dev.UserInfoHeaderWidgetDev.UserInfoHeaderWidgetSample)
local UserInfoHeaderWidgetModule = require(Components.UserInfoHeaderWidget)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value:Destroy()
	end
	table.clear(List)
end)

local function mount(ViewModel, XOffset)
	-- upvalues: List (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), UserInfoHeaderWidgetModule (copy), WaitForLayoutModule (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(500, 200)
	Frame.BackgroundTransparency = 1
	Frame.Parent = ScreenGui
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(500, 200),
			BackgroundTransparency = 1,
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			Slot = TypedReactModule.createElement(FoundationModule.View, {
				tag = "row align-x-right align-y-center gap-small data-testid=Slot",
				Size = UDim2.fromOffset(XOffset, 40)
			}, {
				Other = TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 2, Size = UDim2.fromOffset(40, 40) }),
				View = TypedReactModule.createElement(UserInfoHeaderWidgetModule.react(), { viewModel = ViewModel })
			})
		})
	}), { container = Frame })
	WaitForLayoutModule((RenderResult.getByTestId("Root")))
	
	return RenderResult
end

ItFunction("draws nothing without a name", function()
	-- upvalues: UserInfoHeaderWidgetSampleModule (copy), ConstantGetterModule (copy), mount (copy), ExpectFunction (copy)
	local UserInfoHeaderWidgetSampleModuleResult = UserInfoHeaderWidgetSampleModule()
	UserInfoHeaderWidgetSampleModuleResult.displayName = ConstantGetterModule(nil)
	ExpectFunction(mount(UserInfoHeaderWidgetSampleModuleResult, 400).queryByTestId("--topbar-user-info")).toBeNil()
end)
ItFunction("draws the headshot alone in its avatar form: no name, no marks, no wider than the headshot", function()
	-- upvalues: UserInfoHeaderWidgetSampleModule (copy), ConstantGetterModule (copy), mount (copy), ExpectFunction (copy)
	local UserInfoHeaderWidgetSampleModuleResult = UserInfoHeaderWidgetSampleModule()
	UserInfoHeaderWidgetSampleModuleResult.isAvatarOnly = ConstantGetterModule(true)
	UserInfoHeaderWidgetSampleModuleResult.isVerified = ConstantGetterModule(true)
	UserInfoHeaderWidgetSampleModuleResult.isRobloxSubscriber = ConstantGetterModule(true)
	local MountResult = mount(UserInfoHeaderWidgetSampleModuleResult, 400)
	local TopbarUserInfoByTestId = MountResult.getByTestId("--topbar-user-info")
	ExpectFunction(TopbarUserInfoByTestId.AbsoluteSize.X).toBe(MountResult.getByTestId("--topbar-user-info-thumbnail").AbsoluteSize.X)
	ExpectFunction(MountResult.queryByText("Builderman")).toBeNil()
	ExpectFunction(#TopbarUserInfoByTestId:GetChildren()).toBe(1)
end)
ItFunction("keeps its width in a slot that holds it", function()
	-- upvalues: UserInfoHeaderWidgetSampleModule (copy), ConstantGetterModule (copy), mount (copy), ExpectFunction (copy)
	local UserInfoHeaderWidgetSampleModuleResult = UserInfoHeaderWidgetSampleModule()
	UserInfoHeaderWidgetSampleModuleResult.width = ConstantGetterModule(200)
	ExpectFunction(mount(UserInfoHeaderWidgetSampleModuleResult, 400).getByTestId("--topbar-user-info").AbsoluteSize.X).toBe(200)
end)
ItFunction("shrinks with a slot narrower than its width, ending inside the slot, so the name truncates", function()
	-- upvalues: UserInfoHeaderWidgetSampleModule (copy), ConstantGetterModule (copy), mount (copy), ExpectFunction (copy)
	local UserInfoHeaderWidgetSampleModuleResult = UserInfoHeaderWidgetSampleModule()
	UserInfoHeaderWidgetSampleModuleResult.width = ConstantGetterModule(288)
	UserInfoHeaderWidgetSampleModuleResult.displayName = ConstantGetterModule("A Rather Long Display Name Indeed Truly")
	local MountResult = mount(UserInfoHeaderWidgetSampleModuleResult, 200)
	local SlotByTestId = MountResult.getByTestId("Slot")
	local TopbarUserInfoByTestId = MountResult.getByTestId("--topbar-user-info")
	ExpectFunction(TopbarUserInfoByTestId.AbsoluteSize.X < 288).toBe(true)
	ExpectFunction(SlotByTestId.AbsolutePosition.X <= TopbarUserInfoByTestId.AbsolutePosition.X).toBe(true)
	ExpectFunction(TopbarUserInfoByTestId.AbsolutePosition.X + TopbarUserInfoByTestId.AbsoluteSize.X <= SlotByTestId.AbsolutePosition.X + SlotByTestId.AbsoluteSize.X).toBe(true)
end)
ItFunction("draws no hover layer, as lua-apps' NameBadge has none", function()
	-- upvalues: UserInfoHeaderWidgetSampleModule (copy), mount (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local TopbarUserInfoByTestId = mount(UserInfoHeaderWidgetSampleModule(), 400).getByTestId("--topbar-user-info")
	local list = {
		TopbarUserInfoByTestId.BackgroundColor3,
		TopbarUserInfoByTestId.BackgroundTransparency
	}
	ReactTestingLibraryModule.act(function()
		-- upvalues: ReactTestingLibraryModule (upval), TopbarUserInfoByTestId (copy)
		ReactTestingLibraryModule.fireEvent.mouseEnter(TopbarUserInfoByTestId)
	end)
	ExpectFunction({
		TopbarUserInfoByTestId.BackgroundColor3,
		TopbarUserInfoByTestId.BackgroundTransparency
	}).toEqual(list)
end)
ItFunction("takes a pill focus cursor, not the default rounded rectangle", function()
	-- upvalues: UserInfoHeaderWidgetSampleModule (copy), mount (copy), ExpectFunction (copy)
	local TopbarUserInfoByTestId = mount(UserInfoHeaderWidgetSampleModule(), 400).getByTestId("--topbar-user-info")
	local SelectionImageObject = TopbarUserInfoByTestId.SelectionImageObject
	ExpectFunction(SelectionImageObject).never.toBeNil()
	local UICorner = SelectionImageObject:FindFirstChild("UICorner")
	ExpectFunction(UICorner).never.toBeNil()
	local OffsetRatio = SelectionImageObject.Size.X.Offset / 2
	ExpectFunction(OffsetRatio).toBe(3)
	ExpectFunction(SelectionImageObject.Position).toEqual(UDim2.fromOffset(-OffsetRatio, -OffsetRatio))
	ExpectFunction(SelectionImageObject.Size).toEqual(UDim2.new(1, OffsetRatio * 2, 1, OffsetRatio * 2))
	ExpectFunction(TopbarUserInfoByTestId.AbsoluteSize.Y / 2 + OffsetRatio <= UICorner.CornerRadius.Offset).toBe(true)
end)
ItFunction("draws the verified and subscriber marks only when its form shows them", function()
	-- upvalues: UserInfoHeaderWidgetSampleModule (copy), ConstantGetterModule (copy), mount (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	local UserInfoHeaderWidgetSampleModuleResult = UserInfoHeaderWidgetSampleModule()
	UserInfoHeaderWidgetSampleModuleResult.isVerified = ConstantGetterModule(true)
	UserInfoHeaderWidgetSampleModuleResult.isRobloxSubscriber = ConstantGetterModule(true)
	local TopbarUserInfoByTestId = mount(UserInfoHeaderWidgetSampleModuleResult, 400).getByTestId("--topbar-user-info")
	ExpectFunction(#TopbarUserInfoByTestId:GetChildren() >= 4).toBe(true)
	local Count = #TopbarUserInfoByTestId:GetChildren()
	ReactTestingLibraryModule.cleanup()
	UserInfoHeaderWidgetSampleModuleResult.showMarks = ConstantGetterModule(false)
	ExpectFunction(#mount(UserInfoHeaderWidgetSampleModuleResult, 400).getByTestId("--topbar-user-info"):GetChildren() < Count).toBe(true)
end)