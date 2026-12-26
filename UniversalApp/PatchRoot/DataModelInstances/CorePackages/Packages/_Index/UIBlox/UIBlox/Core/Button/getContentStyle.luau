-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ControlStateModule = require(script.Parent.Parent.Control.Enum.ControlState)

return function(p1, Disabled, p2)
	-- upvalues: ControlStateModule (copy)
	local v1 = p1[Disabled] or p1[ControlStateModule.Default]
	local Properties = {
		Color = p2.Theme[v1].Color,
		Transparency = p2.Theme[v1].Transparency
	}
	
	if Disabled == ControlStateModule.Disabled or Disabled == ControlStateModule.Pressed then
		Properties.Transparency = 0.5 * Properties.Transparency + 0.5
	end
	return Properties
end