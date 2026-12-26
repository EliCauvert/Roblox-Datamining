-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactIsModule = require(Foundation.Parent.ReactIs)
local _ = require(Foundation.Components.Types)

return function(Unknown)
	-- upvalues: ReactIsModule (copy)
	if typeof(Unknown) == "table" then
		if ReactIsModule.isBinding(Unknown) then
			return Unknown
		else
			return Font.new(Unknown.Family, Unknown.Weight, Unknown.Style)
		end
	elseif typeof(Unknown) ~= "EnumItem" then
		return Unknown
	elseif Unknown == Enum.Font.Unknown then
		return nil
	else
		return Font.fromEnum(Unknown)
	end
end