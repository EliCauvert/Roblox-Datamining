-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactGlobalsModule = require(script.Parent.Parent.Parent.ReactGlobals)
local ExtraStackFrame = nil
local Module = {
	setExtraStackFrame = function(Value)
		-- upvalues: ReactGlobalsModule (copy), ExtraStackFrame (ref)
		if ReactGlobalsModule.__DEV__ then
			ExtraStackFrame = Value
		end
	end
}

if ReactGlobalsModule.__DEV__ then
	Module.getCurrentStack = nil
	
	function Module.getStackAddendum(): string
		-- upvalues: ExtraStackFrame (ref), Module (copy)
		local Text = ""
		
		if ExtraStackFrame then
			Text ..= ExtraStackFrame
		end
		local GetCurrentStackFunction = Module.getCurrentStack
		
		if GetCurrentStackFunction then
			Text ..= GetCurrentStackFunction() or ""
		end
		return Text
	end
end
return Module