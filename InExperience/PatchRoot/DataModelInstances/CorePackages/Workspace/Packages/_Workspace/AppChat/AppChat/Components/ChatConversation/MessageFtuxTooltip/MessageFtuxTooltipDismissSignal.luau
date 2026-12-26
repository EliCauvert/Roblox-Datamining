-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Signal = require(script:FindFirstAncestor("AppChat").Parent.AppCommonLib).Signal
local _ = require(script.Parent.MessageFtuxTooltipVariant)
local Module = { dismissed = Signal.new() }

function Module.dismiss(p1)
	-- upvalues: Module (copy)
	Module.dismissed:fire(p1)
end

return Module