-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Proxy = newproxy(true)

getmetatable(Proxy).__tostring = function(): string
	return "UsageGraphSentinel"
end

return {
	UsageGraphKey = Proxy,
	getUsageGraph = function(p1)
		-- upvalues: Proxy (copy)
		return table.clone(p1[Proxy])
	end
}