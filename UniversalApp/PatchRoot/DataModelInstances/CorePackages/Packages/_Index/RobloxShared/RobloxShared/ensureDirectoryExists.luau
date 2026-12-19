local Error1 = require(script.Parent.Parent.LuauPolyfill).Error
local GetParentModule = require(script.Parent.getParent)
local FileSystemService = require(script.Parent.getDataModelService)("FileSystemService")

return function(p1)
	-- upvalues: GetParentModule (copy), FileSystemService (copy), Error1 (copy)
	local ParentModule = GetParentModule(p1, 1)
	local Success, Result = pcall(function()
		-- upvalues: FileSystemService (upval), ParentModule (copy)
		if FileSystemService and not FileSystemService:Exists(ParentModule) then
			FileSystemService:CreateDirectories(ParentModule)
		end
	end)
	
	if not Success and Result:find("Error%(13%): Access Denied%. Path is outside of sandbox%.") then
		error(Error1.new("Provided path is invalid: you likely need to provide a different argument to --fs.readwrite.\nYou may need to pass in `--fs.readwrite=$PWD`"))
	end
end