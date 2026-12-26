-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = require(Parent.Http).Url
local _ = require(Parent.LuauPolyfill)
local NormalizeWidgetListInfoResponseToWidgetListInfoModule = require(script.Parent.normalizeWidgetListInfoResponseToWidgetListInfo)
local ConstantsModule = require(script.Parent.constants)
local _ = require(AvatarExperienceCatalog.Models.WidgetListInfo)
local MakeAXResponseHandlerModule = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local _ = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)
local WidgetListBreakPointSizeMapModule = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointSizeMap)
local FFlagAXPassScreenSizeToWidgetApi = require(Parent.AvatarExperienceFlags).FFlagAXPassScreenSizeToWidgetApi

return function(Callback, RequestId, Context, p1)
	-- upvalues: Url (copy), FFlagAXPassScreenSizeToWidgetApi (copy), WidgetListBreakPointSizeMapModule (copy), MakeAXResponseHandlerModule (copy), NormalizeWidgetListInfoResponseToWidgetListInfoModule (copy), ConstantsModule (copy)
	local QueryString = Url:makeQueryString({
		requestId = RequestId,
		context = Context,
		screenSize = if FFlagAXPassScreenSizeToWidgetApi and p1 then WidgetListBreakPointSizeMapModule[p1] else nil
	})
	local Get, Get2 = Callback(`{Url.APIS_URL}marketplace-widgets/v1/widgets?{QueryString}`, "GET")
	
	return MakeAXResponseHandlerModule(Get, NormalizeWidgetListInfoResponseToWidgetListInfoModule, {
		modelMismatchCounter = ConstantsModule.FETCH_WIDGET_INFO_MODEL_MISMATCH_COUNTER_NAME,
		latencyCounter = ConstantsModule.FETCH_WIDGET_INFO_LATENCY_COUNTER_NAME
	}), Get2
end