-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ContextTypes = require(script.Parent.Parent.Parent.Analytics.Enums).ContextTypes

return function(p1)
	-- upvalues: ContextTypes (copy)
	if p1 == nil then
		return nil
	else
		return ContextTypes[p1.rawValue()].rawValue()
	end
end