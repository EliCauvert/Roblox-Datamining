local Parent = script:FindFirstAncestor("MockListPage").Parent
local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
local SignalsModule = require(Parent.Signals)

return function(p1, p2)
	-- upvalues: CollectionGridModule (copy), SignalsModule (copy)
	local Child = p1.createChild(CollectionGridModule.definition(), p2)
	
	return {
		grid = Child,
		listItems = SignalsModule.createComputed(function(p3)
			-- upvalues: Child (copy)
			local ChildResult = Child(p3)
			local BandsResult = ChildResult.bands(p3)
			local List = {}
			
			for _, Row in ChildResult.listRows(p3) do
				if Row.kind == "band" then
					local BandsResultEntry = BandsResult[Row.key]
					
					if BandsResultEntry ~= nil then
						table.insert(List, {
							kind = "collectionGridBand",
							key = Row.key,
							estimatedHeight = Row.estimatedHeight,
							spacingBefore = Row.gapBefore,
							view = { band = BandsResultEntry }
						})
					end
				elseif Row.kind == "showMore" then
					table.insert(List, {
						kind = "collectionGridShowMore",
						key = Row.key,
						estimatedHeight = Row.estimatedHeight,
						spacingBefore = Row.gapBefore,
						view = {
							row = Row,
							text = ChildResult.showMoreText(p3),
							onRevealMore = ChildResult.onRevealMore
						}
					})
				else
					table.insert(List, {
						kind = "collectionGridHeader",
						key = Row.key,
						estimatedHeight = Row.estimatedHeight,
						spacingBefore = Row.gapBefore,
						view = { viewModel = ChildResult }
					})
				end
			end
			return List
		end)
	}
end