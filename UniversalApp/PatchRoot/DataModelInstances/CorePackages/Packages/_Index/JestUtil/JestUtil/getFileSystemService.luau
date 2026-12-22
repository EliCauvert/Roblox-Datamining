local Parent = script.Parent.Parent
local Error1 = require(Parent.LuauPolyfill).Error
local GetDataModelServiceFunction = require(Parent.RobloxShared).getDataModelService

return function()
	-- upvalues: GetDataModelServiceFunction (copy), Error1 (copy)
	local Success, Result = pcall(function()
		-- upvalues: GetDataModelServiceFunction (upval)
		return _G.__MOCK_FILE_SYSTEM__ or GetDataModelServiceFunction("FileSystemService")
	end)
	
	if not Success then
		error(Error1.new("Attempting to save snapshots in an environment where FileSystemService is inaccessible."))
	end
	return Result
end