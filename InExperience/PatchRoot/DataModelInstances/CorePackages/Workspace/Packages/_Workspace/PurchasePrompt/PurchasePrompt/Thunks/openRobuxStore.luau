-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent
local SetPromptStateModule = require(Parent.Actions.SetPromptState)
local PromptStateModule = require(Parent.Enums.PromptState)
local PlatformInterfaceModule = require(Parent.Services.PlatformInterface)
local ThunkModule = require(Parent.Thunk)
local List = { PlatformInterfaceModule }

return function()
	-- upvalues: ThunkModule (copy), List (copy), PlatformInterfaceModule (copy), SetPromptStateModule (copy), PromptStateModule (copy)
	return ThunkModule.new(script.Name, List, function(p1, p2)
		-- upvalues: PlatformInterfaceModule (upval), SetPromptStateModule (upval), PromptStateModule (upval)
		local v1 = p2[PlatformInterfaceModule]
		p1:dispatch(SetPromptStateModule(PromptStateModule.UpsellInProgress))
		v1.openRobuxStore()
	end)
end