-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local ArgCheckModule = require(Parent.ArgCheck)
local _DateTime = require(Parent.Time).DateTime
local T = {}
local Module = { [T] = true }

function Module.new(Values)
	-- upvalues: ArgCheckModule (copy), Module (copy)
	local Config = { Month = 1, Day = 1, Year = 1970 }
	
	if Values then
		Config.Month = Values.Month or Config.Month
		Config.Day = Values.Day or Config.Day
		Config.Year = Values.Year or Config.Year
		ArgCheckModule.isNonNegativeNumber(Config.Month, "month in Birthday constructor")
		ArgCheckModule.isNonNegativeNumber(Config.Day, "day in Birthday constructor")
		ArgCheckModule.isNonNegativeNumber(Config.Year, "year in Birthday constructor")
	end
	setmetatable(Config, Module)
	
	return Config
end

function Module:IsUnder13(): boolean
	-- upvalues: Module (copy), _DateTime (copy)
	local NewModule = Module.new(_DateTime.now():GetValues())
	
	return NewModule.Year - 13 < self.Year or not (self.Year < NewModule.Year - 13) and (NewModule.Month < self.Month or NewModule.Month == self.Month and NewModule.Day < self.Day)
end

function Module.GetAgeInYears(p1, p2)
	-- upvalues: _DateTime (copy), Module (copy)
	local Values = if p2 then p2 else _DateTime.now():GetValues()
	local NewModule = Module.new(Values)
	
	return if NewModule.Month < p1.Month or NewModule.Month == p1.Month and NewModule.Day < p1.Day then NewModule.Year - p1.Year - 1 else NewModule.Year - p1.Year
end

function Module:FormatForEndpoint(): string
	return self.Year .. "-" .. self.Month .. "-" .. self.Day .. "T12:00:00.000Z"
end

function Module:ToString(p1): string
	local p2 = p1 or " "
	
	return self.Month .. p2 .. self.Day .. p2 .. self.Year
end

function Module:is(): boolean
	-- upvalues: T (copy)
	return type(self) == "table" and self[T] == true
end

Module.__index = Module

return Module