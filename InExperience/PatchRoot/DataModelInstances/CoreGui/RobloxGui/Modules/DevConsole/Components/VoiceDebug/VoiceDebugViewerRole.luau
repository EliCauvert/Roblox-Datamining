-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local GetFFlagDevConsoleVoiceDebugRoleSwitcherModule = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local Config = {
	player = { "player" },
	creator = { "player", "creator" },
	builder = { "player", "creator", "builder" }
}

local function permittedRoles(p1)
	-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy), Config (copy)
	return if GetFFlagDevConsoleVoiceDebugRoleSwitcherModule() then Config[p1 or "builder"] or { "player" } else {}
end

return {
	Player = "player",
	Creator = "creator",
	Builder = "builder",
	isRoleView = function(p1): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then p1 == "player" or p1 == "creator" else false
	end,
	resolveTabRole = function(p1)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy)
		return ShouldShowVoiceDebugRoleViewsModule() and p1 or "builder"
	end,
	permittedRoles = permittedRoles,
	isPermitted = function(p1, Value): boolean
		-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy), permittedRoles (copy)
		return if GetFFlagDevConsoleVoiceDebugRoleSwitcherModule() then Value ~= nil and table.find(permittedRoles(p1), Value) ~= nil else false
	end,
	resolveViewerRole = function(p1, Value)
		-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy), permittedRoles (copy)
		if GetFFlagDevConsoleVoiceDebugRoleSwitcherModule() then
			local HasFoundIndex: boolean = if GetFFlagDevConsoleVoiceDebugRoleSwitcherModule() then Value ~= nil and table.find(permittedRoles(p1), Value) ~= nil else false
			
			return if HasFoundIndex then Value else p1
		else
			return nil
		end
	end
}