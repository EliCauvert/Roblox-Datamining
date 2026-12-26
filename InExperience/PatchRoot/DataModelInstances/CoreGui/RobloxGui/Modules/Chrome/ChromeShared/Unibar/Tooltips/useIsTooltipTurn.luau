-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(game:GetService("CorePackages").Packages.React)
local TooltipContextModule = require(script.Parent.TooltipContext)
local _ = require(script.Parent.TooltipProvider)

function useIsTooltipTurn(p1)
	-- upvalues: ReactModule (copy), TooltipContextModule (copy)
	local UseContextResult = ReactModule.useContext(TooltipContextModule)
	
	return UseContextResult and UseContextResult.isCurrentTooltip(p1)
end

return useIsTooltipTurn