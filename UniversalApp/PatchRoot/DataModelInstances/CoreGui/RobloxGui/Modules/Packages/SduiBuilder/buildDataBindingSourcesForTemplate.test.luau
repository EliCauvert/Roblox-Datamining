local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local BuildDataBindingSourcesForTemplateModule = require(script.Parent.buildDataBindingSourcesForTemplate)
local GetContentSourcesModule = require(SduiBuilder.getContentSources)

local function registerIdKeys(List)
	-- upvalues: GetContentSourcesModule (copy)
	local ContentSources = GetContentSourcesModule.getContentSources()
	
	for i, value in List do
		ContentSources.register(i, {
			kind = "hydration",
			read = function(_, _)
				return nil
			end,
			idPath = { value }
		})
	end
end

DescribeFunction("buildDataBindingSourcesForTemplate", function()
	-- upvalues: ItFunction (copy), BuildDataBindingSourcesForTemplateModule (copy), ExpectFunction (copy), registerIdKeys (copy)
	ItFunction("SHOULD get field with literal path", function()
		-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		ExpectFunction((BuildDataBindingSourcesForTemplateModule({ badge_id = "abc" }, ({
			data = {
				{
					content_type = "HYDRATION_CONTENT_TYPE_BADGE",
					id_binding = { kind = { type = "literal", value = "universe_id123" } }
				}
			}
		}).data))).toMatchObject({ badge = { contentType = "badge", id = "universe_id123" } })
	end)
	ItFunction("SHOULD get field with default path", function()
		-- upvalues: registerIdKeys (upval), BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		registerIdKeys({ badge = "badge_id" })
		ExpectFunction((BuildDataBindingSourcesForTemplateModule({ badge_id = "abc" }, ({
			data = { { content_type = "HYDRATION_CONTENT_TYPE_BADGE" } }
		}).data))).toMatchObject({ badge = { contentType = "badge", id = "abc" } })
	end)
	ItFunction("SHOULD use alias as key when provided", function()
		-- upvalues: registerIdKeys (upval), BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		registerIdKeys({ badge = "badge_id" })
		local DataBindingSourcesForTemplateModule = BuildDataBindingSourcesForTemplateModule({ badge_id = "123" }, ({
			data = {
				{
					content_type = "HYDRATION_CONTENT_TYPE_BADGE",
					alias = "mainBadge"
				}
			}
		}).data)
		ExpectFunction(DataBindingSourcesForTemplateModule.mainBadge).toBeDefined()
		ExpectFunction(DataBindingSourcesForTemplateModule.mainBadge.contentType).toBe("badge")
		ExpectFunction(DataBindingSourcesForTemplateModule.mainBadge.id).toBe("123")
		ExpectFunction(DataBindingSourcesForTemplateModule.badge).toBeUndefined()
	end)
	ItFunction("SHOULD allow multiple entries of same content type with different aliases", function()
		-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		local DataBindingSourcesForTemplateModule = BuildDataBindingSourcesForTemplateModule({ main_badge_id = "badge1", related_badge_id = "badge2" }, ({
			data = {
				{
					content_type = "HYDRATION_CONTENT_TYPE_BADGE",
					alias = "mainbadge",
					id_binding = { kind = { type = "input_path", value = "main_badge_id" } }
				},
				{
					content_type = "HYDRATION_CONTENT_TYPE_BADGE",
					alias = "relatedbadge",
					id_binding = {
						kind = { type = "input_path", value = "related_badge_id" }
					}
				}
			}
		}).data)
		ExpectFunction(DataBindingSourcesForTemplateModule.mainbadge).toBeDefined()
		ExpectFunction(DataBindingSourcesForTemplateModule.mainbadge.id).toBe("badge1")
		ExpectFunction(DataBindingSourcesForTemplateModule.relatedbadge).toBeDefined()
		ExpectFunction(DataBindingSourcesForTemplateModule.relatedbadge.id).toBe("badge2")
		ExpectFunction(DataBindingSourcesForTemplateModule.badge).toBeUndefined()
	end)
	ItFunction("SHOULD error with unknown content_type and no idBinding", function()
		-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		local config = { universe_id = "abc" }
		local config1 = {
			data = { { content_type = "HYDRATION_CONTENT_TYPE_UNKNOWN" } }
		}
		ExpectFunction((pcall(function()
			-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), config (copy), config1 (copy)
			return BuildDataBindingSourcesForTemplateModule(config, config1.data)
		end))).toBe(false)
	end)
end)
DescribeFunction("buildDataBindingSourcesForTemplate - default id from the registered source", function()
	-- upvalues: ItFunction (copy), registerIdKeys (copy), BuildDataBindingSourcesForTemplateModule (copy), ExpectFunction (copy), GetContentSourcesModule (copy)
	ItFunction("SHOULD read the default id from the key the source declares", function()
		-- upvalues: registerIdKeys (upval), BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		registerIdKeys({ badge = "badge_ref" })
		ExpectFunction(BuildDataBindingSourcesForTemplateModule({ badge_ref = "b1", badge_id = "wrong" }, ({
			data = { { content_type = "HYDRATION_CONTENT_TYPE_BADGE" } }
		}).data).badge).toMatchObject({ contentType = "badge", id = "b1" })
	end)
	ItFunction("SHOULD skip an entry whose type has no source and still build the others", function()
		-- upvalues: registerIdKeys (upval), BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		registerIdKeys({ universe = "universe_id" })
		local DataBindingSourcesForTemplateModule = BuildDataBindingSourcesForTemplateModule({ universe_id = "u1" }, ({
			data = {
				{ content_type = "HYDRATION_CONTENT_TYPE_UNIVERSE" },
				{ content_type = "HYDRATION_CONTENT_TYPE_USER_PROFILE" }
			}
		}).data)
		ExpectFunction(DataBindingSourcesForTemplateModule.universe).toMatchObject({ contentType = "universe", id = "u1" })
		ExpectFunction(DataBindingSourcesForTemplateModule.userProfile).toMatchObject({ contentType = "userProfile", skipped = true })
	end)
	ItFunction("SHOULD report a type with no source once per build", function()
		-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		local List = {}
		local config = {
			data = {
				{ content_type = "HYDRATION_CONTENT_TYPE_USER_PROFILE" },
				{
					content_type = "HYDRATION_CONTENT_TYPE_USER_PROFILE",
					alias = "other"
				},
				{ content_type = "HYDRATION_CONTENT_TYPE_COLLECTIBLE_ITEM" }
			}
		}
		
		local function onMissing(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
		
		BuildDataBindingSourcesForTemplateModule({}, config.data, onMissing)
		ExpectFunction(List).toEqual({ "userProfile", "collectibleItem" })
		BuildDataBindingSourcesForTemplateModule({}, config.data, onMissing)
		ExpectFunction(#List).toBe(4)
	end)
	ItFunction("SHOULD still error when a registered source has no idPath and the entry names no id", function()
		-- upvalues: GetContentSourcesModule (upval), BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		GetContentSourcesModule.getContentSources().register("badge", {
			kind = "hydration",
			read = function(_, _)
				return nil
			end
		})
		local config = {
			data = { { content_type = "HYDRATION_CONTENT_TYPE_BADGE" } }
		}
		ExpectFunction((pcall(function()
			-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), config (copy)
			return BuildDataBindingSourcesForTemplateModule({ badge_id = "b1" }, config.data)
		end))).toBe(false)
	end)
end)
DescribeFunction("buildDataBindingSourcesForTemplate - fetchIfMissing", function()
	-- upvalues: ItFunction (copy), registerIdKeys (copy), BuildDataBindingSourcesForTemplateModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD propagate client_fetch true to binding source as fetchIfMissing", function()
		-- upvalues: registerIdKeys (upval), BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		registerIdKeys({ badge = "badge_id" })
		local DataBindingSourcesForTemplateModule = BuildDataBindingSourcesForTemplateModule({ badge_id = "abc" }, ({
			data = {
				{
					content_type = "HYDRATION_CONTENT_TYPE_BADGE",
					client_fetch = true
				}
			}
		}).data)
		ExpectFunction(DataBindingSourcesForTemplateModule.badge).toBeDefined()
		ExpectFunction(DataBindingSourcesForTemplateModule.badge.fetchIfMissing).toBe(true)
	end)
end)
DescribeFunction("buildDataBindingSourcesForTemplate - notificationBadge", function()
	-- upvalues: ItFunction (copy), BuildDataBindingSourcesForTemplateModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD build a notification badge source keyed by row_id", function()
		-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		ExpectFunction(BuildDataBindingSourcesForTemplateModule({ row_id = "account-info" }, ({
			data = {
				{
					content_type = "HYDRATION_CONTENT_TYPE_NOTIFICATION_BADGE",
					alias = "notification_badge",
					id_binding = { kind = { type = "input_path", value = "row_id" } }
				}
			}
		}).data).notification_badge).toMatchObject({ contentType = "notificationBadge", id = "account-info" })
	end)
end)
DescribeFunction("buildDataBindingSourcesForTemplate - marketplace item favorites", function()
	-- upvalues: ItFunction (copy), BuildDataBindingSourcesForTemplateModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD key asset and bundle favorites on the same item id under their aliases", function()
		-- upvalues: BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
		local DataBindingSourcesForTemplateModule = BuildDataBindingSourcesForTemplateModule({ item_id = "1374269" }, ({
			data = {
				{
					content_type = "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET_USER_FAVORITE",
					alias = "assetFavorite",
					client_fetch = true,
					id_binding = { kind = { type = "input_path", value = "item_id" } }
				},
				{
					content_type = "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE_USER_FAVORITE",
					alias = "bundleFavorite",
					client_fetch = true,
					id_binding = { kind = { type = "input_path", value = "item_id" } }
				}
			}
		}).data)
		ExpectFunction(DataBindingSourcesForTemplateModule.assetFavorite).toEqual({
			contentType = "marketplaceAssetUserFavorite",
			id = "1374269",
			fetchIfMissing = true
		})
		ExpectFunction(DataBindingSourcesForTemplateModule.bundleFavorite).toEqual({
			contentType = "marketplaceBundleUserFavorite",
			id = "1374269",
			fetchIfMissing = true
		})
	end)
end)
DescribeFunction("buildDataBindingSourcesForTemplate - Buy Robux", function()
	-- upvalues: ItFunction (copy), registerIdKeys (copy), BuildDataBindingSourcesForTemplateModule (copy), ExpectFunction (copy)
	for _, value in {
		{
			"HYDRATION_CONTENT_TYPE_BUY_ROBUX_ONE_TIME_PRODUCT",
			"buyRobuxOneTimeProduct",
			"product_id"
		},
		{
			"HYDRATION_CONTENT_TYPE_BUY_ROBUX_SUBSCRIPTION_PRODUCT",
			"buyRobuxSubscriptionProduct",
			"product_id"
		},
		{
			"HYDRATION_CONTENT_TYPE_BUY_ROBUX_PENDING_TRANSFER",
			"buyRobuxPendingTransfer",
			"transfer_request_id"
		},
		{
			"HYDRATION_CONTENT_TYPE_BUY_ROBUX_BONUS_ITEM",
			"buyRobuxBonusItem",
			"bonus_id"
		}
	} do
		local Content_type = value[1]
		local ContentType = value[2]
		local v1 = value[3]
		ItFunction(`SHOULD resolve {Content_type} as {ContentType} from default path {v1}`, function()
			-- upvalues: registerIdKeys (upval), ContentType (copy), v1 (copy), Content_type (copy), BuildDataBindingSourcesForTemplateModule (upval), ExpectFunction (upval)
			registerIdKeys({ [ContentType] = v1 })
			ExpectFunction(BuildDataBindingSourcesForTemplateModule({ [v1] = "id-123" }, ({ data = { { content_type = Content_type } } }).data)[ContentType]).toMatchObject({ id = "id-123", contentType = ContentType })
		end)
	end
end)