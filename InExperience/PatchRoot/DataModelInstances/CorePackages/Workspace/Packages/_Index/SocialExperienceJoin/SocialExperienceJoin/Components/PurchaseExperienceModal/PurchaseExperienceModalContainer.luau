-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local NavigationModule = require(Parent.Navigation)
local RobloxAppNavigationModule = require(Parent.RobloxAppNavigation)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local PromiseModule = require(Parent.Promise)
local PurchaseExperienceModalModule = require(script.Parent.PurchaseExperienceModal)
local PurchaseProductByIdModule = require(SocialExperienceJoin.Networking.PurchaseProductById)
local ConstantsModule = require(SocialExperienceJoin.Common.Constants)
local InitializeSocialExperienceJoinAnalyticsModule = require(SocialExperienceJoin.Analytics.initializeSocialExperienceJoinAnalytics)
local EventNamesModule = require(SocialExperienceJoin.Analytics.EventNames)
local RoduxKey = ConstantsModule.RODUX_KEY
local UseNavigationFunction = NavigationModule.useNavigation
local UseNavigationPropsFunction = RobloxAppNavigationModule.useNavigationProps
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local PurchaseExperienceStatusModule = require(SocialExperienceJoin.Analytics.PurchaseExperienceStatus)

return function()
	-- upvalues: UseNavigationFunction (copy), UseDispatchFunction (copy), UseNavigationPropsFunction (copy), UseScreenSizeFunction (copy), ReactModule (copy), InitializeSocialExperienceJoinAnalyticsModule (copy), UseSelectorFunction (copy), RoduxKey (copy), EventNamesModule (copy), PurchaseExperienceStatusModule (copy), PurchaseProductByIdModule (copy), ConstantsModule (copy), PromiseModule (copy), PurchaseExperienceModalModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationPropsResult = UseNavigationPropsFunction(function(UniverseId, p1)
		return {
			universeId = UniverseId,
			userId = p1.userId,
			openGameDetailsPeekView = p1.openGameDetailsPeekView,
			analyticProps = p1.analyticProps
		}
	end)
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: InitializeSocialExperienceJoinAnalyticsModule (upval), UseNavigationPropsResult (copy)
		return InitializeSocialExperienceJoinAnalyticsModule(UseNavigationPropsResult.analyticProps)
	end, { UseNavigationPropsResult.analyticProps })
	local UseSelectorResult = UseSelectorFunction(function(p1)
		-- upvalues: RoduxKey (upval), UseNavigationPropsResult (copy)
		return p1[RoduxKey].Games.productInfoByGameId[UseNavigationPropsResult.universeId]
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		-- upvalues: RoduxKey (upval), UseNavigationPropsResult (copy)
		return p1[RoduxKey].Games.byGameId[UseNavigationPropsResult.universeId]
	end)
	
	local function v22() --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseMemoResult (copy), EventNamesModule (upval), PurchaseExperienceStatusModule (upval), UseNavigationPropsResult (copy)
		UseMemoResult.fireAnalyticsEvent(EventNamesModule.PurchaseExperienceAttempt, {
			status = PurchaseExperienceStatusModule.Success,
			universeId = UseNavigationPropsResult.universeId,
			profileUserId = UseNavigationPropsResult.userId
		})
	end
	
	local function v23(_) --[[ Line: 72 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseMemoResult (copy), EventNamesModule (upval), PurchaseExperienceStatusModule (upval), UseNavigationPropsResult (copy)
		UseMemoResult.fireAnalyticsEvent(EventNamesModule.PurchaseExperienceAttempt, {
			status = PurchaseExperienceStatusModule.PurchaseError,
			universeId = UseNavigationPropsResult.universeId,
			profileUserId = UseNavigationPropsResult.userId
		})
	end
	
	local function v24(_) --[[ Line: 81 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseMemoResult (copy), EventNamesModule (upval), PurchaseExperienceStatusModule (upval), UseNavigationPropsResult (copy)
		UseMemoResult.fireAnalyticsEvent(EventNamesModule.PurchaseExperienceAttempt, {
			status = PurchaseExperienceStatusModule.NetworkError,
			universeId = UseNavigationPropsResult.universeId,
			profileUserId = UseNavigationPropsResult.userId
		})
	end
	
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (copy)
		UseNavigationResult.pop()
	end, { UseNavigationResult })
	
	return ReactModule.createElement(PurchaseExperienceModalModule, {
		cancelPurchase = ReactModule.useCallback(function()
			-- upvalues: UseMemoResult (copy), EventNamesModule (upval), UseNavigationPropsResult (copy), UseResult (copy)
			UseMemoResult.fireAnalyticsEvent(EventNamesModule.CancelPurchaseExperience, {
				universeId = UseNavigationPropsResult.universeId,
				profileUserId = UseNavigationPropsResult.userId
			})
			UseResult()
		end, {
			UseResult,
			UseMemoResult,
			UseNavigationPropsResult.universeId
		}),
		experienceName = UseSelectorResult1.name,
		price = UseSelectorResult.price,
		purchaseExperience = ReactModule.useCallback(function()
			-- upvalues: UseMemoResult (copy), EventNamesModule (upval), UseNavigationPropsResult (copy), UseDispatchResult (copy), PurchaseProductByIdModule (upval), UseSelectorResult (copy), ConstantsModule (upval), PromiseModule (upval), UseResult (copy), PurchaseExperienceStatusModule (upval), v22 (copy), v23 (copy), v24 (copy)
			UseMemoResult.fireAnalyticsEvent(EventNamesModule.PurchaseExperience, {
				universeId = UseNavigationPropsResult.universeId,
				profileUserId = UseNavigationPropsResult.userId
			})
			
			local function _()
				-- upvalues: UseDispatchResult (upval), PurchaseProductByIdModule (upval), UseSelectorResult (upval), ConstantsModule (upval)
				return UseDispatchResult(PurchaseProductByIdModule.API(UseSelectorResult.productId, {
					expectedCurrency = ConstantsModule.RobuxCurrency,
					expectedPrice = UseSelectorResult.price,
					expectedSellerId = UseSelectorResult.sellerId
				}))
			end
			
			UseDispatchResult(PurchaseProductByIdModule.API(UseSelectorResult.productId, {
				expectedCurrency = ConstantsModule.RobuxCurrency,
				expectedPrice = UseSelectorResult.price,
				expectedSellerId = UseSelectorResult.sellerId
			})):andThen(function(Result)
				-- upvalues: PromiseModule (upval)
				local ResponseBody = Result.responseBody
				
				return type(ResponseBody) == "table" and ResponseBody or PromiseModule.reject()
			end):andThen(function(Result)
				-- upvalues: UseResult (upval), UseMemoResult (upval), EventNamesModule (upval), PurchaseExperienceStatusModule (upval), UseNavigationPropsResult (upval), v22 (upval), v23 (upval)
				UseResult()
				
				if Result.purchased then
					v22()
				else
					v23()
				end
			end):catch(function(_)
				-- upvalues: UseResult (upval), UseMemoResult (upval), EventNamesModule (upval), PurchaseExperienceStatusModule (upval), UseNavigationPropsResult (upval), v24 (upval)
				UseResult()
				v24()
			end)
		end, {
			UseDispatchResult,
			UseSelectorResult.productId,
			UseSelectorResult.price,
			UseSelectorResult.sellerId,
			UseResult
		}),
		screenSize = UseScreenSizeResult
	})
end