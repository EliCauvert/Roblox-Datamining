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

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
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
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Parent (copy), ExpectFunction (copy), SduiTextModule (copy)
	local function rendersOnChange(SduiImageModule, Image, p1, p2, p3): number
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), ReactTestingLibraryModule (upval)
		local CreateElementFunction = TypedReactModule.createElement
		local Count = 0
		
		function TypedReactModule.createElement(p4, ...)
			-- upvalues: Image (copy), Count (ref), CreateElementFunction (copy)
			if p4 == Image then
				Count += 1
			end
			return CreateElementFunction(p4, ...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), SduiImageModule (copy), p1 (copy), ReactTestingLibraryModule (upval), p2 (copy), Count (ref), p3 (copy)
			local function subject(p4)
				-- upvalues: TypedReactModule (upval), FoundationModule (upval), SduiImageModule (upval), p1 (upval)
				return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
					Subject = TypedReactModule.createElement(SduiImageModule, { [p1] = p4, testId = "subject" })
				})
			end
			
			local RenderResult = ReactTestingLibraryModule.render(subject(p2))
			Count = 0
			RenderResult.rerender(subject(p3))
		end)
		TypedReactModule.createElement = CreateElementFunction
		
		if not Success then
			error(Result, 0)
		end
		return Count
	end
	
	ItFunction("SHOULD render the Image once for a new image, as lua-apps' SduiImage does", function()
		-- upvalues: Parent (upval), rendersOnChange (copy), FoundationModule (upval), ExpectFunction (upval)
		local Image = rendersOnChange(require(Parent.SduiFoundation.Generated.View.React.Components.SduiImage), FoundationModule.Image, "image", "rbxassetid://1", "rbxassetid://2")
		ExpectFunction(Image).toBeGreaterThan(0)
		ExpectFunction(Image).toBeLessThanOrEqual(1)
	end)
	ItFunction("SHOULD render the Text once for a new text, no more than lua-apps' wrapper-driven 1", function()
		-- upvalues: rendersOnChange (copy), SduiTextModule (upval), FoundationModule (upval), ExpectFunction (upval)
		local Text = rendersOnChange(SduiTextModule, FoundationModule.Text, "text", "one", "two")
		ExpectFunction(Text).toBeGreaterThan(0)
		ExpectFunction(Text).toBeLessThanOrEqual(1)
	end)
end)
DescribeFunction("generated SduiButton cost", function()
	-- upvalues: ItFunction (copy), Parent (copy), TypedReactModule (copy), FoundationModule (copy), render (copy), ExpectFunction (copy)
	ItFunction("SHOULD render no more at mount than lua-apps' SduiButton (1)", function()
		-- upvalues: Parent (upval), TypedReactModule (upval), FoundationModule (upval), render (upval), ExpectFunction (upval)
		local SduiButtonModule = require(Parent.SduiFoundation.Generated.View.React.Components.SduiButton)
		local CreateElementFunction = TypedReactModule.createElement
		local Count = 0
		
		function TypedReactModule.createElement(SduiCardModule, ...)
			-- upvalues: FoundationModule (upval), Count (ref), CreateElementFunction (copy)
			if SduiCardModule == FoundationModule.Button then
				Count += 1
			end
			return CreateElementFunction(SduiCardModule, ...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: render (upval), TypedReactModule (upval), FoundationModule (upval), SduiButtonModule (copy)
			render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Button = TypedReactModule.createElement(SduiButtonModule, { text = "Go", testId = "button" })
			}))
		end)
		TypedReactModule.createElement = CreateElementFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(Count).toBeGreaterThan(0)
		ExpectFunction(Count).toBeLessThanOrEqual(1)
	end)
end)