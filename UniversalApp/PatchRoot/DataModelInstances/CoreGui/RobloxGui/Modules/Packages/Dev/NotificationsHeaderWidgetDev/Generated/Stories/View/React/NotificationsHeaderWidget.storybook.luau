local Parent = script:FindFirstAncestor("NotificationsHeaderWidgetDev").Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local StoryFrameModule = require(Parent.Dev.PageRuntimeDev.View.React.StoryFrame)

return {
	name = "NotificationsHeaderWidget",
	roact = TypedReactModule,
	reactRoblox = require(Parent.ReactRoblox),
	mapStory = function(p1)
		-- upvalues: TypedReactModule (copy), StoryFrameModule (copy)
		return function(p2)
			-- upvalues: TypedReactModule (upval), StoryFrameModule (upval), p1 (copy)
			return TypedReactModule.createElement(StoryFrameModule, nil, TypedReactModule.createElement(p1, p2))
		end
	end,
	storyRoots = { script.Parent }
}