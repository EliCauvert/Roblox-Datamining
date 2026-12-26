-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Success, Result = pcall(function()
	return game:GetService("StudioService")
end)
local Result1 = if Success then Result else nil
local _ = require(script.Parent.Parent.util.Types)

return function()
	-- upvalues: Result1 (copy)
	return if Result1 then { { creatorType = "User", id = Result1:GetUserId() } } else {}
end