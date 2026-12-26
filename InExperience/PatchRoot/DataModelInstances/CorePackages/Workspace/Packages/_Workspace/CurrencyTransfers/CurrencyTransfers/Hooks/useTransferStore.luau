-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local ReactModule = require(CurrencyTransfers.Parent.React)
local TransferContextModule = require(CurrencyTransfers.Contexts.TransferContext)
local _ = require(CurrencyTransfers.Stores.createTransferStore)

return function()
	-- upvalues: ReactModule (copy), TransferContextModule (copy)
	local UseContextResult = ReactModule.useContext(TransferContextModule)
	
	if UseContextResult == nil then
		error("useTransferStore must be used within a TransferContext")
	end
	return UseContextResult
end