-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local MediaNodeRegistryModule = require(MomentsCommon.Media.mediaNodeRegistry)
local CreateVideoNodeModule = require(MomentsCommon.Media.Nodes.createVideoNode)
local CreateMusicNodeModule = require(MomentsCommon.Media.Nodes.createMusicNode)
local CreateTtsNodeModule = require(MomentsCommon.Media.Nodes.createTtsNode)
local CreateScreenshotNodeModule = require(MomentsCommon.Media.Nodes.createScreenshotNode)
local CreateTextOverlayNodeModule = require(MomentsCommon.Media.Nodes.createTextOverlayNode)
local CreateStickerOverlayNodeModule = require(MomentsCommon.Media.Nodes.createStickerOverlayNode)
local GetFFlagMomentsStickerButtonModule = require(MomentsCommon.Flags.GetFFlagMomentsStickerButton)

return function()
	-- upvalues: MediaNodeRegistryModule (copy), CreateVideoNodeModule (copy), CreateMusicNodeModule (copy), CreateTtsNodeModule (copy), CreateScreenshotNodeModule (copy), CreateTextOverlayNodeModule (copy), GetFFlagMomentsStickerButtonModule (copy), CreateStickerOverlayNodeModule (copy)
	local MediaNodeRegistryModuleResult = MediaNodeRegistryModule()
	MediaNodeRegistryModuleResult.register(CreateVideoNodeModule)
	MediaNodeRegistryModuleResult.register(CreateMusicNodeModule)
	MediaNodeRegistryModuleResult.register(CreateTtsNodeModule)
	MediaNodeRegistryModuleResult.register(CreateScreenshotNodeModule)
	MediaNodeRegistryModuleResult.register(CreateTextOverlayNodeModule)
	
	if GetFFlagMomentsStickerButtonModule() then
		MediaNodeRegistryModuleResult.register(CreateStickerOverlayNodeModule)
	end
	return MediaNodeRegistryModuleResult
end