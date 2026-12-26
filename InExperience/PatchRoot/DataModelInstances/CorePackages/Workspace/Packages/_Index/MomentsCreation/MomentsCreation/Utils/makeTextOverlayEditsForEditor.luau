-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local DashModule = require(Parent.Dash)
local _ = require(Parent.MomentsTypes)

return function(p1, p2, p3: number)
	-- upvalues: DashModule (copy)
	local A = if p3 > 0 then p3 else 1
	
	if p1 and #p1 ~= 0 then
		return DashModule.map(p1, function(p4)
			-- upvalues: A (copy), DashModule (upval)
			return DashModule.joinDeep(p4, {
				scale = 1 / A,
				textOverlayStyle = { fontSize = p4.textOverlayStyle.fontSize * (p4.scale * A) }
			})
		end)
	else
		return { DashModule.joinDeep(p2, { scale = 1 / A }) }
	end
end