return function(p1, p2, p3)
	local P2 = p3 or {}
	local StepFunction: () -> () = P2.step
	local EachFrame = P2.eachFrame
	
	for i = 1, p1 do
		if StepFunction == nil then
			task.wait()
		else
			StepFunction()
		end
		local NoEachFrame = EachFrame == nil
		local Result = nil
		
		if not NoEachFrame then
			local Success
			Success, Result = pcall(EachFrame, i)
			NoEachFrame = Success
		end
		if not NoEachFrame then
			error(`stepFrames ({p2}) failed on frame {i} of {p1} with {tostring(Result)}`, 0)
		end
	end
end