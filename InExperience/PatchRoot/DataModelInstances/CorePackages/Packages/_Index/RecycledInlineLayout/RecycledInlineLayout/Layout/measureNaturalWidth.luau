-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local ReactiveModule = require(RecycledInlineLayout.Utils.Reactive)
local _ = require(RecycledInlineLayout.Types)
local FlattenModule = require(RecycledInlineLayout.Layout.flatten)
local LayoutModule = require(RecycledInlineLayout.Layout.layout)
local MeasureTextModule = require(RecycledInlineLayout.Measure.measureText)

return function(p1, p2): number
	-- upvalues: FlattenModule (copy), ReactiveModule (copy), LayoutModule (copy), MeasureTextModule (copy)
	return (math.ceil(LayoutModule(FlattenModule(p1, ReactiveModule.peek), math.huge, {}, p2 or { tokens = nil, measureText = MeasureTextModule }).naturalWidth))
end