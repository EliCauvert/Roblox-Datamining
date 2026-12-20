local Parent = script.Parent
local AfterEachFunction: (any) -> () = require(Parent.JestGlobals).afterEach
local Object = require(Parent.LuauPolyfill).Object
local IsCallableModule = require(script.jsHelpers.isCallable)
local t = {}
local CleanupFunction = require(script.pure).cleanup

if not _G.RTL_SKIP_AUTO_CLEANUP and IsCallableModule(AfterEachFunction) then
	AfterEachFunction(function()
		-- upvalues: CleanupFunction (copy)
		CleanupFunction()
	end)
end
Object.assign(t, require(script.pure))
local _ = require(script.types)

return t