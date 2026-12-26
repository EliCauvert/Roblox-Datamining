-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local Object = require(Parent.Parent.LuauPolyfill).Object
local NavigationSymbolModule = require(Parent.NavigationSymbol)
local Pop = NavigationSymbolModule("POP")
local PopToTop = NavigationSymbolModule("POP_TO_TOP")
local Push = NavigationSymbolModule("PUSH")
local Reset = NavigationSymbolModule("RESET")
local Replace = NavigationSymbolModule("REPLACE")
local CompleteTransition = NavigationSymbolModule("COMPLETE_TRANSITION")
local Module = {
	Pop = Pop,
	PopToTop = PopToTop,
	Push = Push,
	Reset = Reset,
	Replace = Replace,
	CompleteTransition = CompleteTransition
}
setmetatable(Module, {
	__index = function(_, p1)
		error(("%q is not a valid member of StackActions"):format((tostring(p1))), 2)
	end
})

function Module.pop(p1)
	-- upvalues: Pop (copy), Object (copy)
	local Data = { type = Pop }
	
	return if p1 then Object.assign(Data, p1) else Data
end

function Module.popToTop(p1)
	-- upvalues: PopToTop (copy), Object (copy)
	local Data = { type = PopToTop }
	
	return if p1 then Object.assign(Data, p1) else Data
end

function Module.push(p1)
	-- upvalues: Push (copy), Object (copy)
	local Data = { type = Push }
	
	return if p1 then Object.assign(Data, p1) else Data
end

function Module.reset(p1)
	-- upvalues: Reset (copy), Object (copy)
	local Data = { type = Reset }
	
	return if p1 then Object.assign(Data, p1) else Data
end

function Module.replace(p1)
	-- upvalues: Replace (copy), Object (copy)
	local Data = { preserveFocus = true, type = Replace }
	
	return if p1 then Object.assign(Data, p1) else Data
end

function Module.completeTransition(p1)
	-- upvalues: CompleteTransition (copy), Object (copy)
	local Data = { preserveFocus = true, type = CompleteTransition }
	
	return if p1 then Object.assign(Data, p1) else Data
end

return Module