local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local FoundationImagesModule = require(Parent.FoundationImages)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TextIconRowViewModule = require(Components.TextIconRow.View.React.TextIconRowView)
local UnsnappedIconsModule = require(Components.TextIconRow.View.React.UnsnappedIcons)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Uiblox = BuilderIconsModule.Migration.uiblox
local UseTokensResult = nil

local function TokenProbe()
	-- upvalues: TypedFoundationHooksReactModule (copy), UseTokensResult (ref)
	UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	
	return nil
end

local function render(CycleRight, IconWidth)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), TokenProbe (copy), TextIconRowViewModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(TokenProbe), TypedReactModule.createElement(TextIconRowViewModule, {
		testIdPrefix = "row",
		text = "See all",
		height = 20,
		fontStyle = {
			FontSize = 16,
			LineHeight = 1,
			Font = Font.new("rbxasset://fonts/families/GothamSSm.json")
		},
		textColor = Color3.new(1, 1, 1),
		iconWidth = IconWidth,
		icon = CycleRight
	})))
end

local function _(Name)
	-- upvalues: Uiblox (copy)
	for i, value in Uiblox do
		if value.name == Name then
			return i
		end
	end
	error("no migrated key draws " .. Name)
end

local function recordIcon(p1)
	-- upvalues: FoundationImagesModule (copy)
	local Image = FoundationImagesModule.Images[p1]
	
	return {
		Image = Image.Image,
		imageRect = {
			offset = Image.ImageRectOffset,
			size = Image.ImageRectSize
		}
	}
end

local _ = function(p1, IconWidth)
	-- upvalues: render (copy), recordIcon (copy)
	return (render(recordIcon(p1), IconWidth).getByTestId("row-icon"))
end

DescribeFunction("TextIconRowView", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Uiblox (copy), FoundationImagesModule (copy), render (copy), recordIcon (copy), ExpectFunction (copy), BuilderIconsModule (copy), DescribeFunction (copy), UseTokensResult (ref), UnsnappedIconsModule (copy), TypedReactModule (copy), FoundationModule (copy), TextIconRowViewModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD draw the see-all chevron: a legacy icon key the images record has no image for", function()
		-- upvalues: Uiblox (upval), FoundationImagesModule (upval), render (upval), recordIcon (upval), ExpectFunction (upval), BuilderIconsModule (upval)
		local UibloxEntry = Uiblox[FoundationImagesModule.Images["icons/actions/cycleRight"].Image]
		local RowIconByTestId = render(recordIcon("icons/actions/cycleRight"), nil).getByTestId("row-icon")
		ExpectFunction(RowIconByTestId.ClassName).toBe("TextLabel")
		ExpectFunction(RowIconByTestId.Text).toBe(UibloxEntry.name)
		ExpectFunction(RowIconByTestId.FontFace).toEqual(BuilderIconsModule.Font[UibloxEntry.variant])
	end)
	ItFunction("SHOULD draw the other legacy see-all arrow too (pushRight_small)", function()
		-- upvalues: Uiblox (upval), FoundationImagesModule (upval), ExpectFunction (upval), render (upval), recordIcon (upval)
		ExpectFunction(render(recordIcon("icons/navigation/pushRight_small"), nil).getByTestId("row-icon").Text).toBe(Uiblox[FoundationImagesModule.Images["icons/navigation/pushRight_small"].Image].name)
	end)
	DescribeFunction("glyph size (the box keeps the icon width; the glyph snaps to the token sizes)", function()
		-- upvalues: ItFunction (upval), render (upval), recordIcon (upval), ExpectFunction (upval), UseTokensResult (upval), UnsnappedIconsModule (upval), ReactTestingLibraryModule (upval), Uiblox (upval)
		ItFunction("SHOULD keep the layout box at the icon width", function()
			-- upvalues: render (upval), recordIcon (upval), ExpectFunction (upval)
			ExpectFunction(render(recordIcon("icons/actions/cycleRight"), 10).getByTestId("row-icon-box").Size).toEqual(UDim2.fromOffset(10, 10))
		end)
		ItFunction("SHOULD clamp a medium size to Size_600", function()
			-- upvalues: render (upval), recordIcon (upval), ExpectFunction (upval), UseTokensResult (upval)
			ExpectFunction(render(recordIcon("icons/actions/cycleRight"), 30).getByTestId("row-icon").TextSize).toBe(UseTokensResult.Size.Size_600)
		end)
		ItFunction("SHOULD round a small size to the nearest Size_100: Size_250 draws a larger glyph in its box", function()
			-- upvalues: render (upval), recordIcon (upval), UseTokensResult (upval), ExpectFunction (upval)
			local Size100: number = UseTokensResult.Size.Size_100
			ExpectFunction(render(recordIcon("icons/actions/cycleRight"), 10).getByTestId("row-icon").TextSize).toBe(math.round(10 / Size100) * Size100)
		end)
		ItFunction("SHOULD round a size past the medium range to the nearest Size_100", function()
			-- upvalues: render (upval), recordIcon (upval), UseTokensResult (upval), ExpectFunction (upval)
			local Size100: number = UseTokensResult.Size.Size_100
			ExpectFunction(render(recordIcon("icons/actions/cycleRight"), 60).getByTestId("row-icon").TextSize).toBe(math.round(60 / Size100) * Size100)
		end)
		ItFunction("SHOULD leave play-large and tilt at the size given", function()
			-- upvalues: UnsnappedIconsModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Uiblox (upval), render (upval), recordIcon (upval)
			for i in UnsnappedIconsModule do
				ReactTestingLibraryModule.cleanup()
				local i2 = nil
				
				for i1, value in Uiblox do
					if value.name == i then
						i2 = i1
						ExpectFunction(render(recordIcon(i2), 13).getByTestId("row-icon").TextSize).toBe(13)
						continue
					end
				end
				error("no migrated key draws " .. i)
				i2 = nil
			end
		end)
	end)
	ItFunction("SHOULD draw the glyph in the row's icon color and transparency, and follow a change", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), TextIconRowViewModule (upval), recordIcon (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function mount(IconColor)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), TextIconRowViewModule (upval), recordIcon (upval)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(TextIconRowViewModule, {
				testIdPrefix = "row",
				height = 20,
				fontStyle = {
					FontSize = 16,
					LineHeight = 1,
					Font = Font.new("rbxasset://fonts/families/GothamSSm.json")
				},
				textColor = Color3.new(1, 1, 1),
				icon = recordIcon("icons/actions/cycleRight"),
				iconColor = IconColor
			}))
		end
		
		local RenderResult = ReactTestingLibraryModule.render(mount(Color3.new(1, 0, 0)))
		local RowIconByTestId = RenderResult.getByTestId("row-icon")
		ExpectFunction(RowIconByTestId.TextColor3).toBe(Color3.new(1, 0, 0))
		ExpectFunction(RowIconByTestId.TextTransparency).toBe(0)
		RenderResult.rerender(mount({ Transparency = 0.5, Color3 = Color3.new(0, 1, 0) }))
		local RowIconByTestId1 = RenderResult.getByTestId("row-icon")
		ExpectFunction(RowIconByTestId1.TextColor3).toBe(Color3.new(0, 1, 0))
		ExpectFunction(RowIconByTestId1.TextTransparency).toBe(0.5)
	end)
	ItFunction("SHOULD render the row and its icon once per parent render and build one style table per render", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), TextIconRowViewModule (upval), recordIcon (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local config = { rows = 0, icons = 0 }
		local t = {}
		local CreateElementFunction = TypedReactModule.createElement
		
		function TypedReactModule.createElement(FoundationProvider, p1, ...)
			-- upvalues: TypedReactModule (upval), config (copy), FoundationModule (upval), t (copy), CreateElementFunction (copy)
			if FoundationProvider == "TextLabel" and p1[TypedReactModule.Tag] == "data-testid=row-text" then
				config.rows += 1
			elseif FoundationProvider == FoundationModule.Icon then
				config.icons += 1
				t[p1.style] = true
			end
			return CreateElementFunction(FoundationProvider, p1, ...)
		end
		
		local function mount()
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), TextIconRowViewModule (upval), recordIcon (upval)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(TextIconRowViewModule, {
				testIdPrefix = "row",
				height = 20,
				fontStyle = {
					FontSize = 16,
					LineHeight = 1,
					Font = Font.new("rbxasset://fonts/families/GothamSSm.json")
				},
				textColor = Color3.new(1, 1, 1),
				icon = recordIcon("icons/actions/cycleRight"),
				iconColor = Color3.new(1, 0, 0)
			}))
		end
		
		local Success, Result = pcall(function()
			-- upvalues: ReactTestingLibraryModule (upval), mount (copy)
			local RenderResult = ReactTestingLibraryModule.render(mount())
			RenderResult.rerender(mount())
			RenderResult.rerender(mount())
		end)
		TypedReactModule.createElement = CreateElementFunction
		
		if not Success then
			error(Result)
		end
		local Count = 0
		
		for _ in t do
			Count += 1
		end
		ExpectFunction(config.rows).toBe(3)
		ExpectFunction(config.icons).toBe(3)
		ExpectFunction(Count).toBe(3)
	end)
	ItFunction("SHOULD keep drawing a real image with the plain ImageLabel", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RowIconByTestId = render({ Image = "rbxassetid://1" }).getByTestId("row-icon")
		ExpectFunction(RowIconByTestId.ClassName).toBe("ImageLabel")
		ExpectFunction(RowIconByTestId.Image).toBe("rbxassetid://1")
	end)
end)