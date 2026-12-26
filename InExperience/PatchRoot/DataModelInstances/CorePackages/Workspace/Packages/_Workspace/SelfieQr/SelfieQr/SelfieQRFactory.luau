-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local HttpService = game:GetService("HttpService")
local SelfieQr = script:FindFirstAncestor("SelfieQr")
local Parent = SelfieQr.Parent
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local ReactModule = require(Parent.React)
local RoactModule = require(Parent.Roact)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local SelfieQRConnectionModule = require(SelfieQr.SelfieQRConnection)
local RequestInternalWrapperFunction = require(Parent.Http).NetworkLayers.requestInternalWrapper
local Flag = false

local function v10(p1, p2)
	-- upvalues: ReactModule (copy), CoreScriptsRootProvider (copy), RoactServices (copy), RoactNetworking (copy), RequestInternalWrapperFunction (copy), HttpService (copy), RoactModule (copy)
	local Element = ReactModule.createElement(CoreScriptsRootProvider, {}, {
		RoactServicesProvider = ReactModule.createElement(RoactServices.ServiceProvider, {
			services = {
				[RoactNetworking] = RequestInternalWrapperFunction(HttpService)
			}
		}, p2)
	})
	
	return RoactModule.mount(ReactModule.createElement("Folder", nil, Element), p1, "SelfieQRRoot")
end

return {
	createFactory = function()
		-- upvalues: Flag (ref), v10 (copy), ReactModule (copy), SelfieQRConnectionModule (copy)
		local T = {}
		
		function T.mountCoreUI(p1)
			-- upvalues: Flag (upval), T (copy), v10 (upval), ReactModule (upval), SelfieQRConnectionModule (upval)
			if not Flag then
				Flag = true
				T._coreUiHandle = v10(p1, {
					SelfieQR = ReactModule.createElement(SelfieQRConnectionModule, {})
				})
			end
		end
		
		return T
	end
}