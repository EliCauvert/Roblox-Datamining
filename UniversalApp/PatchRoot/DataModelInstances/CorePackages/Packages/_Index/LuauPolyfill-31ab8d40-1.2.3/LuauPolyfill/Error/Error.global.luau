-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)
local Module = {}
Module.__index = Module

function Module.__tostring(p1)
	-- upvalues: Module (copy)
	return getmetatable(Module).__tostring(p1)
end

local function __createError(p1) --[[ Line: 35 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Module (copy)
	local Meta = setmetatable({ name = "Error", message = p1 or "" }, Module)
	Module.__captureStackTrace(Meta, 4)
	
	return Meta
end

function Module.new(p1)
	-- upvalues: Module (copy), __createError (copy)
	return __createError(p1)
end

function Module.captureStackTrace(p1, p2)
	-- upvalues: Module (copy)
	Module.__captureStackTrace(p1, 3, p2)
end

function Module:__captureStackTrace(p1, p2)
	-- upvalues: Module (copy)
	if typeof(p2) == "function" then
		local Traceback = debug.traceback(nil, p1)
		local FoundAt: number? = string.find(Traceback, string.gsub(debug.info(p2, "s"), "([%(%)%.%%%+%-%*%?%[%^%$])", "%%%1") .. ":%d* function " .. debug.info(p2, "n"))
		local v1: number? = nil
		
		if FoundAt ~= nil then
			local _
			_, v6 = string.find(Traceback, "\n", FoundAt + 1)
		end
		if v1 ~= nil then
			Traceback = string.sub(Traceback, v1 + 1)
		end
		self.__stack = Traceback
	else
		self.__stack = debug.traceback(nil, p1)
	end
	Module.__recalculateStacktrace(self)
end

function Module:__recalculateStacktrace()
	local Message = self.message
	self.stack = ((self.name or "Error") .. (if Message == nil or Message == "" then "" else ": " .. Message)) .. "\n" .. (if self.__stack then self.__stack else "")
end

return (setmetatable(Module, {
	__call = function(_, ...)
		-- upvalues: Module (copy), __createError (copy)
		return __createError((...))
	end,
	__tostring = function(p1): string
		if p1.name == nil then
			return (tostring("Error"))
		elseif p1.message and p1.message ~= "" then
			return string.format("%s: %s", tostring(p1.name), (tostring(p1.message)))
		else
			return (tostring(p1.name))
		end
	end
}))