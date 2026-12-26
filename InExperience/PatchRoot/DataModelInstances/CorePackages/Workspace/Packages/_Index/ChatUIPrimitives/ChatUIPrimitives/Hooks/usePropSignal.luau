-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local UseStableSignalModule = require(script.Parent.useStableSignal)

return function(p1)
	-- upvalues: UseStableSignalModule (copy), ReactModule (copy)
	local UseStableSignalModuleResult, UseStableSignalModuleResult2 = UseStableSignalModule(p1)
	ReactModule.useEffect(function()
		-- upvalues: UseStableSignalModuleResult (copy), p1 (copy), UseStableSignalModuleResult2 (copy)
		if UseStableSignalModuleResult(false) ~= p1 then
			UseStableSignalModuleResult2(p1)
		end
	end, {
		p1,
		UseStableSignalModuleResult,
		UseStableSignalModuleResult2
	})
	
	return UseStableSignalModuleResult
end