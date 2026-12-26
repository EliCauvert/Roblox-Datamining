-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Module = {}
Module.__index = Module

function Module.GetInstance(p1, p2)
	if p1.InstancePoolsByClass[p2] == nil then
		p1.InstancePoolsByClass[p2] = {}
	end
	local Count = #p1.InstancePoolsByClass[p2]
	
	if Count > 0 then
		local InstancePoolsByClassEntry = p1.InstancePoolsByClass[p2][Count]
		table.remove(p1.InstancePoolsByClass[p2])
		
		return InstancePoolsByClassEntry
	else
		return Instance.new(p2)
	end
end

function Module.ReturnInstance(p1, Object)
	if p1.InstancePoolsByClass[Object.ClassName] == nil then
		p1.InstancePoolsByClass[Object.ClassName] = {}
	end
	if #p1.InstancePoolsByClass[Object.ClassName] < p1.PoolSizePerType then
		table.insert(p1.InstancePoolsByClass[Object.ClassName], Object)
	else
		Object:Destroy()
	end
end

return {
	new = function(PoolSizePerType)
		-- upvalues: Module (copy)
		local ObjectPool = setmetatable({}, Module)
		ObjectPool.InstancePoolsByClass = {}
		ObjectPool.Name = "ObjectPool"
		ObjectPool.PoolSizePerType = PoolSizePerType
		
		return ObjectPool
	end
}