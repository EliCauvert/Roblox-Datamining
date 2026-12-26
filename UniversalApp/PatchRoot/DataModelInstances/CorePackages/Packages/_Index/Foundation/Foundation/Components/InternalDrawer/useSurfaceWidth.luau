-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local UseScreenSizeModule = require(Foundation.Components.Sheet.useScreenSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1: number, p2: number, p3)
	-- upvalues: UseTokensModule (copy), UseScreenSizeModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Smallest = math.min(p1, (math.max(UseScreenSizeModule().X - UseTokensModuleResult.Size.Size_1200 - p2, 0)))
	
	return Smallest, Smallest + p2 + (p3 or 0)
end