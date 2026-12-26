-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UseLocalizationFunction = require(script:FindFirstAncestor("ShareSheet").Parent.Localization).Hooks.useLocalization
local _ = require(script.Parent.PeoplePickerHeaderView)

return function(p1)
	-- upvalues: UseLocalizationFunction (copy)
	return {
		goBack = p1.goBack,
		onQueryChanged = p1.setQuery,
		query = p1.query,
		searchPlaceholder = UseLocalizationFunction({ searchPlaceholder = "CommonUI.Controls.Action.Search" }).searchPlaceholder
	}
end