-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local _ = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.CommentRowView)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = {
	report = "Feature.Moments.Action.Report",
	block = "Feature.Moments.Action.Block",
	delete = "Feature.Moments.Action.Delete"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local Report = UseLocalizationResult.report
	local Block = UseLocalizationResult.block
	local Delete = UseLocalizationResult.delete
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local CommentId = p1.commentId
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy)
		UseStateResult2(nil)
		UseStateResult2_1(nil)
	end, { CommentId })
	local AuthorUserId = p1.authorUserId
	local OnReportCommentFunction = p1.onReportComment
	local OnBlockCommentAuthorFunction = p1.onBlockCommentAuthor
	local OnDeleteCommentFunction = p1.onDeleteComment
	local HasOnReportCommentFunction: boolean = not p1.isAuthoredByViewer and (AuthorUserId ~= nil and OnReportCommentFunction ~= nil)
	local HasOnBlockCommentAuthorFunction: boolean = not p1.isAuthoredByViewer and (AuthorUserId ~= nil and OnBlockCommentAuthorFunction ~= nil)
	local HasOnDeleteCommentFunction: boolean = p1.isAuthoredByViewer and OnDeleteCommentFunction ~= nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), CommentId (copy)
		UseStateResult2(CommentId)
	end, { CommentId })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), CommentId (copy)
		UseStateResult2(function(CommentId1)
			-- upvalues: CommentId (upval)
			return if CommentId1 == CommentId then nil else CommentId
		end)
	end, { CommentId })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), OnReportCommentFunction (copy), AuthorUserId (copy), CommentId (copy)
		UseStateResult2(nil)
		
		if OnReportCommentFunction ~= nil and AuthorUserId ~= nil then
			OnReportCommentFunction(CommentId, AuthorUserId)
		end
	end, { OnReportCommentFunction, CommentId, AuthorUserId })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), OnBlockCommentAuthorFunction (copy), AuthorUserId (copy), CommentId (copy)
		UseStateResult2(nil)
		
		if OnBlockCommentAuthorFunction ~= nil and AuthorUserId ~= nil then
			OnBlockCommentAuthorFunction(CommentId, AuthorUserId)
		end
	end, { OnBlockCommentAuthorFunction, CommentId, AuthorUserId })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy), CommentId (copy)
		UseStateResult2(nil)
		UseStateResult2_1(CommentId)
	end, { CommentId })
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), OnDeleteCommentFunction (copy), UseStateResult1 (copy)
		UseStateResult2_1(nil)
		
		if OnDeleteCommentFunction ~= nil and UseStateResult1 ~= nil then
			OnDeleteCommentFunction(UseStateResult1)
		end
	end, { OnDeleteCommentFunction, UseStateResult1 })
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(nil)
	end, {})
	
	return {
		items = ReactModule.useMemo(function()
			-- upvalues: HasOnReportCommentFunction (copy), Report (copy), UseResult3 (copy), HasOnBlockCommentAuthorFunction (copy), Block (copy), UseResult4 (copy), HasOnDeleteCommentFunction (copy), Delete (copy), UseResult5 (copy)
			local List = {}
			
			if HasOnReportCommentFunction then
				table.insert(List, { id = "report", text = Report, onActivated = UseResult3 })
			end
			if HasOnBlockCommentAuthorFunction then
				table.insert(List, { id = "block", text = Block, onActivated = UseResult4 })
			end
			if HasOnDeleteCommentFunction then
				table.insert(List, { id = "delete", text = Delete, onActivated = UseResult5 })
			end
			return List
		end, {
			HasOnReportCommentFunction, HasOnBlockCommentAuthorFunction,
			HasOnDeleteCommentFunction, UseResult3, UseResult4, UseResult5, Report, Block,
			Delete
		}),
		isOpen = UseStateResult == CommentId,
		openMenu = UseResult,
		closeMenu = UseResult1,
		toggleMenu = UseResult2,
		deleteConfirmation = if HasOnDeleteCommentFunction and UseStateResult1 == CommentId then { onConfirm = UseResult6, onCancel = UseResult7 } else nil
	}
end