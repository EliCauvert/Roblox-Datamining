local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local Callback = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local HeaderBarIconButtonViewModule = require(script.Parent.HeaderBarIconButtonView)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local IconName = FoundationModule.Enums.IconName

local function render(p1)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), HeaderBarIconButtonViewModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(200, 100)
		}, {
			Button = TypedReactModule.createElement(HeaderBarIconButtonViewModule, p1)
		})
	}))
end

local function pressed() end

local function _(Frame: Frame)
	return Frame.AbsolutePosition + Frame.AbsoluteSize / 2
end

local _ = function(Frame: Frame): Vector2
	return Frame.AbsolutePosition + Vector2.new(0, Frame.AbsoluteSize.Y)
end

DescribeFunction("HeaderBarIconButton", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), render (copy), IconName (copy), pressed (copy), ExpectFunction (copy), Callback (copy), Callback1 (copy), TypedReactModule (copy), FoundationModule (copy), HeaderBarIconButtonViewModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("draws a circular Foundation IconButton with the icon and testId", function()
		-- upvalues: render (upval), IconName (upval), pressed (upval), ExpectFunction (upval), Callback (upval)
		local RenderResult = render({
			testId = "--topbar-button-search",
			icon = IconName.MagnifyingGlass,
			onActivated = pressed
		})
		local TopbarButtonSearchByTestId = RenderResult.getByTestId("--topbar-button-search")
		ExpectFunction(RenderResult.getByTestId("--topbar-button-search--icon").Text).toBe(IconName.MagnifyingGlass)
		Callback(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), TopbarButtonSearchByTestId (copy)
			local TopbarButtonSearchCornerRadiusByTestId = RenderResult.getByTestId("--topbar-button-search--corner-radius")
			ExpectFunction(TopbarButtonSearchByTestId.AbsoluteSize.Y > 0).toBe(true)
			ExpectFunction(TopbarButtonSearchByTestId.AbsoluteSize.Y <= TopbarButtonSearchCornerRadiusByTestId.CornerRadius.Offset * 2).toBe(true)
		end)
		ExpectFunction(RenderResult.queryByTestId("--foundation-status-indicator")).toBeNil()
	end)
	ItFunction("keeps Foundation's default testId when none is given", function()
		-- upvalues: render (upval), IconName (upval), pressed (upval), ExpectFunction (upval)
		ExpectFunction(render({ icon = IconName.Bell, onActivated = pressed }).getByTestId("--foundation-icon-button--icon").Text).toBe(IconName.Bell)
	end)
	ItFunction("calls onActivated when pressed", function()
		-- upvalues: render (upval), IconName (upval), Callback1 (upval), ExpectFunction (upval)
		local Count = 0
		Callback1(render({
			icon = IconName.Bell,
			onActivated = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		}).getByTestId("--foundation-icon-button"))
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("shows a count badge with the count, 99+ past 99, and nothing at 0, its corner on the centre", function()
		-- upvalues: TypedReactModule (upval), render (upval), IconName (upval), pressed (upval), ExpectFunction (upval), Callback (upval), ReactTestingLibraryModule (upval)
		local Binding, Binding2 = TypedReactModule.createBinding(5)
		local RenderResult = render({
			icon = IconName.Bell,
			onActivated = pressed,
			badge = { kind = "count", count = Binding }
		})
		local FoundationStatusIndicatorByTestId = RenderResult.getByTestId("--foundation-status-indicator")
		ExpectFunction(FoundationStatusIndicatorByTestId.Visible).toBe(true)
		ExpectFunction(RenderResult.getByText("5")).toBeDefined()
		Callback(function()
			-- upvalues: ExpectFunction (upval), FoundationStatusIndicatorByTestId (copy), RenderResult (copy)
			local FoundationIconButtonByTestId = RenderResult.getByTestId("--foundation-icon-button")
			ExpectFunction(FoundationStatusIndicatorByTestId.AbsolutePosition + Vector2.new(0, FoundationStatusIndicatorByTestId.AbsoluteSize.Y)).toEqual(FoundationIconButtonByTestId.AbsolutePosition + FoundationIconButtonByTestId.AbsoluteSize / 2)
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Binding2 (copy)
			Binding2(120)
		end)
		ExpectFunction(RenderResult.getByText("99+")).toBeDefined()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Binding2 (copy)
			Binding2(0)
		end)
		ExpectFunction(FoundationStatusIndicatorByTestId.Visible).toBe(false)
	end)
	ItFunction("keeps the count badge following its count after the button re-renders", function()
		-- upvalues: TypedReactModule (upval), render (upval), IconName (upval), pressed (upval), FoundationModule (upval), HeaderBarIconButtonViewModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local Binding, Binding2 = TypedReactModule.createBinding(5)
		local Badge = { kind = "count", count = Binding }
		local RenderResult = render({
			icon = IconName.Bell,
			onActivated = pressed,
			badge = Badge
		})
		RenderResult.rerender(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Root = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(200, 100)
			}, {
				Button = TypedReactModule.createElement(HeaderBarIconButtonViewModule, {
					layoutOrder = 2,
					icon = IconName.Bell,
					onActivated = pressed,
					badge = Badge
				})
			})
		}))
		local FoundationStatusIndicatorByTestId = RenderResult.getByTestId("--foundation-status-indicator")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Binding2 (copy)
			Binding2(0)
		end)
		ExpectFunction(FoundationStatusIndicatorByTestId.Visible).toBe(false)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Binding2 (copy)
			Binding2(3)
		end)
		ExpectFunction(FoundationStatusIndicatorByTestId.Visible).toBe(true)
		ExpectFunction(RenderResult.getByText("3")).toBeDefined()
	end)
	ItFunction("shows a dot badge with no number, Size_50 right of and above the centre", function()
		-- upvalues: TypedReactModule (upval), render (upval), IconName (upval), pressed (upval), ExpectFunction (upval), Callback (upval)
		local RenderResult = render({
			icon = IconName.Robux,
			onActivated = pressed,
			badge = {
				kind = "dot",
				visible = TypedReactModule.createBinding(true)
			}
		})
		local FoundationStatusIndicatorByTestId = RenderResult.getByTestId("--foundation-status-indicator")
		ExpectFunction(RenderResult.queryByTestId("--foundation-status-indicator--text")).toBeNil()
		Callback(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), FoundationStatusIndicatorByTestId (copy)
			local FoundationIconButtonByTestId = RenderResult.getByTestId("--foundation-icon-button")
			ExpectFunction(FoundationStatusIndicatorByTestId.AbsolutePosition + Vector2.new(0, FoundationStatusIndicatorByTestId.AbsoluteSize.Y)).toEqual(FoundationIconButtonByTestId.AbsolutePosition + FoundationIconButtonByTestId.AbsoluteSize / 2 + Vector2.new(2, -2))
		end)
	end)
	ItFunction("hides the dot badge while its visibility binding is false and shows it when it turns true", function()
		-- upvalues: TypedReactModule (upval), render (upval), IconName (upval), pressed (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local Binding, Binding2 = TypedReactModule.createBinding(false)
		local FoundationStatusIndicatorByTestId = render({
			icon = IconName.Robux,
			onActivated = pressed,
			badge = { kind = "dot", visible = Binding }
		}).getByTestId("--foundation-status-indicator")
		ExpectFunction(FoundationStatusIndicatorByTestId.Visible).toBe(false)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Binding2 (copy)
			Binding2(true)
		end)
		ExpectFunction(FoundationStatusIndicatorByTestId.Visible).toBe(true)
	end)
end)