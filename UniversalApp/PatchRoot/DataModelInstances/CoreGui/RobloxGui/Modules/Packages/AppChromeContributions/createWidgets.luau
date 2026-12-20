local _ = script:FindFirstAncestor("AppChromeContributions").Parent
local CreateStickyShortcutBarViewModelModule = require(script.Parent.createStickyShortcutBarViewModel)
local CreateSearchFieldViewModelModule = require(script.Parent.createSearchFieldViewModel)
local CreateViewModelsModule = require(script.Parent.createViewModels)

local function _()
	return require(script.Parent.View.React.headerBarWidgets)
end

return function(p1)
	-- upvalues: CreateViewModelsModule (copy), CreateSearchFieldViewModelModule (copy), CreateStickyShortcutBarViewModelModule (copy)
	local ViewModelsModule = CreateViewModelsModule(p1)
	
	return {
		searchFieldViewModel = CreateSearchFieldViewModelModule(p1.activeHeaderKey, ViewModelsModule),
		stickyShortcutBar = CreateStickyShortcutBarViewModelModule(),
		headerBarWidgets = {
			react = function()
				-- upvalues: ViewModelsModule (copy)
				return require(script.Parent.View.React.headerBarWidgets)(ViewModelsModule)
			end
		}
	}
end