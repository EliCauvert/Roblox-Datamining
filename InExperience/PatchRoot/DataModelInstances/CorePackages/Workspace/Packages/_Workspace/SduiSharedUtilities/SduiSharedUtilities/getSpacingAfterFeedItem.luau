-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local _ = require(Parent.SduiCoreSystem)
local FFlagSduiSamePoolFeedItemSpacing = require(Parent.SharedFlags).FFlagSduiSamePoolFeedItemSpacing

return function(p1, p2, p3: number, p4, p5)
	-- upvalues: FFlagSduiSamePoolFeedItemSpacing (copy)
	return if p1 == nil then nil elseif FFlagSduiSamePoolFeedItemSpacing and p4 ~= nil and p5 ~= nil and p5.continuesPreviousSection == true then p4 elseif p2 == 1 and p3 ~= nil and p3 >= 0 then p3 else p1
end