-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local PromiseModule = require(Parent.Promise)
local HttpModule = require(Parent.Http)
local Url = HttpModule.Url
local RequestInternalWrapperFunction = HttpModule.NetworkLayers.requestInternalWrapper
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local ErrorsModule = require(script.Parent.Errors)
local MultiGetProductInfoModule = require(script.Parent.multiGetProductInfo)
local BuildShopDataFromWidgetsModule = require(script.Parent.buildShopDataFromWidgets)
local ShopDebugLoggerModule = require(InExperienceShop.Internal.ShopDebugLogger)
local FFlagUseShopRequestImplModule = require(InExperienceShop.Flags.FFlagUseShopRequestImpl)
local FIntExperienceShopWidgetRequestPriorityModule = require(InExperienceShop.Flags.FIntExperienceShopWidgetRequestPriority)
local RobuxCategoryName = ConstantsModule.ROBUX_CATEGORY_NAME
local Text = Url.APIS_URL .. "marketplace-widgets/v1/widgets/robux-widget"
local Config = { categories = {}, sections = {}, failedItems = {} }

local function buildRobuxWidgetUrl(RequestId): string --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Url (copy), Text (copy)
	return `{Text}?{Url:makeQueryString({ requestId = RequestId, universeId = game.GameId })}`
end

local function validateAndResolve(ResponseBody, Callback1: (any) -> (), Callback: (any) -> ()): boolean
	-- upvalues: ErrorsModule (copy)
	if typeof(ResponseBody) ~= "table" then
		Callback((ErrorsModule.schemaError("fetchRobuxWidgetsAfterPurchase: malformed response, expected { category = ... }", ResponseBody)))
		
		return false
	elseif ResponseBody.category == nil or typeof(ResponseBody.category) == "table" then
		Callback1(ResponseBody)
		
		return true
	else
		Callback((ErrorsModule.schemaError("fetchRobuxWidgetsAfterPurchase: malformed response, category must be a table", ResponseBody)))
		
		return false
	end
end

local function buildFromWidgetResponse(p1, MultiGetProductInfoModule)
	-- upvalues: PromiseModule (copy), Config (copy), RobuxCategoryName (copy), BuildShopDataFromWidgetsModule (copy)
	local Category = p1.category
	
	if Category == nil then
		return PromiseModule.resolve(Config)
	end
	local Items = {}
	
	for _, Item in ipairs(Category.items) do
		if Item.type == "Robux" then
			table.insert(Items, Item)
		end
	end
	return BuildShopDataFromWidgetsModule({
		categories = {
			{
				id = Category.id,
				name = RobuxCategoryName,
				items = Items,
				metadata = Category.metadata
			}
		}
	}, MultiGetProductInfoModule)
end

local function fetchViaGetAsyncFullUrl(RequestId)
	-- upvalues: PromiseModule (copy), Url (copy), Text (copy), ShopDebugLoggerModule (copy), HttpRbxApiService (copy), ErrorsModule (copy), HttpService (copy), validateAndResolve (copy), buildRobuxWidgetUrl (copy)
	return PromiseModule.new(function(p2, Callback)
		-- upvalues: RequestId (copy), Url (upval), Text (upval), ShopDebugLoggerModule (upval), HttpRbxApiService (upval), ErrorsModule (upval), HttpService (upval), validateAndResolve (upval), buildRobuxWidgetUrl (upval)
		task.spawn(function()
			-- upvalues: RequestId (upval), Url (upval), Text (upval), ShopDebugLoggerModule (upval), HttpRbxApiService (upval), Callback (copy), ErrorsModule (upval), HttpService (upval), validateAndResolve (upval), p2 (copy), buildRobuxWidgetUrl (upval)
			local RobuxWidgetUrl: string = buildRobuxWidgetUrl(RequestId)
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: RobuxWidgetUrl (copy)
				return "fetchRobuxWidgetsAfterPurchase: GET " .. RobuxWidgetUrl
			end)
			local StartTimerResult = ShopDebugLoggerModule.startTimer()
			local Success, Result = pcall(function()
				-- upvalues: HttpRbxApiService (upval), RobuxWidgetUrl (copy)
				return HttpRbxApiService:GetAsyncFullUrl(RobuxWidgetUrl)
			end)
			
			if not Success then
				ShopDebugLoggerModule.logElapsed("fetchRobuxWidgetsAfterPurchase: HTTP error", StartTimerResult)
				Callback((ErrorsModule.networkError("fetchRobuxWidgetsAfterPurchase: HTTP request failed", Result)))
				
				return
			end
			ShopDebugLoggerModule.logElapsed("fetchRobuxWidgetsAfterPurchase: HTTP response received", StartTimerResult)
			local Success1, Result1 = pcall(function()
				-- upvalues: HttpService (upval), Result (copy)
				return HttpService:JSONDecode(Result)
			end)
			
			if Success1 then
				validateAndResolve(Result1, p2, Callback)
			else
				Callback((ErrorsModule.parseError("fetchRobuxWidgetsAfterPurchase: response body is not valid JSON", Result1)))
			end
		end)
	end)
end

local function fetchViaRequestImpl(RequestId)
	-- upvalues: Url (copy), Text (copy), ShopDebugLoggerModule (copy), RequestInternalWrapperFunction (copy), HttpService (copy), FIntExperienceShopWidgetRequestPriorityModule (copy), PromiseModule (copy), validateAndResolve (copy), ErrorsModule (copy), buildRobuxWidgetUrl (copy)
	local RobuxWidgetUrl: string = buildRobuxWidgetUrl(RequestId)
	ShopDebugLoggerModule.logLazy(function(): string
		-- upvalues: RobuxWidgetUrl (copy)
		return "fetchRobuxWidgetsAfterPurchase: GET " .. RobuxWidgetUrl
	end)
	local StartTimerResult = ShopDebugLoggerModule.startTimer()
	
	return RequestInternalWrapperFunction(HttpService)(RobuxWidgetUrl, "GET", if FIntExperienceShopWidgetRequestPriorityModule == 0 then nil else { priority = FIntExperienceShopWidgetRequestPriorityModule }):andThen(function(Result)
		-- upvalues: ShopDebugLoggerModule (upval), StartTimerResult (copy), PromiseModule (upval), validateAndResolve (upval)
		ShopDebugLoggerModule.logElapsed("fetchRobuxWidgetsAfterPurchase: HTTP response received", StartTimerResult)
		
		return PromiseModule.new(function(p2, p3)
			-- upvalues: validateAndResolve (upval), Result (copy)
			validateAndResolve(Result.responseBody, p2, p3)
		end)
	end):catch(function(Err)
		-- upvalues: PromiseModule (upval), ErrorsModule (upval), ShopDebugLoggerModule (upval), StartTimerResult (copy)
		if typeof(Err) == "table" and Err.kind ~= nil then
			return PromiseModule.reject(Err)
		elseif typeof(Err) == "table" and Err.isJSONValid == false then
			return PromiseModule.reject((ErrorsModule.parseError("fetchRobuxWidgetsAfterPurchase: response body is not valid JSON", Err)))
		else
			ShopDebugLoggerModule.logElapsed("fetchRobuxWidgetsAfterPurchase: HTTP error", StartTimerResult)
			
			return PromiseModule.reject((ErrorsModule.networkError("fetchRobuxWidgetsAfterPurchase: HTTP request failed", Err)))
		end
	end)
end

local function fetchRobuxWidget(Guid)
	-- upvalues: RunService (copy), ShopDebugLoggerModule (copy), PromiseModule (copy), FFlagUseShopRequestImplModule (copy), fetchViaRequestImpl (copy), fetchViaGetAsyncFullUrl (copy)
	if RunService:IsStudio() and game.GameId == 0 then
		ShopDebugLoggerModule.logLazy(function(): string
			-- upvalues: Guid (copy)
			return "fetchRobuxWidgetsAfterPurchase: skipped unpublished Studio requestId=" .. Guid
		end)
		
		return PromiseModule.resolve({})
	elseif FFlagUseShopRequestImplModule then
		return fetchViaRequestImpl(Guid)
	else
		return fetchViaGetAsyncFullUrl(Guid)
	end
end

return {
	fetchRobuxWidgetsAfterPurchase = function()
		-- upvalues: HttpService (copy), ShopDebugLoggerModule (copy), fetchRobuxWidget (copy), buildFromWidgetResponse (copy), MultiGetProductInfoModule (copy)
		local Guid = HttpService:GenerateGUID(false)
		ShopDebugLoggerModule.logLazy(function(): string
			-- upvalues: Guid (copy)
			return "fetchRobuxWidgetsAfterPurchase: start requestId=" .. Guid
		end)
		
		return fetchRobuxWidget(Guid):andThen(function(Result)
			-- upvalues: buildFromWidgetResponse (upval), MultiGetProductInfoModule (upval)
			return buildFromWidgetResponse(Result, MultiGetProductInfoModule)
		end)
	end,
	buildFromWidgetResponse = buildFromWidgetResponse,
	EMPTY_SHOP_DATA = Config
}