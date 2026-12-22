return (table.freeze({
	TextFeedbackFormDialog = require(script:FindFirstAncestor("GameTile").Parent.Host.createDialogRoute)("TextFeedbackFormModal"),
	Routes = table.freeze({ TextFeedbackFormDialog = "TextFeedbackFormModal" })
}))