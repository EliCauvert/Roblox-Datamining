-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("Moments").Parent.MomentsTypes)

return function(p1)
	return if p1 == nil or p1.count == nil then {} else { totalCommentCount = tostring(p1.count) }
end