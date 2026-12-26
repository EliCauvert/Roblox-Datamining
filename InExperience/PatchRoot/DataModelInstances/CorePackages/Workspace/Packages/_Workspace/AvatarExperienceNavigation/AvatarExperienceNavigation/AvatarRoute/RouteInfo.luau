-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent
local TutilsModule = require(Parent.tutils)
local TModule = require(Parent.t)
local AvatarScreenModule = require(AvatarExperienceNavigation.Enums.AvatarScreen)
local _ = require(script.Parent.Types)
local Module = {}
Module.__index = Module
Module.Interface = TModule.strictInterface({
	name = TModule.string,
	key = TModule.string,
	params = TModule.table
})

function Module.new(Name, Key, p1)
	-- upvalues: Module (copy)
	local Data = { name = Name, key = Key, params = p1 or {} }
	setmetatable(Data, Module)
	
	return Data
end

Module.EMPTY = Module.new(AvatarScreenModule.None, AvatarScreenModule.None)

function Module:__tostring(): string
	return string.format("%s(key=%s)", self.name, (tostring(self.key)))
end

function Module.__eq(p1, p2)
	-- upvalues: TutilsModule (copy)
	return if rawequal(p1, p2) then true else p1.key == p2.key and p1.name == p2.name and TutilsModule.shallowEqual(p1.params, p2.params, nil)
end

return Module