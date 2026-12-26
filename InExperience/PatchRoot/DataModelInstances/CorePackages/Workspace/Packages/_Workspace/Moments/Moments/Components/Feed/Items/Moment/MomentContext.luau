-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local ReactModule = require(Parent.React)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactOtterModule = require(Parent.ReactOtter)
local SignalsModule = require(Parent.Signals)
local GetFFlagMomentsRenderPostAssetsModule = require(Parent.MomentsCommon.GetFFlagMomentsRenderPostAssets)
local CreateMomentStoreModule = require(script.Parent.createMomentStore)
local MediaPreloadProvider = MomentsCommonModule.Media.MediaPreloadProvider
local Data = { duration = 0.08, easingStyle = Enum.EasingStyle.Quad }
local Context = ReactModule.createContext(nil)

return table.freeze({
	Context = Context,
	Provider = function(p1)
		-- upvalues: ReactModule (copy), CreateMomentStoreModule (copy), GetFFlagMomentsRenderPostAssetsModule (copy), MediaPreloadProvider (copy), SignalsModule (copy), ReactOtterModule (copy), Data (copy), Context (copy)
		local Data1 = p1.data
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: CreateMomentStoreModule (upval), Data1 (copy)
			return CreateMomentStoreModule(Data1)
		end, {
			if GetFFlagMomentsRenderPostAssetsModule() then p1.dataVersion or false else nil
		})
		local UseMediaControllerProviderResult = MediaPreloadProvider.useMediaControllerProvider()
		local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
		ReactModule.useEffect(function()
			-- upvalues: SignalsModule (upval), UseMediaControllerProviderResult (copy), Data1 (copy), UseStateResult2 (copy)
			return (SignalsModule.createEffect(function(p2)
				-- upvalues: UseMediaControllerProviderResult (upval), Data1 (upval), UseStateResult2 (upval)
				if UseMediaControllerProviderResult == nil then return end
				local Controller = UseMediaControllerProviderResult.getControllerMap(p2)[Data1.momentId]
				
				if Controller ~= nil then
					UseStateResult2(Controller)
				end
			end))
		end, { Data1.momentId, UseMediaControllerProviderResult })
		local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
		ReactModule.useEffect(function()
			-- upvalues: SignalsModule (upval), UseMemoResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Data (upval)
			return (SignalsModule.createEffect(function(p2)
				-- upvalues: UseMemoResult (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), Data (upval)
				UseAnimatedBindingResult2(ReactOtterModule.ease(if UseMemoResult.getIsScrubbing(p2) then 1 else 0, Data))
			end))
		end, { UseMemoResult })
		
		return ReactModule.createElement(Context.Provider, {
			value = ReactModule.useMemo(function()
				-- upvalues: Data1 (copy), UseStateResult (copy), UseMemoResult (copy), UseAnimatedBindingResult (copy)
				return {
					momentId = Data1.momentId,
					controller = UseStateResult,
					store = UseMemoResult,
					animationRatio = UseAnimatedBindingResult
				}
			end, {
				Data1.momentId,
				UseStateResult,
				UseMemoResult,
				UseAnimatedBindingResult
			})
		}, p1.children)
	end,
	useMoment = function()
		-- upvalues: ReactModule (copy), Context (copy)
		local UseContextResult = ReactModule.useContext(Context)
		
		if UseContextResult == nil then
			error("useMoment must be used within a MomentProvider")
		end
		return UseContextResult
	end,
	SCRUB_FADE_SECONDS = Data.duration
})