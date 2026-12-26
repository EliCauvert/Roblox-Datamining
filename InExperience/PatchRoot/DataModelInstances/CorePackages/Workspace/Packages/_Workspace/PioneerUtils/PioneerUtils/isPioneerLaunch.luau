-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagDebugEnablePioneerUX = require(script:FindFirstAncestor("PioneerUtils").Parent.SharedFlags).FFlagDebugEnablePioneerUX
local PioneerInfoModule = require(script.Parent.PioneerInfo)
local EnablePioneerUX = game:DefineFastFlag("EnablePioneerUX", false)

return function()
	-- upvalues: FFlagDebugEnablePioneerUX (copy), EnablePioneerUX (copy), PioneerInfoModule (copy)
	return FFlagDebugEnablePioneerUX or EnablePioneerUX and PioneerInfoModule.isPioneerApp()
end