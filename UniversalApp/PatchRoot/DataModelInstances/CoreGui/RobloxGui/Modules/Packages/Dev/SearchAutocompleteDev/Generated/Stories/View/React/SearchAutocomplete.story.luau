local SearchAutocompleteDev = script:FindFirstAncestor("SearchAutocompleteDev")
local Parent = SearchAutocompleteDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SearchAutocompleteModule = require(Parent.SearchAutocomplete.Components.SearchAutocomplete)
local SearchAutocompleteSampleModule = require(SearchAutocompleteDev.SearchAutocompleteSample)
local SearchAutocompleteVariantsModule = require(SearchAutocompleteDev.Stories.SearchAutocompleteVariants)
local ReactResult = SearchAutocompleteModule.react()
local SearchAutocomplete = ComponentStoryModule({
	name = "SearchAutocomplete",
	summary = "SearchAutocomplete in each state its Variants file names.",
	sample = SearchAutocompleteSampleModule,
	variants = SearchAutocompleteVariantsModule
})

return {
	name = SearchAutocomplete.name,
	summary = SearchAutocomplete.summary,
	roact = TypedReactModule,
	controls = SearchAutocomplete.controls,
	story = function(p1)
		-- upvalues: SearchAutocomplete (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SearchAutocomplete.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}