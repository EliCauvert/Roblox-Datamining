local ApplyAllOnModule = require(script.Parent.applyAllOn)
local DefaultFlagsModule = require(script.Parent.Generated.defaultFlags)

return function()
	-- upvalues: ApplyAllOnModule (copy), DefaultFlagsModule (copy)
	return ApplyAllOnModule(DefaultFlagsModule.defaultFlags())
end