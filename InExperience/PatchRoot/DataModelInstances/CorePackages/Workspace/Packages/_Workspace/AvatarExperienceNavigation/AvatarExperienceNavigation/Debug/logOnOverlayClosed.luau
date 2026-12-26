-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AxRnOverlay = require(script:FindFirstAncestor("AvatarExperienceNavigation").Parent.AppDebug).LogTree.logger("ax.rn.overlay")

return function(p1, p2)
	-- upvalues: AxRnOverlay (copy)
	AxRnOverlay:info("onOverlayClosed {}, captureFocus: {}", p1, p2)
end