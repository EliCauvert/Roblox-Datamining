-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = require(Parent.Http).Url
local _ = require(Parent.LuauPolyfill)
local NormalizeWidgetListInfoResponseToWidgetListInfoModule = require(script.Parent.normalizeWidgetListInfoResponseToWidgetListInfo)
local ConstantsModule = require(script.Parent.constants)
local _ = require(AvatarExperienceCatalog.Models.WidgetListInfo)
local MakeAXResponseHandlerModule = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)

return function(Callback, RequestId, Query)
	-- upvalues: Url (copy), MakeAXResponseHandlerModule (copy), NormalizeWidgetListInfoResponseToWidgetListInfoModule (copy), ConstantsModule (copy)
	local QueryString = Url:makeQueryString({ requestId = RequestId, query = Query })
	local Get, Get2 = Callback(`{Url.APIS_URL}marketplace-widgets/v1/widgets/search?{QueryString}`, "GET")
	
	return MakeAXResponseHandlerModule(Get, NormalizeWidgetListInfoResponseToWidgetListInfoModule, {
		modelMismatchCounter = ConstantsModule.FETCH_WIDGET_INFO_MODEL_MISMATCH_COUNTER_NAME,
		latencyCounter = ConstantsModule.FETCH_WIDGET_INFO_LATENCY_COUNTER_NAME
	}), Get2
end