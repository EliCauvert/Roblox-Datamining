-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent

return function(Left, Right, p1)
	-- upvalues: Parent (copy)
	if Left ~= Right then
		require(Parent.Error).new("AssertError", p1 or `Left "{Left}" does not equal right "{Right}"`):throw({ left = Left, right = Right })
	end
end