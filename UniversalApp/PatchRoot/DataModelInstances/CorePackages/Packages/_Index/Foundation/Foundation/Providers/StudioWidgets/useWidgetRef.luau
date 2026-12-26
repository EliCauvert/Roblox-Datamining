-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local UseEffectFunction = ReactModule.useEffect
local UseRefFunction = ReactModule.useRef
local StudioUriModule = require(Foundation.Utility.Plugin.StudioUri)
local UseWidgetsContextModule = require(script.Parent.useWidgetsContext)

return function(p1, p2)
	-- upvalues: UseWidgetsContextModule (copy), UseRefFunction (copy), StudioUriModule (copy), UseEffectFunction (copy)
	local UseWidgetsContextModuleResult = UseWidgetsContextModule()
	local UseRefResult = UseRefFunction(nil)
	local p3 = p2 or UseRefResult
	UseEffectFunction(function()
		-- upvalues: p3 (copy), p1 (copy), UseWidgetsContextModuleResult (copy)
		local Current = p3.current
		
		if not Current then return end
		if p1 and typeof(Current) == "Instance" then
			UseWidgetsContextModuleResult.register(p1, Current)
			
			return function()
				-- upvalues: UseWidgetsContextModuleResult (upval), p1 (upval), Current (copy)
				UseWidgetsContextModuleResult.deregister(p1, Current)
			end
		else
			return nil
		end
	end, {
		StudioUriModule.toString(p1),
		p3.current,
		p1,
		UseWidgetsContextModuleResult.register,
		UseWidgetsContextModuleResult.deregister
	})
	
	return p3
end