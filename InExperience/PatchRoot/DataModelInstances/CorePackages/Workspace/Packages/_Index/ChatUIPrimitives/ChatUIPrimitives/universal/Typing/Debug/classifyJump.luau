return {
	JUMP_THRESHOLD_PIXELS = 4,
	classify = function(p1)
		if p1.tweenRunning or math.abs(p1.dy) <= 4 then
			return { isJump = false, causeHint = nil }
		end
		local NewRowPreviousHeight: number = p1.newRowPreviousHeight
		local NewRowHeight: number = p1.newRowHeight
		
		if NewRowPreviousHeight == nil or NewRowHeight == nil or NewRowPreviousHeight > 1 or NewRowHeight < 8 then
			local MessageHeight = p1.messageHeight
			
			return if p1.swapHappened and MessageHeight ~= nil and math.abs(MessageHeight - p1.rowHeight) > 1 then { isJump = true, causeHint = "row_swap_height_mismatch" } elseif p1.canvasGrewRecently and p1.canvasPositionMoved then { isJump = true, causeHint = "canvas_then_scroll_lag" } elseif p1.eventKind == "message_insert" then { isJump = true, causeHint = "message_insert" } else { isJump = true, causeHint = "unknown" }
		else
			return { isJump = true, causeHint = "unmeasured_row_pop" }
		end
	end
}