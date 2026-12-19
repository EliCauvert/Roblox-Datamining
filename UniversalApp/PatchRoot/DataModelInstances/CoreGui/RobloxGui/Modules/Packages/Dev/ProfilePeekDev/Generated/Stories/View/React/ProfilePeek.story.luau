local ProfilePeekDev = script:FindFirstAncestor("ProfilePeekDev")
local Parent = ProfilePeekDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ProfilePeekViewModule = require(Parent.ProfilePeek.View.React.ProfilePeekView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "ProfilePeek",
	summary = "ProfilePeek in each state its Variants file names.",
	sample = require(ProfilePeekDev.ProfilePeekSample),
	variants = require(ProfilePeekDev.Stories.ProfilePeekVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), ProfilePeekViewModule (copy)
		return TypedReactModule.createElement(ProfilePeekViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}