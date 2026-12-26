-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DispatchBindableEventModule = require(script:FindFirstAncestor("ExpChat").DispatchBindableEvent)

return {
	queue = {},
	add = function(p1, p2)
		p1.queue[#p1.queue + 1] = p2
	end,
	flush = function(p1)
		-- upvalues: DispatchBindableEventModule (copy)
		if #p1.queue then
			for _, Value in pairs(p1.queue) do
				DispatchBindableEventModule:Fire(Value)
			end
		end
	end
}