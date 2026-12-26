-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.common)
local _ = require(script.Parent.model)
local _ = require(script.Parent.acpSession)

return {
	RequestFailureKind = table.freeze({
		Timeout = "timeout",
		Transport = "transport",
		Http = "http",
		RpcError = "rpc_error",
		Unknown = "unknown"
	})
}