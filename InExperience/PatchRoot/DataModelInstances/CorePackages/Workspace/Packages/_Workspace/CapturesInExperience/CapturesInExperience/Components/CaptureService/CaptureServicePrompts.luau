-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local ConstantsModule = require(Parent.Constants)
local PromptConnectionsModule = require(Parent.Components.CaptureService.PromptConnections)
local PromptTypeModule = require(Parent.Enums.PromptType)
local SaveCapturesPromptModule = require(Parent.Components.CaptureService.SaveCapturesPrompt)
local ShareCapturePromptModule = require(Parent.Components.CaptureService.ShareCapturePrompt)
local CapturePermissionsPromptV2Module = require(Parent.Components.CaptureService.CapturePermissionsPromptV2)
local _ = require(Parent.Types)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local Map = {
	[PromptTypeModule.SaveCaptures] = SaveCapturesPromptModule,
	[PromptTypeModule.ShareCapture] = ShareCapturePromptModule
}

if game:GetEngineFeature("CaptureServiceGalleryPermissionPrompt") then
	Map[PromptTypeModule.CapturePermissions] = CapturePermissionsPromptV2Module
end
return function(_)
	-- upvalues: UseSelectorFunction (copy), ConstantsModule (copy), Map (copy), ReactModule (copy), PromptConnectionsModule (copy)
	local UseSelectorResult = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].Prompts[1]
	end)
	local PromptData = UseSelectorResult and UseSelectorResult.PromptData
	local PromptId = UseSelectorResult and UseSelectorResult.PromptId
	local PromptType = UseSelectorResult and UseSelectorResult.PromptType
	local Element = nil
	
	if PromptType then
		local Entry = Map[PromptType]
		
		if Entry then
			Element = ReactModule.createElement(Entry, { promptData = PromptData, promptId = PromptId })
		else
			error(`Unexpected prompt type: {PromptType}!`)
		end
	end
	return ReactModule.createElement(ReactModule.Fragment, {}, {
		PromptConnections = ReactModule.createElement(PromptConnectionsModule),
		Prompt = Element
	})
end