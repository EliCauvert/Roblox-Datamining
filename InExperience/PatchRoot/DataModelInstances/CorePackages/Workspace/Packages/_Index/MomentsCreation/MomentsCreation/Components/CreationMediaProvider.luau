-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local MomentsCommonModule = require(Parent.MomentsCommon)
local EnableAudioPlaybackInAppFunction = require(Parent.MediaPlayback).enableAudioPlaybackInApp
local FeedPlaybackSuspension = MomentsCommonModule.Media.feedPlaybackSuspension
local _ = require(MomentsCreation.Types.CreationFlowTypes)

return function(p1)
	-- upvalues: ReactModule (copy), EnableAudioPlaybackInAppFunction (copy), FeedPlaybackSuspension (copy)
	ReactModule.useEffect(function()
		-- upvalues: EnableAudioPlaybackInAppFunction (upval)
		EnableAudioPlaybackInAppFunction()
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: FeedPlaybackSuspension (upval)
		FeedPlaybackSuspension.setSuspended(true)
		
		return function()
			-- upvalues: FeedPlaybackSuspension (upval)
			FeedPlaybackSuspension.setSuspended(false)
		end
	end, {})
	
	return ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
end