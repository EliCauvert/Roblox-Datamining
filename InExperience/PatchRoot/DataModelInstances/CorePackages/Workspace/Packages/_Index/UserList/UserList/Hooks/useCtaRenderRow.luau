-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local ProfileCtaServiceModule = require(Parent.ProfileCtaService)
local EnumsModule = require(UserList.Common.Enums)
local _ = require(UserList.Common.Types)
local CtaRowModule = require(UserList.Cta.CtaRow)
local SurfaceJoinCtaRowModule = require(UserList.Cta.SurfaceJoinCtaRow)
local UseCtaActionHandlersModule = require(script.Parent.useCtaActionHandlers)
local ConstantsModule = require(UserList.Common.Constants)
local FFlagUserListCanonicalCtaAnalyticsModule = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListDefaultCtaWidths = require(Parent.SharedFlags).FFlagUserListDefaultCtaWidths
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local ProfileCTAService = ProfileCtaServiceModule.ProfileCTAService
local T = {}

return function(Tbl, Callback)
	-- upvalues: ReactModule (copy), ProfileCTAService (copy), UseCtaActionHandlersModule (copy), FFlagUserListDefaultCtaWidths (copy), ConstantsModule (copy), FFlagUserListSurfaceExtensions (copy), SurfaceJoinCtaRowModule (copy), CtaRowModule (copy), EnumsModule (copy), T (copy), FFlagUserListCanonicalCtaAnalyticsModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: ProfileCTAService (upval)
		local ConnectRealTimeUpdatesResult = ProfileCTAService.connectRealTimeUpdates()
		
		return function()
			-- upvalues: ConnectRealTimeUpdatesResult (copy)
			ConnectRealTimeUpdatesResult.Disconnect()
		end
	end, {})
	local UseCtaActionHandlersModuleResult = UseCtaActionHandlersModule(Tbl)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagUserListDefaultCtaWidths (upval), Tbl (copy), ConstantsModule (upval)
		if FFlagUserListDefaultCtaWidths and Tbl and (Tbl.primaryCtaMinWidth == nil or Tbl.primaryCtaMaxWidth == nil) then
			local Copy = table.clone(Tbl)
			Copy.primaryCtaMinWidth = Tbl.primaryCtaMinWidth or ConstantsModule.DEFAULT_PRIMARY_CTA_MIN_WIDTH
			Copy.primaryCtaMaxWidth = Tbl.primaryCtaMaxWidth or ConstantsModule.DEFAULT_PRIMARY_CTA_MAX_WIDTH
			
			return Copy
		else
			return Tbl
		end
	end, { Tbl })
	
	return ReactModule.useMemo(function()
		-- upvalues: FFlagUserListSurfaceExtensions (upval), UseMemoResult (copy), SurfaceJoinCtaRowModule (upval), CtaRowModule (upval), EnumsModule (upval), Callback (copy), T (upval), ReactModule (upval), UseCtaActionHandlersModuleResult (copy), FFlagUserListCanonicalCtaAnalyticsModule (upval)
		local SurfaceJoinCtaRowModule1 = if FFlagUserListSurfaceExtensions and UseMemoResult and UseMemoResult.join then SurfaceJoinCtaRowModule else CtaRowModule
		
		return function(Callback1, Entity, p1)
			-- upvalues: EnumsModule (upval), Callback (upval), T (upval), ReactModule (upval), SurfaceJoinCtaRowModule1 (copy), UseCtaActionHandlersModuleResult (upval), UseMemoResult (upval), FFlagUserListCanonicalCtaAnalyticsModule (upval)
			if Entity.type == EnumsModule.EntityType.User then
				return ReactModule.createElement(SurfaceJoinCtaRowModule1, {
					createRow = Callback1,
					entity = Entity,
					actionHandlers = UseCtaActionHandlersModuleResult,
					ctaConfig = UseMemoResult,
					index = if FFlagUserListCanonicalCtaAnalyticsModule then p1 elseif Callback then p1 else nil,
					renderRow = Callback
				})
			elseif Callback then
				return Callback(Callback1, Entity, p1)
			else
				return Callback1(T)
			end
		end
	end, {
		UseCtaActionHandlersModuleResult,
		UseMemoResult,
		Callback
	})
end