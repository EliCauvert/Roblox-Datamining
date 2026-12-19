local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local CreateFunction = require(Parent.AppChromeContributions.headerWidgets).create
local FoundationModule = require(Parent.Foundation)
local FoundationImagesModule = require(Parent.FoundationImages)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local TitleWidgetModule = require(Parent.AppChromeContributions.Generated.View.React.TitleWidget)

local function render(ThemeName)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), TitleWidgetModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { themeName = ThemeName }, {
		Widget = TypedReactModule.createElement(TitleWidgetModule, { widget = "robloxLogo", entryKey = "entry", shell = {} })
	}))
end

local function render2(Widget)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), TitleWidgetModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Widget = TypedReactModule.createElement(TitleWidgetModule, { entryKey = "entry", widget = Widget, shell = {} })
	}))
end

DescribeFunction("TitleWidget robloxLogo", function()
	-- upvalues: ItFunction (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), TitleWidgetModule (copy), CreateFunction (copy), ExpectFunction (copy), AfterEachFunction (copy), render2 (copy), render (copy), FoundationImagesModule (copy)
	ItFunction("draws the width the chrome declares for it", function()
		-- upvalues: Callback (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), TitleWidgetModule (upval), CreateFunction (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		ExpectFunction(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { preferences = { scale = 1 } }, {
			Widget = TypedReactModule.createElement(TitleWidgetModule, { widget = "robloxLogo", entryKey = "entry", shell = {} })
		})).getByTestId("--topbar-roblox-logo").AbsoluteSize.X).toBe(CreateFunction({ display = CallbackResult2 }).titleWidgetWidth("robloxLogo", false))
	end)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("rejects an id the catalog does not name", function()
		-- upvalues: ExpectFunction (upval), render2 (upval)
		ExpectFunction(function()
			-- upvalues: render2 (upval)
			render2("nope")
		end).toThrow()
	end)
	ItFunction("draws the letterform tinted, Size_500 high at 188:36, on the default theme", function()
		-- upvalues: render (upval), FoundationImagesModule (upval), ExpectFunction (upval)
		local TopbarRobloxLogoByTestId = render().getByTestId("--topbar-roblox-logo")
		ExpectFunction(TopbarRobloxLogoByTestId.ImageRectSize).toEqual(FoundationImagesModule.Images["icons/logo/letterform"].ImageRectSize)
		ExpectFunction(TopbarRobloxLogoByTestId.Size.Y.Offset > 0).toBe(true)
		ExpectFunction(math.abs(TopbarRobloxLogoByTestId.Size.X.Offset - TopbarRobloxLogoByTestId.Size.Y.Offset * 188 / 36) <= 1).toBe(true)
		ExpectFunction(TopbarRobloxLogoByTestId.ImageColor3 ~= Color3.new(1, 1, 1)).toBe(true)
	end)
	ItFunction("draws letterform_classic untinted, 30 high at the image's aspect, on the Classic theme", function()
		-- upvalues: render (upval), FoundationImagesModule (upval), ExpectFunction (upval)
		local TopbarRobloxLogoByTestId = render("Classic").getByTestId("--topbar-roblox-logo")
		local IconsLogoLetterformClassic = FoundationImagesModule.Images["icons/logo/letterform_classic"]
		ExpectFunction(TopbarRobloxLogoByTestId.ImageRectSize).toEqual(IconsLogoLetterformClassic.ImageRectSize)
		ExpectFunction(TopbarRobloxLogoByTestId.Size.Y.Offset).toBe(30)
		ExpectFunction(math.abs(TopbarRobloxLogoByTestId.Size.X.Offset - 30 * IconsLogoLetterformClassic.ImageRectSize.X / IconsLogoLetterformClassic.ImageRectSize.Y) <= 1).toBe(true)
		ExpectFunction(TopbarRobloxLogoByTestId.ImageColor3).toBe(Color3.new(1, 1, 1))
	end)
end)