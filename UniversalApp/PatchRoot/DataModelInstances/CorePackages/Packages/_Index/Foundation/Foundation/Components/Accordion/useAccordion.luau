-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.InputPlacement)
local _ = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Components.Types)
local AccordionContextModule = require(script.Parent.AccordionContext)

return function()
	-- upvalues: ReactModule (copy), AccordionContextModule (copy)
	return ReactModule.useContext(AccordionContextModule)
end