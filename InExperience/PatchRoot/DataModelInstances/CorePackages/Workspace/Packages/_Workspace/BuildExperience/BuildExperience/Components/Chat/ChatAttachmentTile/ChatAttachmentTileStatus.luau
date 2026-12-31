local config = { Ready = "Ready", Loading = "Loading", Error = "Error" }

return if require(script.Parent.Parent.Parent.Parent.Flags.FFlagBuildExperienceUseBuildUI) then require(script.Parent.Parent.Parent.Parent.Parent.BuildUI).ChatUI.ChatAttachmentTile.ChatAttachmentTileStatus else config