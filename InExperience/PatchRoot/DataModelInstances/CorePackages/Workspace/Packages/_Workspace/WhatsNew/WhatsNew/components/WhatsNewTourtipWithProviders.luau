local WhatsNew = script:FindFirstAncestor("WhatsNew")
local EnumsModule = require(WhatsNew.Enums)
local ReactModule = require(WhatsNew.Parent.React)
local UseWhatsNewRuntimeStateModule = require(WhatsNew.hooks.useWhatsNewRuntimeState)
local WhatsNewTourtipModule = require(script.Parent.WhatsNewTourtip)

return function(p1)
	-- upvalues: UseWhatsNewRuntimeStateModule (copy), EnumsModule (copy), ReactModule (copy), WhatsNewTourtipModule (copy)
	local UseWhatsNewRuntimeStateModuleResult = UseWhatsNewRuntimeStateModule()
	local HasGlobalStepIndex: boolean = UseWhatsNewRuntimeStateModuleResult.surface == EnumsModule.WhatsNewSurface.TourTip and (UseWhatsNewRuntimeStateModuleResult.currentEntry ~= nil and UseWhatsNewRuntimeStateModuleResult.globalStepIndex ~= nil)
	local Element = ReactModule.createElement(WhatsNewTourtipModule)
	
	return if HasGlobalStepIndex then p1.renderProviders(Element) else Element
end