-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Console = require(Parent.LuauPolyfill).console

local function onlyInTestError(p1)
	-- upvalues: Console (copy)
	return function()
		-- upvalues: Console (upval), p1 (copy)
		Console.error(p1 .. " is only available in tests, not in production")
	end
end

local ReactDebugCurrentFrameModule = require(script.ReactDebugCurrentFrame)

return {
	ReactCurrentDispatcher = require(script.ReactCurrentDispatcher),
	ReactCurrentBatchConfig = require(script.ReactCurrentBatchConfig),
	ReactCurrentOwner = require(script.ReactCurrentOwner),
	IsSomeRendererActing = require(script.IsSomeRendererActing),
	ReactDebugCurrentFrame = if ReactGlobalsModule.__DEV__ then ReactDebugCurrentFrameModule else { setExtraStackFrame = function(_) end }
}