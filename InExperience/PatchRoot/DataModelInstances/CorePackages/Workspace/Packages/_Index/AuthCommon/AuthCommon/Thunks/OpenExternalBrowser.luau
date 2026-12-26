-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("AuthCommon").Parent.ArgCheck)

return function(p1, p2)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isNotNil(p1, "linking")
	ArgCheckModule.isType(p2, "string", "url")
	p1:openURL(p2)
end