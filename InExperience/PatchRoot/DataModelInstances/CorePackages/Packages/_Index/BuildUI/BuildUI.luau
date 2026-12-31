local config = {
	CASDataHydration = script.CASDataHydration,
	ChatCore = script.ChatCore,
	ChatHost = script.ChatHost,
	ChatUI = script.ChatUI
}
local t = {}

local function _()
	return {
		CASDataHydration = require(script.CASDataHydration),
		ChatCore = require(script.ChatCore),
		ChatHost = require(script.ChatHost),
		ChatUI = require(script.ChatUI)
	}
end

return (setmetatable({}, {
	__index = function(_, Key)
		-- upvalues: t (copy), config (copy)
		if typeof(Key) ~= "string" then
			return nil
		end
		local Entry = t[Key]
		
		if Entry ~= nil then
			return Entry
		end
		local Entry1 = config[Key]
		
		if Entry1 == nil then
			return nil
		else
			local Module = require(Entry1)
			t[Key] = Module
			
			return Module
		end
	end
}))