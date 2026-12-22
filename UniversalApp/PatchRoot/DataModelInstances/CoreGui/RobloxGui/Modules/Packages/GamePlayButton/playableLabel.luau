local HostFlagsModule = require(script:FindFirstAncestor("GamePlayButton").Parent.PlatformFlags.hostFlags)

return function(p1, p2, p3)
	-- upvalues: HostFlagsModule (copy)
	local PlayableText = if p3 then p3.playableText else nil
	local P0 = p1 or p3 ~= nil and p3.hidePlayableIcon == true
	local CompactPlay = if PlayableText == nil and p1 then "compactPlay" else nil
	local HostFlagsModuleResult = HostFlagsModule()
	
	if if HostFlagsModuleResult.FFlagLuaAppIconTextPlayButton then true elseif HostFlagsModuleResult.FFlagLuaAppTextOnlyPlayButton then true elseif HostFlagsModuleResult.FFlagLuaAppJoinTextPlayableButton then not HostFlagsModuleResult.FFlagLuaAppUnifyPlayButtonAllSurfacesIxp5 or p2 else false then
		return {
			textKey = if PlayableText == nil then if p1 then "compactPlay" elseif HostFlagsModuleResult.FFlagLuaAppUpdatePlayButtonText then "play" else "join" else nil,
			text = PlayableText,
			icon = if P0 then nil elseif HostFlagsModuleResult.FFlagLuaAppIconTextPlayButton then "playXLarge" else nil
		}
	end
	local Play: string? = nil
	
	if not P0 then
		local HasCompactPlay: boolean = CompactPlay ~= nil or PlayableText ~= nil and PlayableText ~= ""
		Play = if HasCompactPlay then "play" elseif HostFlagsModuleResult.FFlagLuaAppIconPlayButton then "playXLarge" else "play"
	end
	return { textKey = CompactPlay, text = PlayableText, icon = Play }
end