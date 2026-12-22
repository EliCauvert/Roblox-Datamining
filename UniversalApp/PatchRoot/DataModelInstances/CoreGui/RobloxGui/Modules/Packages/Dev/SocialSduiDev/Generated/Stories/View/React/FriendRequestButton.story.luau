local SocialSduiDev = script:FindFirstAncestor("SocialSduiDev")
local Parent = SocialSduiDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local FriendRequestButtonModule = require(Parent.SocialSdui.Components.FriendRequestButton)
local FriendRequestButtonSampleModule = require(SocialSduiDev.FriendRequestButtonSample)
local FriendRequestButtonVariantsModule = require(SocialSduiDev.Stories.FriendRequestButtonVariants)
local ReactResult = FriendRequestButtonModule.react()
local FriendRequestButton = ComponentStoryModule({
	name = "FriendRequestButton",
	summary = "FriendRequestButton in each state its Variants file names.",
	sample = FriendRequestButtonSampleModule,
	variants = FriendRequestButtonVariantsModule
})

return {
	name = FriendRequestButton.name,
	summary = FriendRequestButton.summary,
	roact = TypedReactModule,
	controls = FriendRequestButton.controls,
	story = function(p1)
		-- upvalues: FriendRequestButton (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = FriendRequestButton.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}