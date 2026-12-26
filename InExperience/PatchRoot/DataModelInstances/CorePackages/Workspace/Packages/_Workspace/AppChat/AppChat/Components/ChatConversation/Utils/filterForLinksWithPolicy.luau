-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("AppChat").Parent.ArgCheck)
local FilterForLinksModule = require(script.Parent.filterForLinks)
local List = {
	"roblox.com", "sitetest%d%.robloxlabs.com", "gametest%d%.robloxlabs.com",
	"roblox.cn", "roblox.qq.com", "roblox%-cn.com"
}

return function(p1)
	-- upvalues: ArgCheckModule (copy), FilterForLinksModule (copy), List (copy)
	ArgCheckModule.isType(p1, "table", "filterForLinks.text")
	
	return FilterForLinksModule(p1, List)
end