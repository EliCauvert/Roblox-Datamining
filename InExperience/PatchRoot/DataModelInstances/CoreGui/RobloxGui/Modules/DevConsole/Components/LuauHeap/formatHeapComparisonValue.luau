-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(game:GetService("CorePackages").Packages.Foundation)

return function(p1, p2, p3): string
	if p2 == nil or p1 == p2 then
		return string.format("%.0f", p1)
	else
		return string.format("%d <font color=\"#%s\">(%s%d)</font>", p1, (if p1 < p2 then p3.Color.System.Success else p3.Color.System.Alert).Color3:ToHex(), if p1 < p2 then "" else "+", p1 - p2)
	end
end