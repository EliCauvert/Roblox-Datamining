-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local ReactModule = require(Moments.Parent.React)
local _ = require(Moments.Components.Feed.FeedTypes)
local MomentsEndStateItemModule = require(script.MomentsEndStateItem)

return {
	{
		kind = "endState",
		getKey = function(_): string
			return "__feed_end_state__"
		end,
		getAttribution = function(_)
			return nil
		end,
		render = function(_, _)
			-- upvalues: ReactModule (copy), MomentsEndStateItemModule (copy)
			return ReactModule.createElement(MomentsEndStateItemModule)
		end
	}
}