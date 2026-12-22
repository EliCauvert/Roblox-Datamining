local React = script:FindFirstAncestor("React")
local Parent = React.Parent.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy)
	Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
end)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local SduiCardModule = require(React.Components.SduiCard)
local SduiChipModule = require(React.Components.SduiChip)
local SduiIconButtonModule = require(React.Components.SduiIconButton)
local SduiTextModule = require(Parent.SduiFoundation.Generated.View.React.Components.SduiText)
local SduiIconModule = require(Parent.SduiFoundation.Generated.View.React.Components.SduiIcon)

local function render(Element)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, { Subject = Element }))
end

local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), ReactTestingLibraryModule (copy)
	for _, value in List do
		value.stop()
	end
	table.clear(List)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("SduiCard", function()
	-- upvalues: ItFunction (copy), Jest (copy), render (copy), TypedReactModule (copy), SduiCardModule (copy), ExpectFunction (copy), Callback1 (copy), ReactTestingLibraryModule (copy), FindLayoutShiftModule (copy), FoundationModule (copy)
	ItFunction("SHOULD show title, description and CTA, and fire the CTA once", function()
		-- upvalues: Jest (upval), render (upval), TypedReactModule (upval), SduiCardModule (upval), ExpectFunction (upval), Callback1 (upval)
		local FnResult = Jest.fn()
		local RenderResult = render(TypedReactModule.createElement(SduiCardModule, {
			titleText = "Card title",
			descriptionText = "Card description",
			ctaText = "Go",
			image = "rbxassetid://1",
			ctaOnActivated = FnResult
		}))
		ExpectFunction(RenderResult.queryByText("Card title")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Card description")).never.toBeNil()
		Callback1(RenderResult.getByText("Go"))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD render no CTA without ctaText", function()
		-- upvalues: render (upval), TypedReactModule (upval), SduiCardModule (upval), ExpectFunction (upval)
		ExpectFunction(render(TypedReactModule.createElement(SduiCardModule, {
			titleText = "Card title",
			image = "rbxassetid://1",
			testId = "card"
		})).queryByTestId("card--cta")).toBeNil()
	end)
	ItFunction("SHOULD crop the image unless imageScaleType says otherwise", function()
		-- upvalues: render (upval), TypedReactModule (upval), SduiCardModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		ExpectFunction(render(TypedReactModule.createElement(SduiCardModule, { titleText = "Card title", image = "rbxassetid://1" })).container:FindFirstChild("ImageSection", true).ScaleType).toBe(Enum.ScaleType.Crop)
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(render(TypedReactModule.createElement(SduiCardModule, {
			titleText = "Card title",
			image = "rbxassetid://1",
			imageScaleType = Enum.ScaleType.Fit
		})).container:FindFirstChild("ImageSection", true).ScaleType).toBe(Enum.ScaleType.Fit)
	end)
	ItFunction("SHOULD draw the image at the content's height on the first frame, at every width", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiCardModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local v1 = nil
		ExpectFunction(FindLayoutShiftModule(function(XOffset)
			-- upvalues: ScreenGui (copy), v1 (ref), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiCardModule (upval)
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(XOffset, 400)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			v1 = Frame
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Card = TypedReactModule.createElement(SduiCardModule, {
					titleText = "Card title",
					descriptionText = "A description long enough to wrap onto several lines in a narrow card",
					ctaText = "Go",
					image = "rbxassetid://1",
					ctaOnActivated = function() end
				})
			}), { container = Frame })
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act
		})).toEqual({})
		local Object = v1
		local ImageSection = Object:FindFirstChild("ImageSection", true)
		ExpectFunction(ImageSection.AbsoluteSize.Y).toBe(Object:FindFirstChild("ContentSection", true).AbsoluteSize.Y)
		ExpectFunction(ImageSection.AbsoluteSize.Y > 0).toBe(true)
		ScreenGui:Destroy()
	end)
	ItFunction("SHOULD run the background action when the card is clicked", function()
		-- upvalues: Jest (upval), render (upval), TypedReactModule (upval), SduiCardModule (upval), Callback1 (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		Callback1(render(TypedReactModule.createElement(SduiCardModule, {
			titleText = "Card title",
			image = "rbxassetid://1",
			testId = "--sdui-card",
			backgroundOnActivated = FnResult
		})).getByTestId("--sdui-card"))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
end)
DescribeFunction("SduiChip", function()
	-- upvalues: ItFunction (copy), render (copy), TypedReactModule (copy), SduiChipModule (copy), FoundationModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD draw a legacy leading icon as the leading accessory", function()
		-- upvalues: render (upval), TypedReactModule (upval), SduiChipModule (upval), FoundationModule (upval), ExpectFunction (upval)
		local RenderResult = render(TypedReactModule.createElement(SduiChipModule, {
			text = "Chip",
			leadingIconName = tostring(FoundationModule.Enums.IconName.Star)
		}))
		ExpectFunction(RenderResult.queryByText("Chip")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("--foundation-chip--leading-accessory")).never.toBeNil()
	end)
end)
DescribeFunction("SduiIconButton", function()
	-- upvalues: ItFunction (copy), render (copy), TypedReactModule (copy), SduiIconButtonModule (copy), ExpectFunction (copy), FoundationModule (copy)
	ItFunction("SHOULD render nothing without an icon", function()
		-- upvalues: render (upval), TypedReactModule (upval), SduiIconButtonModule (upval), ExpectFunction (upval), FoundationModule (upval)
		ExpectFunction(render(TypedReactModule.createElement(SduiIconButtonModule, { testId = "icon-button" })).queryByTestId("icon-button")).toBeNil()
		ExpectFunction(render(TypedReactModule.createElement(SduiIconButtonModule, {
			testId = "shown-icon-button",
			icon = { name = tostring(FoundationModule.Enums.IconName.Star) }
		})).queryByTestId("shown-icon-button")).never.toBeNil()
	end)
end)
DescribeFunction("generated SduiText and SduiIcon", function()
	-- upvalues: TypedReactModule (copy), ItFunction (copy), render (copy), SduiTextModule (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), SduiIconModule (copy), FoundationModule (copy)
	local function child()
		-- upvalues: TypedReactModule (upval)
		return TypedReactModule.createElement("Frame", { Name = "PassedChild" })
	end
	
	ItFunction("SHOULD render a child element passed as children", function()
		-- upvalues: render (upval), TypedReactModule (upval), SduiTextModule (upval), child (copy), ExpectFunction (upval), ReactTestingLibraryModule (upval), SduiIconModule (upval), FoundationModule (upval)
		ExpectFunction(render(TypedReactModule.createElement(SduiTextModule, { text = "Hello" }, child())).container:FindFirstChild("PassedChild", true)).never.toBeNil()
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(render(TypedReactModule.createElement(SduiIconModule, { name = tostring(FoundationModule.Enums.IconName.Star) }, child())).container:FindFirstChild("PassedChild", true)).never.toBeNil()
	end)
	ItFunction("SHOULD render a non-selectable frame when selectable is false", function()
		-- upvalues: render (upval), TypedReactModule (upval), SduiTextModule (upval), ExpectFunction (upval)
		ExpectFunction(render(TypedReactModule.createElement(SduiTextModule, { text = "Hello", selectable = false, testId = "text" })).getByTestId("text").Selectable).toBe(false)
	end)
end)
DescribeFunction("generated SduiImage and SduiText cost", function()
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), MeasureMountModule (copy), ReactTestingLibraryModule (copy), List (copy), ItFunction (copy), Parent (copy), ExpectFunction (copy), SduiTextModule (copy)
	local function rendersOnChange(SduiImageModule, p1, p2, p3, p4)
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), List (upval)
		local function subject(p5)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), SduiImageModule (copy), p2 (copy)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Subject = TypedReactModule.createElement(SduiImageModule, { [p2] = p5, testId = "subject" })
			})
		end
		
		local RenderResult = nil
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: RenderResult (ref), ReactTestingLibraryModule (upval), subject (copy), p3 (copy)
			RenderResult = ReactTestingLibraryModule.render(subject(p3))
		end, { [p1] = p1 })
		table.insert(List, MeasureMountModuleResult)
		local Render = MeasureMountModuleResult.renders[p1] or 0
		RenderResult.rerender(subject(p4))
		MeasureMountModuleResult.stop()
		
		return (MeasureMountModuleResult.renders[p1] or 0) - Render
	end
	
	ItFunction("SHOULD render the Image once for a new image, as lua-apps' SduiImage does", function()
		-- upvalues: Parent (upval), rendersOnChange (copy), ExpectFunction (upval)
		local SduiImage = rendersOnChange(require(Parent.SduiFoundation.Generated.View.React.Components.SduiImage), "SduiImage", "image", "rbxassetid://1", "rbxassetid://2")
		ExpectFunction(SduiImage).toBeGreaterThan(0)
		ExpectFunction(SduiImage).toBeLessThanOrEqual(1)
	end)
	ItFunction("SHOULD render the Text once for a new text, no more than lua-apps' wrapper-driven 1", function()
		-- upvalues: rendersOnChange (copy), SduiTextModule (upval), ExpectFunction (upval)
		local SduiText = rendersOnChange(SduiTextModule, "SduiText", "text", "one", "two")
		ExpectFunction(SduiText).toBeGreaterThan(0)
		ExpectFunction(SduiText).toBeLessThanOrEqual(1)
	end)
end)
DescribeFunction("generated SduiButton cost", function()
	-- upvalues: ItFunction (copy), Parent (copy), MeasureMountModule (copy), render (copy), TypedReactModule (copy), FoundationModule (copy), List (copy), ExpectFunction (copy)
	ItFunction("SHOULD render no more at mount than lua-apps' SduiButton (1)", function()
		-- upvalues: Parent (upval), MeasureMountModule (upval), render (upval), TypedReactModule (upval), FoundationModule (upval), List (upval), ExpectFunction (upval)
		local SduiButtonModule = require(Parent.SduiFoundation.Generated.View.React.Components.SduiButton)
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: render (upval), TypedReactModule (upval), FoundationModule (upval), SduiButtonModule (copy)
			render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Button = TypedReactModule.createElement(SduiButtonModule, { text = "Go", testId = "button" })
			}))
		end, { SduiButton = "SduiButton" })
		table.insert(List, MeasureMountModuleResult)
		MeasureMountModuleResult.stop()
		local SduiButton = MeasureMountModuleResult.renders.SduiButton or 0
		ExpectFunction(SduiButton).toBeGreaterThan(0)
		ExpectFunction(SduiButton).toBeLessThanOrEqual(1)
	end)
end)