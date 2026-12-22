local Parent = script:FindFirstAncestor("SearchLanding").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SearchAutocompleteModule = require(Parent.SearchAutocomplete.Components.SearchAutocomplete)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return TypedReactModule.memo(function(p1)
	-- upvalues: UseViewModelModule (copy), SearchAutocompleteModule (copy), TypedReactModule (copy)
	local ViewModel = UseViewModelModule(p1.viewModel)(p1.viewModel.autocomplete)
	
	return if ViewModel == nil then nil else TypedReactModule.createElement(SearchAutocompleteModule.react(), { viewModel = ViewModel })
end)