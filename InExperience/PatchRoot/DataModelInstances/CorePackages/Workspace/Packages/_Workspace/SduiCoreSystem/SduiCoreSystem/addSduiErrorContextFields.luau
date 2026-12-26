-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.SduiErrors)

return function(p1, p2)
	if p2 then
		p1.fullName = p2.fullName
		p1.rctPath = p2.rctPath
		p1.templateId = p2.templateId
	end
end