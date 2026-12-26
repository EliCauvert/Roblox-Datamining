-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local _ = require(Foundation.Components.Types)

return function(p1, Transparency)
	-- upvalues: ReactIsModule (copy), ReactModule (copy)
	if ReactIsModule.isBinding(p1) and ReactIsModule.isBinding(Transparency) then
		return ReactModule.joinBindings({ Color3 = p1, Transparency = Transparency })
	elseif ReactIsModule.isBinding(p1) then
		return p1:map(function(p2)
			-- upvalues: Transparency (copy)
			return { Color3 = p2, Transparency = Transparency }
		end)
	elseif ReactIsModule.isBinding(Transparency) then
		return Transparency:map(function(Transparency)
			-- upvalues: p1 (copy)
			return { Color3 = p1, Transparency = Transparency }
		end)
	else
		return { Color3 = p1, Transparency = Transparency }
	end
end