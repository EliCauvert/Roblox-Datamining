-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local Types = Parent.Types
local IsPhoneVerifiedModule = require(Parent.Reducers.isPhoneVerified)
local UserSettingsModule = require(Parent.Reducers.userSettings)
local UserSettingsMetadataModule = require(Parent.Reducers.userSettingsMetadata)
local _ = require(Types.ReducerTypes)
local Config = {
	isPhoneVerified = false,
	userSettings = {},
	userSettingsMetadata = {}
}

return function(p1)
	-- upvalues: Config (copy), IsPhoneVerifiedModule (copy), UserSettingsModule (copy), UserSettingsMetadataModule (copy)
	return function(p2, p3)
		-- upvalues: Config (upval), IsPhoneVerifiedModule (upval), p1 (copy), UserSettingsModule (upval), UserSettingsMetadataModule (upval)
		local p4 = p2 or Config
		
		return {
			isPhoneVerified = IsPhoneVerifiedModule(p1)(p4.isPhoneVerified, p3),
			userSettings = UserSettingsModule(p1)(p4.userSettings, p3),
			userSettingsMetadata = UserSettingsMetadataModule(p1)(p4.userSettingsMetadata, p3)
		}
	end
end