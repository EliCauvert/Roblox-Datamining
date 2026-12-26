-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local BackButtonControllerModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Settings.BackButtonController)
local InExperienceSideSheetModule = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local CoreScriptsRoactCommonModule = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local SideSheetTraversalButton = InExperienceSideSheetModule.SideSheetTraversalButton
local FFlagAddTraversalBackButton = CoreScriptsRoactCommonModule.Traversal.Flags.FFlagAddTraversalBackButton
local InGameMenuBackButton = Enum.AdTeleportMethod.InGameMenuBackButton
local HasReturnUniverse = not FFlagAddTraversalBackButton and BackButtonControllerModule.hasReturnUniverse()

local function SideSheetTraversalButtonContainer(p1)
	-- upvalues: ReactModule (copy), BackButtonControllerModule (copy), SideSheetTraversalButton (copy), InGameMenuBackButton (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(BackButtonControllerModule.getTooltipText())
	ReactModule.useEffect(function()
		-- upvalues: BackButtonControllerModule (upval), UseStateResult2 (copy)
		local Flag = true
		BackButtonControllerModule.onTooltipTextReady(function()
			-- upvalues: Flag (ref), UseStateResult2 (upval), BackButtonControllerModule (upval)
			if Flag then
				UseStateResult2(BackButtonControllerModule.getTooltipText())
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = false
		end
	end, {})
	
	if SideSheetTraversalButton == nil then
		return nil
	else
		return ReactModule.createElement(SideSheetTraversalButton, {
			layoutOrder = p1.layoutOrder,
			text = UseStateResult,
			onActivated = function()
				-- upvalues: BackButtonControllerModule (upval), InGameMenuBackButton (upval)
				BackButtonControllerModule.initiateBackButtonTeleport(InGameMenuBackButton)
			end
		})
	end
end

return if HasReturnUniverse and SideSheetTraversalButton ~= nil then ReactModule.memo(SideSheetTraversalButtonContainer) else nil