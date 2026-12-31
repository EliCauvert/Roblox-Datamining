local Foundation = script:FindFirstAncestor("Foundation")
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local _ = require(Foundation.Components.Types)

local function _(p1): boolean
	return p1 == nil or #p1 == 0
end

return function(Text)
	-- upvalues: AccessoryTypeModule (copy)
	local Config = if typeof(Text) == "string" then { type = AccessoryTypeModule.Badge, text = Text } else Text
	repeat
		if Config == nil then break end
		local Text1 = Config.text
		
		if Text1 == nil or #Text1 == 0 then
			local Icon = Config.icon
			
			if Icon == nil or #Icon == 0 then continue end
		end
		return Config
	until true
	return nil
end