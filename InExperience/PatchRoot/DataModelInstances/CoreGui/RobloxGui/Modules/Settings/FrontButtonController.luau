-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local TeleportService = game:GetService("TeleportService")
local CorePackages = game:GetService("CorePackages")
local PromiseModule = require(CorePackages.Packages.Promise)
local RoactModule = require(CorePackages.Packages.Roact)
local v1 = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Common.httpRequest)((game:GetService("HttpRbxApiService")))
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local GetGameNameAndDescriptionFunction = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription
local TeleportHistoryButtonsEngineFeature = game:GetEngineFeature("TeleportHistoryButtons")
local A = 0
local B = 0

if TeleportHistoryButtonsEngineFeature then
	local _
	B, _ = TeleportService:GetThirdPartyTeleportInfo(true)
end
if TeleportHistoryButtonsEngineFeature and B > 0 then
	A = B
end
local function truncateWithEllipsis(Text: string, A: number): string
	return if A < #Text then string.sub(Text, 1, A - 3) .. "..." else Text
end

local PlaceName = nil
local DeferResult = PromiseModule.defer(function(Callback: () -> ())
	-- upvalues: A (ref), GetGameNameAndDescriptionFunction (copy), v1 (copy), PlaceName (ref)
	if A > 0 then
		GetGameNameAndDescriptionFunction(v1, A):andThen(function(Result)
			-- upvalues: PlaceName (upval)
			local Name: string = Result.Name
			PlaceName = if #Name > 30 then string.sub(Name, 1, 27) .. "..." else Name
		end):await()
		Callback()
	else
		Callback()
	end
end)
local Methods = {
	getTooltipText = function()
		-- upvalues: PlaceName (ref), RobloxTranslatorModule (copy)
		if PlaceName == nil then
			return RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.ReturnFallback")
		else
			return RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.ReturnTo", { placeName = PlaceName })
		end
	end
}

function Methods.getTooltipTextTimeout()
	-- upvalues: PlaceName (ref), PromiseModule (copy), DeferResult (copy), Methods (copy)
	if PlaceName == nil then
		PromiseModule.any({ DeferResult, PromiseModule.delay(1) }):await()
	end
	return Methods.getTooltipText()
end

function Methods.getMenuText()
	-- upvalues: RoactModule (copy), Methods (copy), PlaceName (ref), DeferResult (copy)
	local Binding, Binding2 = RoactModule.createBinding(Methods.getTooltipText())
	
	if PlaceName == nil then
		pcall(function()
			-- upvalues: DeferResult (upval), Binding2 (copy), Methods (upval)
			DeferResult:andThen(function()
				-- upvalues: Binding2 (upval), Methods (upval)
				Binding2(Methods.getTooltipText())
			end)
		end)
	end
	return Binding
end

function Methods.initiateFrontButtonTeleport()
	-- upvalues: TeleportHistoryButtonsEngineFeature (copy), TeleportService (copy)
	if TeleportHistoryButtonsEngineFeature then
		TeleportService:TeleportTrustedBackForth(true)
	end
end

function Methods.hasReturnUniverse(): boolean
	-- upvalues: A (ref)
	return A > 0
end

return Methods