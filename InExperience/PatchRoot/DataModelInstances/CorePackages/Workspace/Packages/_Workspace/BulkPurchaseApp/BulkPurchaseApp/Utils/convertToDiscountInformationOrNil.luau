-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script:FindFirstAncestor("BulkPurchaseApp").Store.Types)

return function(p1)
	return if type(p1) == "table" then if next(p1) == nil then nil else p1 else nil
end