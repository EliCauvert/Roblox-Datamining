-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local function EmptyBanner()
	return nil
end

local EmptyBanner1 = EmptyBanner

return {
	set = function(p1)
		-- upvalues: EmptyBanner1 (ref), EmptyBanner (copy)
		EmptyBanner1 = p1 or EmptyBanner
	end,
	get = function()
		-- upvalues: EmptyBanner1 (ref)
		return EmptyBanner1
	end
}