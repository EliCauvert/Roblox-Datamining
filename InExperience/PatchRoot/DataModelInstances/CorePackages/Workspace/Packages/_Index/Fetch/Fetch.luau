-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.LuauPolyfill)
local Headers = require(script.Headers).Headers
local Request = require(script.Request).Request
local Response = require(script.Response).Response
local Body = require(script.Body).Body
local FetchModule = require(script.fetch)

return {
	Headers = Headers,
	Request = Request,
	Response = Response,
	Body = Body,
	fetch = FetchModule(game:GetService("HttpService")),
	buildFetch = FetchModule,
	AbortSignal = require(script.AbortSignal).AbortSignal
}