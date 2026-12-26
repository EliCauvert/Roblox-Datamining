-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Module = {
	new = function()
		return {}
	end
}

function Module.fromThumbnailData(p1, Size)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.universeId = tostring(p1.targetId)
	NewModule.state = p1.state
	NewModule.url = p1.imageUrl
	NewModule.size = Size
	
	return NewModule
end

function Module.isCompleteThumbnailData(p1): boolean
	return type(p1) == "table" and (type(p1.targetId) == "number" and type(p1.state) == "string") and (type(p1.imageUrl) == "string" or p1.imageUrl == nil)
end

function Module.checkStateIsFinal(p1): boolean
	return p1 ~= "Pending"
end

return Module