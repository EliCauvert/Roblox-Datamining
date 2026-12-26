-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local _ = require(script.Parent.FeedTypes)
local EndStateModule = require(script.Parent.Items.EndState)
local CaughtUpModule = require(script.Parent.Items.CaughtUp)
local UnavailableMomentModule = require(script.Parent.Items.UnavailableMoment)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local Module = {}

local function register(AvatarMomentModule) --[[ Line: 24 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: Module (copy)
	for _, Value in AvatarMomentModule do
		Module[Value.kind] = Value
	end
end


register(require(script.Parent.Items.Moment))
register(EndStateModule)
register(CaughtUpModule)
register(UnavailableMomentModule)
if FFlagMomentsRenderAvatarPostsInFeed then
	register(require(script.Parent.Items.AvatarMoment))
end
return Module