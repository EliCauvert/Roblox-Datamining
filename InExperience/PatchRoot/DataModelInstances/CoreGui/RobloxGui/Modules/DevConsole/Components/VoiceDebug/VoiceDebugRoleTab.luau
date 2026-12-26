-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ImmutableModule = require(script.Parent.Parent.Parent.Immutable)
local MainViewVoiceDebugModule = require(script.Parent.MainViewVoiceDebug)
local GetFFlagDevConsoleVoiceDebugPlayerVisibleModule = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)

local function makeRoleTab(ViewerRole)
	-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), RoactModule (copy), MainViewVoiceDebugModule (copy), ImmutableModule (copy)
	return function(p1)
		-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (upval), RoactModule (upval), MainViewVoiceDebugModule (upval), ImmutableModule (upval), ViewerRole (copy)
		if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
			return RoactModule.createElement(MainViewVoiceDebugModule, ImmutableModule.JoinDictionaries(p1, { viewerRole = ViewerRole }))
		else
			return nil
		end
	end
end

local Player = VoiceDebugViewerRoleModule.Player

local function Player1(p1)
	-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), RoactModule (copy), MainViewVoiceDebugModule (copy), ImmutableModule (copy), Player (copy)
	if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
		return RoactModule.createElement(MainViewVoiceDebugModule, ImmutableModule.JoinDictionaries(p1, { viewerRole = Player }))
	else
		return nil
	end
end

local Creator = VoiceDebugViewerRoleModule.Creator

return {
	Player = Player1,
	Creator = function(p1)
		-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), RoactModule (copy), MainViewVoiceDebugModule (copy), ImmutableModule (copy), Creator (copy)
		if GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() then
			return RoactModule.createElement(MainViewVoiceDebugModule, ImmutableModule.JoinDictionaries(p1, { viewerRole = Creator }))
		else
			return nil
		end
	end
}