-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Logger = require(script.Parent.Parent.Parent.Loggers).Logger
local HttpService = game:GetService("HttpService")

local function attachPackageName(p1)
	if not p1 then
		p1 = {}
	end
	p1.packageName = "IAPExperience"
	
	return p1
end

return {
	debug = function(p1)
		-- upvalues: Logger (copy), HttpService (copy)
		local p2 = p1 or {}
		p2.packageName = "IAPExperience"
		Logger:debug(HttpService:JSONEncode(p2))
	end,
	info = function(p1)
		-- upvalues: Logger (copy), HttpService (copy)
		local p2 = p1 or {}
		p2.packageName = "IAPExperience"
		Logger:info(HttpService:JSONEncode(p2))
	end,
	warn = function(p1)
		-- upvalues: Logger (copy), HttpService (copy)
		local p2 = p1 or {}
		p2.packageName = "IAPExperience"
		Logger:warn(HttpService:JSONEncode(p2))
	end,
	error = function(p1)
		-- upvalues: Logger (copy), HttpService (copy)
		local p2 = p1 or {}
		p2.packageName = "IAPExperience"
		Logger:error(HttpService:JSONEncode(p2))
	end
}