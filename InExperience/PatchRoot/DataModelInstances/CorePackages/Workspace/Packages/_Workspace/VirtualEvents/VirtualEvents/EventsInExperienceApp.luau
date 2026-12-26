-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local HttpService = game:GetService("HttpService")
local ReactModule = require(Parent1.React)
local RoactCompatModule = require(Parent1.RoactCompat)
local RoactNetworking = require(Parent1.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent1.RoactServices).RoactServices
local RequestInternalWrapperFunction = require(Parent1.Http).NetworkLayers.requestInternalWrapper
local CoreScriptsRootProvider = require(Parent1.CoreScriptsRoactCommon).CoreScriptsRootProvider
local EventInExperiencePromptsModule = require(Parent.Components.CoreUI.EventInExperiencePrompts)

local function v9(p1, p2)
	-- upvalues: ReactModule (copy), CoreScriptsRootProvider (copy), RoactServices (copy), RoactNetworking (copy), RequestInternalWrapperFunction (copy), HttpService (copy), RoactCompatModule (copy)
	local Element = ReactModule.createElement(CoreScriptsRootProvider, {}, {
		RoactServicesProvider = ReactModule.createElement(RoactServices.ServiceProvider, {
			services = {
				[RoactNetworking] = RequestInternalWrapperFunction(HttpService)
			}
		}, p2)
	})
	
	return RoactCompatModule.mount(ReactModule.createElement("Folder", nil, Element), p1, "EventsInExperienceRoot")
end

return {
	createApp = function()
		-- upvalues: v9 (copy), ReactModule (copy), EventInExperiencePromptsModule (copy), RoactCompatModule (copy)
		local Config = { _coreUiHandle = nil }
		
		function Config.mountCoreUI(p1)
			-- upvalues: Config (copy), v9 (upval), ReactModule (upval), EventInExperiencePromptsModule (upval)
			Config._coreUiHandle = v9(p1, {
				EventInExperiencePrompts = ReactModule.createElement(EventInExperiencePromptsModule)
			})
		end
		
		function Config.unMountCoreUI()
			-- upvalues: Config (copy), RoactCompatModule (upval)
			if Config._coreUiHandle then
				RoactCompatModule.unmount(Config._coreUiHandle)
				Config._coreUiHandle = nil
			end
		end
		
		return Config
	end
}