local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local SponsoredTwoByOneTileSampleModule = require(Parent.Dev.SponsoredTileDev.SponsoredTwoByOneTileSample)
local SponsoredTwoByOneTileViewModule = require(script.Parent.SponsoredTwoByOneTileView)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(List, Callback: (any) -> ())
	-- upvalues: SponsoredTwoByOneTileSampleModule (copy), ConstantGetterModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SponsoredTwoByOneTileViewModule (copy)
	local SponsoredTwoByOneTileSampleModuleResult = SponsoredTwoByOneTileSampleModule()
	local config = { logoAspectRatio = 1 }
	
	for i, value in List do
		config[i] = value
	end
	SponsoredTwoByOneTileSampleModuleResult.content = ConstantGetterModule(config)
	
	if Callback ~= nil then
		Callback(SponsoredTwoByOneTileSampleModuleResult)
	end
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Tile = TypedReactModule.createElement(SponsoredTwoByOneTileViewModule, {
			viewModel = SponsoredTwoByOneTileSampleModuleResult,
			hiddenStateComponent = TypedReactModule.createElement("TextLabel", { Text = "Ad hidden" })
		})
	}))
end

DescribeFunction("SponsoredTwoByOneTileView", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), ConstantGetterModule (copy)
	ItFunction("SHOULD show the headline and subtitle", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render({
			titleText = "Mega Quest",
			subtitle = "Join the adventure"
		})
		ExpectFunction(RenderResult.getByText("Mega Quest")).never.toBeNil()
		ExpectFunction(RenderResult.getByText("Join the adventure")).never.toBeNil()
	end)
	ItFunction("SHOULD show the call-to-action", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render({ ctaText = "Play now" }).getByText("Play now")).never.toBeNil()
	end)
	ItFunction("SHOULD show the footnote and the age rating", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render({ footnoteText = "Ad by Acme", ageRatingText = "Ages 13+" })
		ExpectFunction(RenderResult.getByText("Ad by Acme")).never.toBeNil()
		ExpectFunction(RenderResult.getByText("Ages 13+")).never.toBeNil()
	end)
	ItFunction("SHOULD show the badge pill only when the ad has a badge", function()
		-- upvalues: render (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		ExpectFunction(render({ badgeText = "Sponsored" }).queryByText("Sponsored")).never.toBeNil()
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(render({ titleText = "Mega Quest" }).queryByText("Sponsored")).toBeNil()
	end)
	ItFunction("SHOULD show only the hidden state, none of the ad's text, while hidden", function()
		-- upvalues: render (upval), ConstantGetterModule (upval), ExpectFunction (upval)
		local RenderResult = render({
			titleText = "Mega Quest",
			subtitle = "Join the adventure",
			ctaText = "Play now",
			footnoteText = "Ad by Acme",
			ageRatingText = "Ages 13+",
			badgeText = "Sponsored"
		}, function(p1)
			-- upvalues: ConstantGetterModule (upval)
			p1.isHidden = ConstantGetterModule(true)
		end)
		ExpectFunction(RenderResult.queryByText("Ad hidden")).never.toBeNil()
		
		for _, value in {
			"Mega Quest", "Join the adventure", "Play now", "Ad by Acme", "Ages 13+",
			"Sponsored"
		} do
			ExpectFunction(RenderResult.queryByText(value)).toBeNil()
		end
	end)
end)