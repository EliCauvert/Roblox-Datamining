local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FeedImpressionsModule = require(Parent.SduiVerticalFeed.Components.FeedImpressions)

return function(p1)
	-- upvalues: TypedReactModule (copy), FeedImpressionsModule (copy)
	local Sidecar = p1.sidecar
	local Elements = {}
	
	if Sidecar.impressions ~= nil then
		Elements.impressions = TypedReactModule.createElement(FeedImpressionsModule.react(), { viewModel = Sidecar.impressions })
	end
	for i, entry in Sidecar.entries do
		Elements["entry:" .. i] = TypedReactModule.createElement(FeedImpressionsModule.react(), { viewModel = entry })
	end
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, Elements)
end