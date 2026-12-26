-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local PromiseModule = require(Parent.Promise)
local GetFIntAccountSwitchRelaunchFallbackSecondsFunction = require(Parent.SharedFlags).GetFIntAccountSwitchRelaunchFallbackSeconds

return function(Callback, p1)
	-- upvalues: PromiseModule (copy), GetFIntAccountSwitchRelaunchFallbackSecondsFunction (copy)
	return ((p1 or {}).delay or PromiseModule.delay)(GetFIntAccountSwitchRelaunchFallbackSecondsFunction()):andThen(function()
		-- upvalues: Callback (copy)
		Callback()
	end)
end