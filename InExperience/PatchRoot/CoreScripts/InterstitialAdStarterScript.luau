local CorePackages = game:GetService("CorePackages")

if game:DefineFastFlag("LuaAppInterstitialAdErrorReporting", false) then
	local Selected = select(2, ...)
	local Selected1 = select(5, ...)
	local Success, Result = pcall(function()
		-- upvalues: Selected1 (copy), Selected (copy)
		local ScriptContext = game:GetService("ScriptContext")
		local Callback = require(game:GetService("CoreGui").RobloxGui.Modules.ErrorReporting.createCoreScriptErrorReporter)({
			dataModel = "InterstitialAd",
			isReportableScript = function(): boolean
				return true
			end,
			placeId = Selected1.placeId,
			userId = Selected
		})
		
		if Callback ~= nil then
			ScriptContext.ErrorDetailed:Connect(Callback)
		end
	end)
	
	if not Success then
		warn(("Interstitial ad error reporting failed to start:\n%s"):format((tostring(Result))))
	end
end
require(CorePackages.Packages.UIBlox).init(require(CorePackages.Workspace.Packages.CoreScriptsInitializer).UIBloxInGameConfig)
local InterstitialAdPlayerModule = require(CorePackages.Workspace.Packages.InterstitialAdPlayer)
local Ad, UserId, Finished, VisibilityChanged, Experience, ScreenOrientationRequested = ...
InterstitialAdPlayerModule.mount(InterstitialAdPlayerModule.createEngineHost({
	ad = Ad,
	userId = UserId,
	experience = Experience,
	finished = Finished,
	visibilityChanged = VisibilityChanged,
	screenOrientationRequested = ScreenOrientationRequested
}))