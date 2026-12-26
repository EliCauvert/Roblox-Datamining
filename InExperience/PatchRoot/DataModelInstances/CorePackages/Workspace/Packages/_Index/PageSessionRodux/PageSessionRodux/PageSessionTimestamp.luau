-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PageSessionRodux = script:FindFirstAncestor("PageSessionRodux")
local Parent = PageSessionRodux.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.DiscoveryTypes)
local SetPageSessionTimestampModule = require(PageSessionRodux.SetPageSessionTimestamp)

return function(p1, p2)
	-- upvalues: SetPageSessionTimestampModule (copy), CryoModule (copy)
	local p3 = p1 or {}
	
	if p2.type == SetPageSessionTimestampModule.name then
		p3 = CryoModule.Dictionary.join(p3, { [p2.page] = p2.timestamp })
	end
	return p3
end