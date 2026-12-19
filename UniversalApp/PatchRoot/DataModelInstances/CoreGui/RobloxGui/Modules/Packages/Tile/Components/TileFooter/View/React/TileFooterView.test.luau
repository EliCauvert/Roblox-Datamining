local Parent = script:FindFirstAncestor("Tile").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ReactResult = require(Parent.Tile.Components.TileFooter).react()
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
ItFunction("SHOULD keep the right icon inside the tile when the left text is long", function()
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), ExpectFunction (copy)
	Callback()
	local RightIconByTestId = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Tile = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(74, 40) }, {
			Footer = TypedReactModule.createElement(ReactResult, {
				leftText = "A very long rating text that cannot fit in the tile",
				rightText = "1.2K",
				rightIconComponent = TypedReactModule.createElement("Frame", {
					[TypedReactModule.Tag] = "data-testid=RightIcon",
					Size = UDim2.fromOffset(12, 12),
					LayoutOrder = 3
				}),
				size = UDim2.new(1, 0, 0, 20),
				automaticSize = Enum.AutomaticSize.None
			})
		})
	})).getByTestId("RightIcon")
	ExpectFunction(RightIconByTestId.AbsolutePosition.X + RightIconByTestId.AbsoluteSize.X).toBeLessThanOrEqual(74)
end)
ItFunction("SHOULD span its parent when it has a flex text and no given size, and fit its content without one", function()
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), ExpectFunction (copy)
	Callback()
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Parent = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(74, 40) }, {
			WithFlexText = TypedReactModule.createElement(ReactResult, {
				testId = "WithFlexText",
				leftText = "91%",
				rightText = "6K"
			}),
			Interactive = TypedReactModule.createElement(ReactResult, {
				testId = "Interactive",
				leftText = "91%",
				rightText = "6K",
				onActivated = function() end
			}),
			WithoutFlexText = TypedReactModule.createElement(ReactResult, {
				testId = "WithoutFlexText",
				leftText = "91%",
				leftIconComponent = TypedReactModule.createElement("Frame", { LayoutOrder = 1, Size = UDim2.fromOffset(12, 12) })
			})
		})
	}))
	local WithoutFlexTextByTestId = RenderResult.getByTestId("WithoutFlexText")
	ExpectFunction(RenderResult.getByTestId("WithFlexText").AbsoluteSize.X).toBe(74)
	ExpectFunction(RenderResult.getByTestId("Interactive").AbsoluteSize.X).toBe(74)
	ExpectFunction(WithoutFlexTextByTestId.AbsoluteSize.X).toBeLessThan(74)
end)
ItFunction("SHOULD keep an automatic width when it is given a size and no automaticSize", function()
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), ExpectFunction (copy)
	Callback()
	local FooterByTestId = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Parent = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(74, 40) }, {
			Footer = TypedReactModule.createElement(ReactResult, {
				testId = "Footer",
				leftText = "91%",
				rightText = "6K",
				size = UDim2.new(0, 0, 0, 20)
			})
		})
	})).getByTestId("Footer")
	ExpectFunction(FooterByTestId.AutomaticSize).toBe(Enum.AutomaticSize.X)
	ExpectFunction(FooterByTestId.AbsoluteSize.X).toBeGreaterThan(0)
end)
ItFunction("SHOULD keep its texts whole beside a short title in the tile's hover layout next to a play button", function()
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), ExpectFunction (copy)
	Callback()
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Tile = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(148, 80) }, {
			Content = TypedReactModule.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}, {
				UIListLayout = TypedReactModule.createElement("UIListLayout", {
					HorizontalFlex = Enum.UIFlexAlignment.None,
					SortOrder = Enum.SortOrder.Name,
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Bottom
				}),
				LeftContent = TypedReactModule.createElement("Frame", {
					[TypedReactModule.Tag] = "data-testid=LeftContent",
					Size = UDim2.new(0, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.XY
				}, {
					UIFlexItem = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink }),
					UIListLayout = TypedReactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Vertical,
						SortOrder = Enum.SortOrder.Name,
						HorizontalFlex = Enum.UIFlexAlignment.Fill
					}),
					["1_Title"] = TypedReactModule.createElement("TextLabel", {
						Text = "Obby",
						Size = UDim2.new(1, 0, 0, 20),
						AutomaticSize = Enum.AutomaticSize.X
					}),
					["2_Footer"] = TypedReactModule.createElement(ReactResult, { testId = "Footer", leftText = "91%", rightText = "6.2K" })
				}),
				RightContent = TypedReactModule.createElement("Frame", {
					[TypedReactModule.Tag] = "data-testid=PlayButton",
					Size = UDim2.fromOffset(40, 40)
				})
			})
		})
	}))
	local FooterByTestId = RenderResult.getByTestId("Footer")
	local LeftContentByTestId = RenderResult.getByTestId("LeftContent")
	local PlayButtonByTestId = RenderResult.getByTestId("PlayButton")
	local _4RightText = FooterByTestId:FindFirstChild("4_RightText")
	ExpectFunction(FooterByTestId:FindFirstChild("2_LeftText").TextFits).toBe(true)
	ExpectFunction(_4RightText.TextFits).toBe(true)
	ExpectFunction(_4RightText.AbsolutePosition.X + _4RightText.AbsoluteSize.X).toBeLessThanOrEqual(LeftContentByTestId.AbsolutePosition.X + LeftContentByTestId.AbsoluteSize.X)
	ExpectFunction(LeftContentByTestId.AbsolutePosition.X + LeftContentByTestId.AbsoluteSize.X).toBeLessThanOrEqual(PlayButtonByTestId.AbsolutePosition.X)
	ExpectFunction(PlayButtonByTestId.AbsolutePosition.X + PlayButtonByTestId.AbsoluteSize.X).toBeLessThanOrEqual(148)
end)