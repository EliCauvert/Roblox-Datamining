local SearchAutocompleteDev = script:FindFirstAncestor("SearchAutocompleteDev")
local Parent = SearchAutocompleteDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SearchAutocompleteSuggestionModule = require(Parent.SearchAutocomplete.Components.SearchAutocompleteSuggestion)
local SearchAutocompleteSuggestionSampleModule = require(SearchAutocompleteDev.SearchAutocompleteSuggestionSample)
local SearchAutocompleteSuggestionVariantsModule = require(SearchAutocompleteDev.Stories.SearchAutocompleteSuggestionVariants)
local ReactResult = SearchAutocompleteSuggestionModule.react()
local SearchAutocompleteSuggestion = ComponentStoryModule({
	name = "SearchAutocompleteSuggestion",
	summary = "SearchAutocompleteSuggestion in each state its Variants file names.",
	sample = SearchAutocompleteSuggestionSampleModule,
	variants = SearchAutocompleteSuggestionVariantsModule
})

return {
	name = SearchAutocompleteSuggestion.name,
	summary = SearchAutocompleteSuggestion.summary,
	roact = TypedReactModule,
	controls = SearchAutocompleteSuggestion.controls,
	story = function(p1)
		-- upvalues: SearchAutocompleteSuggestion (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, SearchAutocompleteSuggestion.apply(if p1 then p1.controls else nil).viewModel)
	end
}