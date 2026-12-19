local Path = require(script.path).Path

local function _()
	-- upvalues: Path (copy)
	local NewPath = Path.new()
	NewPath:initialize("/", "/")
	
	return NewPath
end

local PathModule = {}
local NewPath = Path.new()
NewPath:initialize("/", "/")
PathModule.path = NewPath
PathModule.Path = Path

return PathModule