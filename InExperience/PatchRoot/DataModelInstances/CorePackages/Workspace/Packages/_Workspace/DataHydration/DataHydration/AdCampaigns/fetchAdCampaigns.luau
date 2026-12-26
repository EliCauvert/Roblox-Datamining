-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpService = game:GetService("HttpService")
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local _ = require(script.Parent.AdCampaignsTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function fetchBillingAccounts(p1)
	-- upvalues: FetchFunction (copy), UrlBase (copy), AsPromiseFunction (copy)
	return AsPromiseFunction((FetchFunction({
		method = "GET",
		analyticsKey = "ads-billing-accounts.list",
		network = p1.network,
		url = (p1.baseUrl or UrlBase.APIS) .. "/ads-management/v1/billing-accounts",
		decode = function(p2)
			local BillingAccounts = if type(p2) == "table" then p2.billingAccounts else nil
			
			if type(BillingAccounts) ~= "table" then
				error("Billing accounts response is missing billingAccounts")
			end
			return BillingAccounts
		end
	})))
end

local function mapCampaign(p1)
	local Schedule = p1.schedule or {}
	
	return {
		id = p1.id,
		name = p1.name,
		status = p1.status,
		deliveryStatus = p1.deliveryStatus,
		targetUniverseId = p1.targetUniverseId,
		schedule = {
			startTime = Schedule.startTime,
			durationInDays = if type(Schedule.durationInDays) == "number" then Schedule.durationInDays else 0
		}
	}
end

local function fetchAllCampaigns(p1)
	-- upvalues: UrlBase (copy), PromiseModule (copy), HttpService (copy), FetchFunction (copy), AsPromiseFunction (copy), mapCampaign (copy)
	local BaseUrl = p1.baseUrl or UrlBase.APIS
	
	return PromiseModule.new(function(Callback, Callback1)
		-- upvalues: BaseUrl (copy), HttpService (upval), FetchFunction (upval), p1 (copy), AsPromiseFunction (upval), mapCampaign (upval)
		local List = {}
		
		local function fetchPage(NextPageToken, A)
			-- upvalues: BaseUrl (upval), HttpService (upval), FetchFunction (upval), p1 (upval), AsPromiseFunction (upval), List (copy), mapCampaign (upval), Callback (copy), Callback1 (copy), fetchPage (copy)
			local MaxPageSizeName: string = ("%s%s?maxPageSize=%d"):format(BaseUrl, "/ads-management/v1/campaigns", 100)
			
			if NextPageToken ~= nil and NextPageToken ~= "" then
				MaxPageSizeName ..= "&pageToken=" .. HttpService:UrlEncode(NextPageToken)
			end
			AsPromiseFunction((FetchFunction({
				method = "GET",
				analyticsKey = "ads-campaigns.list",
				network = p1.network,
				url = MaxPageSizeName,
				decode = function(p2)
					return p2
				end
			}))):andThen(function(Result)
				-- upvalues: List (upval), mapCampaign (upval), Callback (upval), A (copy), Callback1 (upval), fetchPage (upval)
				local Campaigns = if Result == nil then nil else Result.campaigns
				
				if Campaigns ~= nil then
					for _, Campaign in Campaigns do
						table.insert(List, (mapCampaign(Campaign)))
					end
				end
				local NextPageToken = if Result == nil then nil else Result.nextPageToken
				
				if NextPageToken == nil or NextPageToken == "" then
					Callback(List)
					
					return
				end
				if A >= 10 then
					Callback1({
						errorMessage = "Ad campaigns pagination exceeded the page limit"
					})
				else
					fetchPage(NextPageToken, A + 1)
				end
			end):catch(function(Err)
				-- upvalues: Callback1 (upval)
				Callback1(Err)
			end)
		end
		
		fetchPage(nil, 1)
	end)
end

return {
	fetchAdCampaigns = function(p2)
		-- upvalues: PromiseModule (copy), fetchBillingAccounts (copy), fetchAllCampaigns (copy)
		local p3 = p2 or {}
		
		return PromiseModule.race({
			fetchBillingAccounts(p3):andThen(function(Result)
				-- upvalues: fetchAllCampaigns (upval), p3 (copy)
				if #Result == 0 then
					return {}
				else
					return fetchAllCampaigns(p3)
				end
			end),
			((p3.delay or PromiseModule.delay)(p3.timeoutSec or 25):andThen(function()
				-- upvalues: PromiseModule (upval)
				return PromiseModule.reject({ errorMessage = "Ad campaigns fetch timed out" })
			end))
		})
	end
}