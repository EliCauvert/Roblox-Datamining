local Parent = script:FindFirstAncestor("MockListPage").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseImpressionsFrameModule = require(Parent.Impressions.View.React.useImpressionsFrame)

return function(p1)
	-- upvalues: UseImpressionsFrameModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local Impressions = p1.impressions
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "col size-full-0 auto-y",
		ref = UseImpressionsFrameModule(Impressions.stamp, Impressions.index, true),
		testId = p1.testId
	}, { Content = p1.children })
end