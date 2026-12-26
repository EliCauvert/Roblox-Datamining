-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local PropSpecModule = require(RecycledInlineLayout.Definitions.PropSpec)
local _ = require(RecycledInlineLayout.Types)
local ElementsModule = require(RecycledInlineLayout.Definitions.Elements)
local PoolsModule = require(RecycledInlineLayout.Definitions.pools)

return function(p1)
	-- upvalues: PropSpecModule (copy), PoolsModule (copy), ElementsModule (copy)
	assert(type(p1.measure) == "function", `{p1.name}: measure is required`)
	local NormalizeResult = PropSpecModule.normalize(p1.name, p1.props)
	
	for i, Value in NormalizeResult do
		assert(Value.layout ~= "split" or p1.split ~= nil, `{p1.name}.{i}: a split prop needs split`)
	end
	local Frozen = table.freeze({
		type = "LeafDefinition",
		name = p1.name,
		view = p1.view,
		props = NormalizeResult,
		measure = p1.measure,
		split = p1.split,
		canForceSplit = p1.canForceSplit == true,
		trimStart = p1.trimStart,
		trimEnd = p1.trimEnd,
		merge = p1.merge,
		pool = p1.pool
	})
	
	if p1.pool ~= nil then
		PoolsModule.register(Frozen)
	end
	return function(p2)
		-- upvalues: ElementsModule (upval), Frozen (copy)
		return ElementsModule.createLeafElement(Frozen, p2)
	end, Frozen
end