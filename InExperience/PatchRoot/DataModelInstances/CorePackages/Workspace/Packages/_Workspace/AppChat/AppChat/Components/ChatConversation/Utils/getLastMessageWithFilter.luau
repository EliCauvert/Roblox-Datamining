-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CryoModule = require(script:FindFirstAncestor("AppChat").Parent.Cryo)

return function(p1, p2)
	-- upvalues: CryoModule (copy)
	if p1 and #p1 ~= 0 then
		local Where = CryoModule.List.findWhere(p1, p2)
		
		return Where and p1[Where].messageId or nil
	else
		return nil
	end
end