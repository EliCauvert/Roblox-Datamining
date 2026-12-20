local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ToGameImpressionItemModule = require(GameTile.toGameImpressionItem)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
DescribeFunction("toGameImpressionItem", function()
	-- upvalues: ItFunction (copy), ToGameImpressionItemModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD read the entry's own thumbnail, video and footer", function()
		-- upvalues: ToGameImpressionItemModule (upval), ExpectFunction (upval)
		local GameImpressionItemModule = ToGameImpressionItemModule({
			placeId = "1",
			universeId = "2",
			thumbnailAssetId = "image",
			videoThumbnailAssetId = "video",
			footer = { analytics = { locKey = "Key" } }
		})
		ExpectFunction(GameImpressionItemModule.thumbnailAssetId).toBe("image")
		ExpectFunction(GameImpressionItemModule.videoAssetId).toBe("video")
		ExpectFunction(GameImpressionItemModule.footerLocalizationKey).toBe("Key")
		ExpectFunction(ToGameImpressionItemModule({}).thumbnailAssetId).toBe("0")
	end)
	ItFunction("SHOULD read the entry's own badge", function()
		-- upvalues: ExpectFunction (upval), ToGameImpressionItemModule (upval)
		ExpectFunction(ToGameImpressionItemModule({
			badgePosition = "ImageTopRight",
			badgeAnalyticsId = "own",
			badgeType = "Text",
			badgeText = "New"
		}).tileBadgeContext).toBe("ImageTopRight=own")
		ExpectFunction(ToGameImpressionItemModule({}).tileBadgeContext).toBeNil()
	end)
	ItFunction("SHOULD read a blank tile no further", function()
		-- upvalues: ToGameImpressionItemModule (upval), ExpectFunction (upval)
		local GameImpressionItemModule = ToGameImpressionItemModule({ gameCollectionItemTypeOverride = "Blank", placeId = "1" })
		ExpectFunction(GameImpressionItemModule.isBlank).toBe(true)
		ExpectFunction(GameImpressionItemModule.placeId).toBeNil()
	end)
end)