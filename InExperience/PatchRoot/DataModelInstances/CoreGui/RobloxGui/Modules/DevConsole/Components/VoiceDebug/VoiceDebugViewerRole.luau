local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local GetFFlagDevConsoleVoiceDebugRoleSwitcherModule = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local config = {
	player = { "player" },
	creator = { "player", "creator" },
	builder = { "player", "creator", "builder" }
}

local function permittedRoles(p1)
	-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy), config (copy)
	return if GetFFlagDevConsoleVoiceDebugRoleSwitcherModule() then config[p1 or "builder"] or { "player" } else {}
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