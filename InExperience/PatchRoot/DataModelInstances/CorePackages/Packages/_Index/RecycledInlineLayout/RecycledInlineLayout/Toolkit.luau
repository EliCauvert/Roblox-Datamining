-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local ViewRecyclerReactModule = require(RecycledInlineLayout.Parent.ViewRecyclerReact)
local MergedTextModule = require(RecycledInlineLayout.Leaves.MergedText)
local RichTextModule = require(RecycledInlineLayout.Utils.RichText)
local SplitTextModule = require(RecycledInlineLayout.Utils.SplitText)
local TextBaseModule = require(RecycledInlineLayout.Leaves.TextBase)
local TextViewModule = require(RecycledInlineLayout.Leaves.TextView)
local _ = require(RecycledInlineLayout.Types)

return {
	defineLeaf = require(RecycledInlineLayout.Definitions.defineLeaf),
	defineSpan = require(RecycledInlineLayout.Definitions.defineSpan),
	defineDecoration = require(RecycledInlineLayout.Definitions.defineDecoration),
	useReportedSize = require(RecycledInlineLayout.Hooks.useReportedSize),
	useReportedFrameSize = require(RecycledInlineLayout.Hooks.useReportedFrameSize),
	TextLeaf = {
		View = TextViewModule,
		label = MergedTextModule.definition,
		createMerge = TextBaseModule.createMerge,
		measure = TextBaseModule.measure,
		measureFoundationText = TextBaseModule.measureFoundationText,
		withFoundationPadding = TextBaseModule.withFoundationPadding,
		split = TextBaseModule.split,
		trimStart = TextBaseModule.trimStart,
		trimEnd = TextBaseModule.trimEnd,
		styleProps = TextBaseModule.styleProps,
		foundationProps = TextBaseModule.foundationProps,
		useLineHeight = TextBaseModule.useLineHeight
	},
	RichText = RichTextModule,
	SplitText = SplitTextModule,
	Utils = {
		getFontFace = require(RecycledInlineLayout.Utils.getFontFace),
		measureText = require(RecycledInlineLayout.Measure.measureText),
		useTestId = require(RecycledInlineLayout.Utils.useTestId),
		deepEqual = require(RecycledInlineLayout.Utils.deepEqual),
		useRecyclingAssignment = ViewRecyclerReactModule.useRecyclingAssignment
	}
}