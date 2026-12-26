-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ItemKeyRegistryModule = require(script.Parent.ItemKeyRegistry)

local function validateUnique(DKeys, p1)
	local T = {}
	local Message: string = `{p1}: keys must be strings`
	
	for _, DKey in DKeys do
		assert(type(DKey) == "string", Message)
		
		if T[DKey] ~= nil then
			assert(false, `{p1}: duplicate key "{DKey}"`)
		end
		T[DKey] = true
	end
	return T
end

return {
	validateUnique = validateUnique,
	keysFor = function(List, Callback)
		-- upvalues: ItemKeyRegistryModule (copy), validateUnique (copy)
		local Buffer = table.create(#List)
		
		for i, Value in List do
			Buffer[i] = if Callback == nil then ItemKeyRegistryModule.generatedKey() else Callback(Value, i)
		end
		return Buffer, (validateUnique(Buffer, "DataSource"))
	end
}