-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UseEffectFunction = require(script.Parent.Parent.Parent.React).useEffect

function usePingLazyRenderResizing(p1, p2)
	-- upvalues: UseEffectFunction (copy)
	UseEffectFunction(function()
		-- upvalues: p1 (copy)
		if p1.current then
			local _ = p1.current.AbsoluteSize
		end
	end, { p2 })
end

return usePingLazyRenderResizing