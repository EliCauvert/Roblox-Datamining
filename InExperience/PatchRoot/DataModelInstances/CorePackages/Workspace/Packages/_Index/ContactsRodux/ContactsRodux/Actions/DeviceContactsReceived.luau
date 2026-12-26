-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local _ = require(Parent.Types.ContactTypes)

return RoduxModule.makeActionCreator(require(script.Parent.ActionDomain) .. script.Name, function(Payload)
	return { payload = Payload }
end)