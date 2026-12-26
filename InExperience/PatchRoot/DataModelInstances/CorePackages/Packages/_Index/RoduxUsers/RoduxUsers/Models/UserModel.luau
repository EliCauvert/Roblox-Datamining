-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

game:DefineFastFlag("EnableHasVerifiedBadgeUserModelValidation", false)
local MockIdModule = require(script.Parent.MockId)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: Module (copy), MockIdModule (copy)
	local p2 = p1 or {}
	
	return (Module.new({
		id = p2.id or MockIdModule(),
		username = p2.username or "UN_" .. tostring(math.random(100000, 99999999)),
		displayName = p2.displayName or "DN_" .. tostring(math.random(100000, 99999999)),
		hasVerifiedBadge = p2.hasVerifiedBadge or false,
		created = p2.created or ""
	}))
end

function Module.isValid(p1)
	if not p1 then
		return false, "Expected user information to be given"
	elseif not p1.id then
		return false, "Expected user's id to be given"
	elseif p1.id ~= "0" and not p1.username then
		return false, "Expected user's username to be given"
	elseif not p1.displayName then
		return false, "Expected user's displayName to be given"
	elseif game:GetFastFlag("EnableHasVerifiedBadgeUserModelValidation") and p1.hasVerifiedBadge == nil then
		return false, "Expected user's hasVerifiedBadge to be given"
	else
		return true, "Valid UserModel"
	end
end

function Module.isEqual(p1, p2): boolean
	return if game:GetFastFlag("EnableHasVerifiedBadgeUserModelValidation") then p1.id == p2.id and (p1.username == p2.username and p1.displayName == p2.displayName) and p1.hasVerifiedBadge == p2.hasVerifiedBadge else p1.id == p2.id and p1.username == p2.username and p1.displayName == p2.displayName
end

return Module