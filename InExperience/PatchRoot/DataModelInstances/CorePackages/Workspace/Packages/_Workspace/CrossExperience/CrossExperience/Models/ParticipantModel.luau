-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DependenciesModule = require(script:FindFirstAncestor("CrossExperience").dependencies)
local FFlagEnablePartyVoiceChangersInLua = DependenciesModule.SharedFlags.FFlagEnablePartyVoiceChangersInLua
local T = DependenciesModule.t
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.format(p1)
	-- upvalues: Module (copy), FFlagEnablePartyVoiceChangersInLua (copy)
	return (Module.new({
		userId = p1.userId,
		isLocalUser = p1.isLocalUser,
		username = p1.username,
		displayname = p1.displayname,
		isMuted = p1.isMuted,
		isMutedLocally = p1.isMutedLocally,
		isVoiceChangerActive = if FFlagEnablePartyVoiceChangersInLua then p1.isVoiceChangerActive else nil,
		isVoiceChangerHearMyselfActive = if FFlagEnablePartyVoiceChangersInLua then p1.isVoiceChangerHearMyselfActive else nil,
		selectedVoicePack = if FFlagEnablePartyVoiceChangersInLua then p1.selectedVoicePack else nil
	}))
end

Module.isValid = if FFlagEnablePartyVoiceChangersInLua then T.strictInterface({
	userId = T.number,
	isLocalUser = T.boolean,
	username = T.string,
	displayname = T.string,
	isMuted = T.boolean,
	isMutedLocally = T.boolean,
	isVoiceChangerActive = T.boolean,
	isVoiceChangerHearMyselfActive = T.boolean,
	selectedVoicePack = T.string
}) else T.strictInterface({
	userId = T.number,
	isLocalUser = T.boolean,
	username = T.string,
	displayname = T.string,
	isMuted = T.boolean,
	isMutedLocally = T.boolean
})

return Module