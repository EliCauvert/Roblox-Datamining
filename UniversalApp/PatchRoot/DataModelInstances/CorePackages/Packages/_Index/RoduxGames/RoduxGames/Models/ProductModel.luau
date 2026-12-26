-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local TModule = require(script:FindFirstAncestor("RoduxGames").Parent.t)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: Module (copy)
	local p2 = p1 or {}
	
	return (Module.new({
		productId = p2.productId or "productId",
		sellerId = p2.sellerId or "sellerId",
		price = p2.price or 666,
		isForSale = p2.isForSale or true
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy)
	return (Module.new({
		productId = tostring(p1.productId),
		sellerId = tostring(p1.sellerId),
		isForSale = p1.isForSale or false,
		price = p1.price or 0
	}))
end

Module.isValid = TModule.strictInterface({
	productId = TModule.string,
	sellerId = TModule.string,
	price = TModule.number,
	isForSale = TModule.boolean
})

return Module