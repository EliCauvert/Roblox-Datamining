-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local function isBlank(DisplayName): boolean --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
	return DisplayName == nil or DisplayName == ""
end

return function(p1, p2)
	-- upvalues: isBlank (copy)
	local Flag = false
	local Username = nil
	
	if p1 then
		local Username1 = p1.username
		
		if isBlank(Username1) then
			Flag = true
		else
			Username = p1.username
		end
	else
		Flag = true
	end
	if Flag then
		Username = nil
	end
	local Username1 = Username or (p2.username or "")
	local IsNotUsernameMatch: boolean = Username ~= nil and Username ~= p2.username
	local DisplayName = if p1 then p1.displayName else nil
	
	if isBlank(DisplayName) then
		DisplayName = if IsNotUsernameMatch then Username1 else p2.displayName
	end
	return {
		username = Username1,
		displayName = DisplayName,
		didUsernameChange = IsNotUsernameMatch
	}
end