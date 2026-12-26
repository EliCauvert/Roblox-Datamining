-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.Types)
local GetCaptureObjectModule = require(Parent.Utils.getCaptureObject)

return function(List, p1, FilePath)
	-- upvalues: GetCaptureObjectModule (copy)
	local LocalId = p1.LocalId
	
	for i, Value in List do
		if FilePath and typeof(Value) == "table" and Value.filePath == FilePath then
			return i
		end
		local CaptureObjectModule = GetCaptureObjectModule(Value)
		
		if LocalId and CaptureObjectModule and CaptureObjectModule.LocalId == LocalId then
			return i
		end
	end
	return nil
end