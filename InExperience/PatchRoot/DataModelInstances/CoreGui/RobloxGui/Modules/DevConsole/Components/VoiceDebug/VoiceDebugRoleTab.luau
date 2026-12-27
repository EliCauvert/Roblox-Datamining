local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ImmutableModule = require(script.Parent.Parent.Parent.Immutable)
local MainViewVoiceDebugModule = require(script.Parent.MainViewVoiceDebug)
local GetFFlagDevConsoleVoiceDebugPlayerVisibleModule = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)

local function _(ViewerRole)
	-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), RoactModule (copy), MainViewVoiceDebugModule (copy), ImmutableModule (copy)
	return function(p1)
		-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (upval), RoactModule (upval), MainViewVoiceDebugModule (upval), ImmutableModule (upval), ViewerRole (copy)
		return if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then RoactModule.createElement(MainViewVoiceDebugModule, ImmutableModule.JoinDictionaries(p1, { viewerRole = ViewerRole })) else nil
	end
end

local Player = VoiceDebugViewerRoleModule.Player

local function Player1(p1)
	-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), RoactModule (copy), MainViewVoiceDebugModule (copy), ImmutableModule (copy), Player (copy)
	return if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then RoactModule.createElement(MainViewVoiceDebugModule, ImmutableModule.JoinDictionaries(p1, { viewerRole = Player })) else nil
end

local Creator = VoiceDebugViewerRoleModule.Creator

return {
	Player = Player1,
	Creator = function(p1)
		-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), RoactModule (copy), MainViewVoiceDebugModule (copy), ImmutableModule (copy), Creator (copy)
		return if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then RoactModule.createElement(MainViewVoiceDebugModule, ImmutableModule.JoinDictionaries(p1, { viewerRole = Creator })) else nil
	end
}