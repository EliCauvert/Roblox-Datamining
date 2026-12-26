-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local MagicMockModule = require(script.Parent.Parent.MagicMock)

return function(p1)
	-- upvalues: MagicMockModule (copy)
	local IsResult = MagicMockModule.is(p1)
	
	return {
		pass = IsResult,
		message = if IsResult then "Expected object to be anything but a MagicMock." else string.format("Expected object to be a MagicMock. Got %q instead.", (tostring(p1)))
	}
end