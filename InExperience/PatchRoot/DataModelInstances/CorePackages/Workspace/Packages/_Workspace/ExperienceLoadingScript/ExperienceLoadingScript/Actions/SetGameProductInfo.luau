-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("ExperienceLoadingScript").Parent
local RoduxModule = require(Parent.Rodux)
local ArgCheckModule = require(Parent.ArgCheck)

return RoduxModule.makeActionCreator(script.Name, function(ProductInfo)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(ProductInfo, "table", "SetGameProductInfo action expects productInfo to be a table")
	
	return { productInfo = ProductInfo }
end)