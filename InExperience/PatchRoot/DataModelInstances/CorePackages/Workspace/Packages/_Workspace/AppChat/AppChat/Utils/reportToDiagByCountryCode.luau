-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ReportToDiagByCountryCodeFunction = require(script:FindFirstAncestor("AppChat").Parent.Analytics).ReportToDiagByCountryCode

return function(p1, p2, Scale: number)
	-- upvalues: ReportToDiagByCountryCodeFunction (copy)
	ReportToDiagByCountryCodeFunction(p1, p2, Scale * 1000, 100)
end