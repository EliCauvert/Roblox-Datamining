local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local SharedFlagsModule = require(MomentsCommon.Parent.SharedFlags)
local MediaNodeRegistryModule = require(MomentsCommon.Media.mediaNodeRegistry)
local CreateVideoNodeModule = require(MomentsCommon.Media.Nodes.createVideoNode)
local CreateMusicNodeModule = require(MomentsCommon.Media.Nodes.createMusicNode)
local CreateTtsNodeModule = require(MomentsCommon.Media.Nodes.createTtsNode)
local CreateScreenshotNodeModule = require(MomentsCommon.Media.Nodes.createScreenshotNode)
local CreateTextOverlayNodeModule = require(MomentsCommon.Media.Nodes.createTextOverlayNode)
local CreateStickerOverlayNodeModule = require(MomentsCommon.Media.Nodes.createStickerOverlayNode)

return function()
	-- upvalues: MediaNodeRegistryModule (copy), CreateVideoNodeModule (copy), CreateMusicNodeModule (copy), CreateTtsNodeModule (copy), CreateScreenshotNodeModule (copy), CreateTextOverlayNodeModule (copy), SharedFlagsModule (copy), CreateStickerOverlayNodeModule (copy)
	local MediaNodeRegistryModuleResult = MediaNodeRegistryModule()
	MediaNodeRegistryModuleResult.register(CreateVideoNodeModule)
	MediaNodeRegistryModuleResult.register(CreateMusicNodeModule)
	MediaNodeRegistryModuleResult.register(CreateTtsNodeModule)
	MediaNodeRegistryModuleResult.register(CreateScreenshotNodeModule)
	MediaNodeRegistryModuleResult.register(CreateTextOverlayNodeModule)
	
	if SharedFlagsModule.FFlagMomentsStickerButton then
		MediaNodeRegistryModuleResult.register(CreateStickerOverlayNodeModule)
	end
	return MediaNodeRegistryModuleResult
end