-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local ServerDrivenUiModule = require(Parent.ServerDrivenUi)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local ReactModule = require(Parent.React)
local ReportModalImpressionModule = require(ServerTriggeredModals.reportModalImpression)
local SendModalImpressionEventFunction = require(Parent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local RoactServiceTagsModule = require(Parent.RoactServiceTags)
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local AppPage = RobloxAppEnumsModule.AppPage
local UseSduiContextFunction = ServerDrivenUiModule.useSduiContext
local SduiComponent = ServerDrivenUiModule.SduiComponent

return ReactModule.memo(function(p1)
	-- upvalues: UseRoactServiceFunction (copy), RoactServiceTagsModule (copy), UseSduiContextFunction (copy), AppPage (copy), ReactModule (copy), ReportModalImpressionModule (copy), SendModalImpressionEventFunction (copy), SduiComponent (copy)
	local UseRoactServiceResult = UseRoactServiceFunction(RoactServiceTagsModule.RoactNetworking)
	local UseSduiContextResult = UseSduiContextFunction({ appPage = AppPage.Home, dataUpdatedTimestamp = os.time() })
	local ModalId = p1.modalId
	local ModalType = p1.modalType
	ReactModule.useEffect(function()
		-- upvalues: ReportModalImpressionModule (upval), UseRoactServiceResult (copy), ModalId (copy), ModalType (copy), SendModalImpressionEventFunction (upval)
		ReportModalImpressionModule(UseRoactServiceResult, ModalId, ModalType)
		SendModalImpressionEventFunction(ModalId, ModalType)
	end, {})
	
	return ReactModule.createElement(SduiComponent, {
		debugName = "SduiModal",
		componentConfig = p1.sduiComponentConfig,
		sduiContext = UseSduiContextResult
	})
end)