-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.AvatarExperienceUIKit.RecycledFeedTypes)
local RowKind = require(script.Parent.CatalogViewRecyclerRows).RowKind

local function RowContent(p1)
	return p1.payload.renderInfo.render({ index = p1.payload.index })
end

local function CatalogViewRecyclerChromeRow(p1)
	return p1.payload
end

return {
	rowViews = {
		[RowKind.Row] = function(p1)
			-- upvalues: ReactModule (copy), RowContent (copy)
			return ReactModule.createElement(RowContent, {
				key = p1.itemKey .. "|" .. p1.payload.renderInfo.key,
				payload = p1.payload
			})
		end,
		[RowKind.ListHeader] = CatalogViewRecyclerChromeRow,
		[RowKind.ListFooter] = CatalogViewRecyclerChromeRow
	}
}