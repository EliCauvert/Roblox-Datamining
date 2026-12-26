-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local ReactModule = require(Moments.Parent.React)
local _ = require(Moments.Components.Feed.FeedTypes)
local MomentUnavailableItemModule = require(script.MomentUnavailableItem)

return {
	{
		kind = "unavailableMoment",
		getKey = function(p1): string
			return "__unavailable_moment__:" .. p1.targetId
		end,
		getAttribution = function(_)
			return nil
		end,
		render = function(p1, _)
			-- upvalues: ReactModule (copy), MomentUnavailableItemModule (copy)
			return ReactModule.createElement(MomentUnavailableItemModule, { isModerated = p1.isModerated })
		end
	}
}