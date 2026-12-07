local GetOpenChannelNameModule = require(script:FindFirstAncestor("ExpChat").getOpenChannelName)

local function _(p1, p2)
	local Name = nil
	
	if p2 == nil then
		if p1.TextChannel == nil then
			return nil
		end
		Name = p1.TextChannel.Name
	else
		Name = p2
	end
	if Name == "RBXSystem" then
		Name = "RBXGeneral"
	end
	return Name
end

return function(p1, p2, Name): boolean
	-- upvalues: GetOpenChannelNameModule (copy)
	local OpenChannelNameModule = GetOpenChannelNameModule(p1)
	local v1 = nil
	local Name1 = nil
	repeat
		if Name == nil then
			if p2.TextChannel == nil then
				v1 = nil
				break
			end
			Name1 = p2.TextChannel.Name
		else
			Name1 = Name
		end
		if Name1 == "RBXSystem" then
			Name1 = "RBXGeneral"
		end
		v1 = Name1
	until true
	return OpenChannelNameModule == nil or v1 == nil or v1 == OpenChannelNameModule
end