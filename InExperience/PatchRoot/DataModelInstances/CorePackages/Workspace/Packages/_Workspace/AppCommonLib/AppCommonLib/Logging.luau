-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

game:DefineFastFlag("LoggingRethrowUsingError", false)

local function GetFFlagLoggingRethrowUsingError()
	return game:GetFastFlag("LoggingRethrowUsingError")
end

local Flag = true
local T = {}

local function createLogInfo()
	local Config = { warnings = {} }
	setmetatable(Config, {
		__tostring = function(p1): string
			return ("LogInfo\n\tWarnings (%d):\n\t\t%s"):format(#p1.warnings, table.concat(p1.warnings, "\n\t\t"))
		end
	})
	
	return Config
end

return {
	capture = function(p1)
		-- upvalues: createLogInfo (copy), Flag (ref), T (copy)
		local LogInfo = createLogInfo()
		local Flag1: boolean = Flag
		Flag = false
		T[LogInfo] = true
		local Success, Result = pcall(p1)
		T[LogInfo] = nil
		Flag = Flag1
		
		if not game:GetFastFlag("LoggingRethrowUsingError") then
			assert(Success, Result)
		elseif not Success then
			error(Result)
			
			return LogInfo
		end
		return LogInfo
	end,
	warn = function(p1)
		-- upvalues: T (copy), Flag (ref)
		for i in pairs(T) do
			table.insert(i.warnings, p1)
		end
		if Flag then
			warn(p1)
		end
	end
}