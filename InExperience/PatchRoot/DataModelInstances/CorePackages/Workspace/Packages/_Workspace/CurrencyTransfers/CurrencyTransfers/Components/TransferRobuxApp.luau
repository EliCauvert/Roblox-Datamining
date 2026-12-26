-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local ReactModule = require(CurrencyTransfers.Parent.React)
local TransferRobuxContainerModule = require(CurrencyTransfers.Components.TransferRobuxContainer)
local TransferContextModule = require(CurrencyTransfers.Contexts.TransferContext)
local _ = require(CurrencyTransfers.Stores.createTransferStore)

return function(p1)
	-- upvalues: ReactModule (copy), TransferContextModule (copy), TransferRobuxContainerModule (copy)
	return ReactModule.createElement(TransferContextModule.Provider, { value = p1.transferStore }, {
		TransferRobuxSheet = ReactModule.createElement(TransferRobuxContainerModule, {})
	})
end