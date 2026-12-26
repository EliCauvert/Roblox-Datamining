-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Birthday = require(script:FindFirstAncestor("AuthSignup").Parent.AuthCommon).Models.Birthday
local ValidateBirthdayModule = require(script.Parent.validateBirthday)

return function(Month, Day, Year, p1)
	-- upvalues: ValidateBirthdayModule (copy), Birthday (copy)
	if Month == nil or Day == nil or Year == nil then
		return nil
	elseif ValidateBirthdayModule(Month, Day, Year, p1) then
		return Birthday.new({ Month = Month, Day = Day, Year = Year })
	else
		return nil
	end
end