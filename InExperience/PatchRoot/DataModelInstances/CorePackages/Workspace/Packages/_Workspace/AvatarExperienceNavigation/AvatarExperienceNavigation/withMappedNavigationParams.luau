-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceNavigation").Parent
local RoactModule = require(Parent.Roact)
local CryoModule = require(Parent.Cryo)
local ArgCheckModule = require(Parent.ArgCheck)
local ReactIsModule = require(Parent.ReactIs)

return function(p1, p2)
	-- upvalues: ArgCheckModule (copy), ReactIsModule (copy), RoactModule (copy), CryoModule (copy)
	ArgCheckModule.assert(ReactIsModule.isValidElementType(p1), "withMappedNavigationParams must be called with a Roact component (stateful or functional)")
	local p3 = p2 or {}
	
	if p3.forwardRef == nil then
		p3.forwardRef = true
	end
	return function(p4)
		-- upvalues: RoactModule (upval), p1 (copy), CryoModule (upval), p3 (copy)
		return RoactModule.createElement(p1, CryoModule.Dictionary.join(p4, p4.navigation.state.params or {}, {
			[RoactModule.Ref] = p3.forwardRef and p4[RoactModule.Ref] or CryoModule.None
		}))
	end
end