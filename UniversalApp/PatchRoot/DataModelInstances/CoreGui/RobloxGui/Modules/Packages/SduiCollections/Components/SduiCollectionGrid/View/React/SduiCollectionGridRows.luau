local Parent = script:FindFirstAncestor("SduiCollections").Parent
local _ = script:FindFirstAncestor("Components").SduiCollectionGrid
local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiMapperRowModule = require(Parent.SduiPage.List.View.React.SduiMapperRow)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), SduiMapperRowModule (copy), CollectionGridModule (copy)
	local Views = {}
	
	if p1.rows then
		for _, row in p1.rows do
			Views[row.key] = row.view
		end
	end
	return TypedReactModule.createElement(CollectionGridModule.react(), {
		viewModel = p1.grid,
		renderRow = function(p2)
			-- upvalues: Views (copy), TypedReactModule (upval), SduiMapperRowModule (upval)
			local View = Views[p2.key]
			
			return if View == nil then nil else TypedReactModule.createElement(SduiMapperRowModule, {
				componentType = "CollectionGrid",
				kind = p2.kind,
				viewModel = View.viewModel,
				band = View.band
			})
		end
	})
end)