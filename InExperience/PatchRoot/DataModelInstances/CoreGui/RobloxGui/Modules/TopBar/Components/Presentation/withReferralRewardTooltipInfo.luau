-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local HttpRequestModule = require(CorePackages.Packages.HttpRequest)
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
	end,
	maxRetryCount = if require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("WithReferralRewardTooltipInfoHttpRetryCount", 4) else nil
})
local Url = require(CorePackages.Workspace.Packages.Http).Url
local UseLocalizationFunction = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local CryoModule = require(CorePackages.Packages.Cryo)

function GetReferralRewardTooltipInfo()
	-- upvalues: Url (copy), ConfigResult (copy)
	local QueryString = Url:makeQueryString({ UniverseId = game.GameId })
	
	return ConfigResult(string.format("%sreferral-reward-metadata/v1/get-reward-metadata?%s", Url.APIS_URL, QueryString), "GET")
end

function withReferralRewardTooltipInfo(p1)
	-- upvalues: CryoModule (copy), ReactModule (copy), UseLocalizationFunction (copy)
	return function(p2)
		-- upvalues: CryoModule (upval), ReactModule (upval), UseLocalizationFunction (upval), p1 (copy)
		local JoinResult = CryoModule.Dictionary.join(p2, { referralRewardTooltipText = "" })
		local UseStateResult, UseStateResult2 = ReactModule.useState("")
		ReactModule.useEffect(function()
			-- upvalues: UseStateResult2 (copy)
			GetReferralRewardTooltipInfo():andThen(function(Result)
				-- upvalues: UseStateResult2 (upval)
				if Result and Result.responseBody and Result.responseBody.name then
					UseStateResult2(Result.responseBody.name)
					task.delay(4, function()
						-- upvalues: UseStateResult2 (upval)
						UseStateResult2("")
					end)
				end
			end):catch(function(Err)
				warn(Err)
			end)
		end, {})
		local UseLocalizationResult = UseLocalizationFunction({
			referralRewardTooltipText = {
				"CoreScripts.TopBar.RobloxMenuReferralRewardTooltip",
				referralRewardName = UseStateResult
			}
		})
		
		if UseStateResult ~= "" then
			JoinResult = CryoModule.Dictionary.join(JoinResult, {
				referralRewardTooltipText = UseLocalizationResult.referralRewardTooltipText
			})
		end
		return ReactModule.createElement(p1, JoinResult)
	end
end

return withReferralRewardTooltipInfo