-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local ReactRobloxModule = require(Parent.ReactRoblox)
local ReactGlobalsModule = require(Parent.ReactGlobals)
local WarnOnceModule = require(script.Parent.warnOnce)

return function(p1)
	-- upvalues: ReactGlobalsModule (copy), WarnOnceModule (copy), ReactRobloxModule (copy)
	if ReactGlobalsModule.__DEV__ and ReactGlobalsModule.__COMPAT_WARNINGS__ then
		WarnOnceModule("Roact.Portal", "Please use the createPortal API on ReactRoblox instead")
	end
	return ReactRobloxModule.createPortal(p1.children, p1.target)
end