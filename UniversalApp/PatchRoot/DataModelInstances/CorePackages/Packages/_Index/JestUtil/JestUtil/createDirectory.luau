local Parent = script.Parent
local Parent1 = Parent.Parent
local Error1 = require(Parent1.LuauPolyfill).Error
local GetFileSystemServiceModule = require(Parent.getFileSystemService)
local _ = require(Parent1.JestTypes)

return {
	default = function(p1): string?
		-- upvalues: GetFileSystemServiceModule (copy), Error1 (copy)
		local FileSystemServiceModule = GetFileSystemServiceModule()
		local Success, Result, Result3 = pcall(function()
			-- upvalues: FileSystemServiceModule (copy), p1 (copy)
			FileSystemServiceModule:CreateDirectories(p1)
		end)
		
		if not Success then
			if Result:find("Error%(13%): Access Denied%. Path is outside of sandbox%.") then
				error(Error1.new("Provided path is invalid: you likely need to provide a different argument to --fs.readwrite.\nYou may need to pass in `--fs.readwrite=$PWD`"))
			end
			if Result.code ~= "EEXIST" then
				error(Result)
			end
		end
		if not Result3 then return end
		return Result
	end
}