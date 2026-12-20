local Parent = script:FindFirstAncestor("TemplateConformance").Parent

return table.freeze({
	cases = {
		{
			componentType = "CollectionGrid",
			load = function()
				-- upvalues: Parent (copy)
				return require(Parent.Dev.SduiCollectionsDev.View.React.collectionGridEntry)
			end
		},
		{
			componentType = "OptionSelectorCollection",
			load = function()
				-- upvalues: Parent (copy)
				return require(Parent.Dev.SduiCollectionsDev.View.React.optionSelectorCollectionEntry)
			end
		}
	}
})