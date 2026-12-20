local Parent = script:FindFirstAncestor("PageRuntime").Parent
local ConnectEndReachedModule = require(Parent.PageRuntime.connectEndReached)
local ContentOfModule = require(Parent.PageRuntime.contentOf)
local DeclaredContentOfModule = require(Parent.PageRuntime.declaredContentOf)
local ListItemsOfModule = require(Parent.PageRuntime.listItemsOf)
local ListMountsOfModule = require(Parent.PageRuntime.listMountsOf)
local ListOverscanOfModule = require(Parent.PageRuntime.listOverscanOf)
local ReplacesBodyOfModule = require(Parent.PageRuntime.replacesBodyOf)

return function()
	-- upvalues: ListItemsOfModule (copy), ListMountsOfModule (copy), ListOverscanOfModule (copy), ContentOfModule (copy), DeclaredContentOfModule (copy), ReplacesBodyOfModule (copy), ConnectEndReachedModule (copy)
	return table.freeze({
		listItems = ListItemsOfModule,
		listMounts = ListMountsOfModule,
		listOverscan = ListOverscanOfModule,
		content = ContentOfModule,
		declaredContent = DeclaredContentOfModule,
		replacesBody = ReplacesBodyOfModule,
		connectEndReached = ConnectEndReachedModule
	})
end