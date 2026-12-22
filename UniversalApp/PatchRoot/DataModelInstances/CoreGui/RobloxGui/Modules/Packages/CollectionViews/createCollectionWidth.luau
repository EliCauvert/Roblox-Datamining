local ReadCollectionWidthModule = require(script.Parent.readCollectionWidth)
local SignalsModule = require(script:FindFirstAncestor("CollectionViews").Parent.Signals)

local function noInput()
	return nil
end

return function(p1, p2)
	-- upvalues: noInput (copy), ReadCollectionWidthModule (copy), SignalsModule (copy)
	local LayoutStore = p2.layoutStore or noInput
	local ColumnCount = p2.columnCount or noInput
	
	return {
		containerWidth = function(Page)
			-- upvalues: ReadCollectionWidthModule (upval), p1 (copy), LayoutStore (copy)
			return ReadCollectionWidthModule.containerWidth(p1.page, LayoutStore(Page), Page)
		end,
		itemsWidth = function(Page)
			-- upvalues: ReadCollectionWidthModule (upval), p1 (copy), LayoutStore (copy)
			return ReadCollectionWidthModule.itemsWidth(p1.page, LayoutStore(Page), Page)
		end,
		itemsPerRow = SignalsModule.createComputed(function(p3)
			-- upvalues: ReadCollectionWidthModule (upval), p1 (copy), LayoutStore (copy), ColumnCount (copy), p2 (copy)
			return ReadCollectionWidthModule.itemsPerRow(p1.page, LayoutStore(p3), ColumnCount(p3), p2.collectionItemSize(p3), p3)
		end)
	}
end