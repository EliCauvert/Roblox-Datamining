-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local TModule = require(Parent.t)
local _ = require(Parent.Signals)
local FFlagAXSduiSeeAllResponsiveColumns = require(Parent.SharedFlags).FFlagAXSduiSeeAllResponsiveColumns
local _ = require(DataHydration.DataHydrationTypes)

return {
	marketplaceCatalogSortResponseItemValidator = TModule.interface({
		id = TModule.string,
		type = TModule.string,
		hydrationPriority = TModule.number,
		hydrationCount = TModule.number,
		content = TModule.table,
		previewColumns = TModule.optional(TModule.number),
		previewColumnsByScreenSize = if FFlagAXSduiSeeAllResponsiveColumns then TModule.optional(TModule.map(TModule.string, TModule.number)) else nil,
		title = TModule.optional(TModule.string),
		description = TModule.optional(TModule.string),
		cardStyle = TModule.optional(TModule.table),
		cardFooters = TModule.optional(TModule.table),
		tagId = TModule.optional(TModule.string)
	})
}