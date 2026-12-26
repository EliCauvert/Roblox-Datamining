-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local ReactPortalType = require(Parent.Shared).ReactSymbols.REACT_PORTAL_TYPE
local _ = require(Parent.Shared)

return {
	createPortal = function(Children, ContainerInfo, Implementation, Key: string)
		-- upvalues: ReactPortalType (copy)
		if Key ~= nil then
			Key = tostring(Key)
		end
		return {
			["$$typeof"] = ReactPortalType,
			key = Key,
			children = Children,
			containerInfo = ContainerInfo,
			implementation = Implementation
		}
	end
}