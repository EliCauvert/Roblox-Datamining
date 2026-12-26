-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Object = require(script.Parent.Parent.Parent.LuauPolyfill).Object
local JumpTo = require(script.Parent.Parent.NavigationSymbol)("JUMP_TO")
local Module = { JumpTo = JumpTo }
setmetatable(Module, {
	__index = function(_, p1)
		error(("%q is not a valid member of SwitchActions"):format((tostring(p1))), 2)
	end
})

function Module.jumpTo(p1)
	-- upvalues: JumpTo (copy), Object (copy)
	local Data = { preserveFocus = true, type = JumpTo }
	
	return if p1 then Object.assign(Data, p1) else Data
end

return Module