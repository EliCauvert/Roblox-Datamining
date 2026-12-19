local Error1 = require(script.Parent.Parent.Parent.LuauPolyfill).Error
local ProjectService = nil

local function _()
	local Success, Result = pcall(function()
		return game:GetService("FileSystemService")
	end)
	
	return Success and Result or nil
end

local function ensureDirectoryExists(Text: string)
	-- upvalues: ProjectService (ref)
	local Parts = Text:split("/")
	local Joined = table.concat(table.pack(table.unpack(Parts, 1, #Parts - 1)), "/")
	local Success, Result = pcall(function()
		-- upvalues: ProjectService (upval), Joined (copy)
		if not ProjectService:Exists(Joined) then
			ProjectService:CreateDirectories(Joined)
		end
	end)
	
	if not Success and Result:find("Error%(13%): Access Denied%. Path is outside of sandbox%.") then
		error("Provided path is invalid: you likely need to provide a different argument to --fs.read.\nYou may need to pass in `--fs.read=$PWD`")
	end
end

return {
	readFileSync = function(p1)
		-- upvalues: ProjectService (ref), Error1 (copy), ensureDirectoryExists (copy)
		if ProjectService == nil then
			local Success, Result = pcall(function()
				return game:GetService("FileSystemService")
			end)
			ProjectService = Success and Result or nil
		end
		if not ProjectService then
			error(Error1.new("Attempting to read file in an environment where FileSystemService is inaccessible."))
		end
		ensureDirectoryExists(p1)
		
		return ProjectService:ReadFile(p1)
	end
}