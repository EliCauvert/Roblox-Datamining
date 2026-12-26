-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local HttpModule = require(Parent.Http)
local HttpService = game:GetService("HttpService")
local PromiseModule = require(Parent.Promise)
local AvatarExperienceCatalogModule = require(Parent.AvatarExperienceCatalog)
local EnumsModule = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local GetWidgetListInfoFunction = AvatarExperienceCatalogModule.Api.getWidgetListInfo

local function extractWidgetContent(WidgetListInfo)
	local List = {}
	
	if WidgetListInfo == nil then
		return List
	end
	local Widgets = WidgetListInfo.widgets
	
	if Widgets == nil then
		return List
	end
	for _, Widget in pairs(Widgets) do
		local Content = Widget.content
		
		if Content ~= nil then
			for _, Value in Content do
				table.insert(List, { type = Value.type, id = Value.id })
			end
		end
	end
	return List
end

local function hydrateWidgetContent(Callback, Content)
	-- upvalues: HttpService (copy), HttpModule (copy), EnumsModule (copy)
	if #Content == 0 then
		return nil
	else
		return Callback(`{HttpModule.Url.APIS_URL}marketplace-widgets/v1/widgets/hydrate`, EnumsModule.RequestMethods.POST, { postBody = HttpService:JSONEncode({ Content = Content }) }):andThen(function(Result)
			return Result.responseBody
		end)
	end
end

local function processWidgetsResponseAndHydrate(p1, WidgetListInfo)
	-- upvalues: extractWidgetContent (copy), PromiseModule (copy), hydrateWidgetContent (copy)
	local ExtractWidgetContentResult = extractWidgetContent(WidgetListInfo)
	
	if #ExtractWidgetContentResult == 0 then
		return PromiseModule.resolve({
			hydrateResponseBody = nil,
			widgetListInfo = WidgetListInfo,
			widgetContent = ExtractWidgetContentResult
		})
	else
		return hydrateWidgetContent(p1, ExtractWidgetContentResult):andThen(function(Result)
			-- upvalues: WidgetListInfo (copy), ExtractWidgetContentResult (copy)
			return {
				widgetListInfo = WidgetListInfo,
				hydrateResponseBody = Result,
				widgetContent = ExtractWidgetContentResult
			}
		end)
	end
end

local function toGetWidgetListInfoRequestImpl(p1)
	return function(p2, p3)
		-- upvalues: p1 (copy)
		return p1(p2, p3)
	end
end

return {
	PROFILE_FRAMES_WIDGET_CONTEXT = "catalog-tab:profile-frames",
	buildHydrateUrl = function(): string
		-- upvalues: HttpModule (copy)
		return `{HttpModule.Url.APIS_URL}marketplace-widgets/v1/widgets/hydrate`
	end,
	extractWidgetContent = extractWidgetContent,
	fetchProfileFramesWidgets = function(Callback, p1)
		-- upvalues: HttpService (copy), GetWidgetListInfoFunction (copy), processWidgetsResponseAndHydrate (copy)
		return GetWidgetListInfoFunction(function(p2, p3)
			-- upvalues: Callback (copy)
			return Callback(p2, p3)
		end, if p1 and p1.requestId then p1.requestId else HttpService:GenerateGUID(false), "catalog-tab:profile-frames", nil):andThen(function(Result)
			-- upvalues: processWidgetsResponseAndHydrate (upval), Callback (copy)
			return processWidgetsResponseAndHydrate(Callback, Result)
		end)
	end
}