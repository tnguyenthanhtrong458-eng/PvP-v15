--// SCRIPT VAULT (DELTA MOBILE, 4517_2 LAYOUT, WHITE TITLE, SLIGHTLY LARGER TEXT)
local Players, UIS, CoreGui, HttpService = game:GetService("Players"), game:GetService("UserInputService"), game:GetService("CoreGui"), game:GetService("HttpService")
local LP, SAVE_FILE, MAX_SLOTS, MAX_FOLDERS = Players.LocalPlayer, "EspMove4446_ScriptVault.json", 20, 40

local COL_BTN = Color3.fromRGB(44, 48, 56)
local COL_FOLDER_IDLE = Color3.fromRGB(36, 42, 54)
local COL_FOLDER_ACTIVE = Color3.fromRGB(56, 68, 88)
local COL_SLOT_IDLE = Color3.fromRGB(35, 41, 52)
local COL_SLOT_ACTIVE = Color3.fromRGB(52, 66, 82)
local COL_PANEL = Color3.fromRGB(22, 27, 39)
local COL_BG = Color3.fromRGB(16, 20, 30)
local COL_TITLE_BG = Color3.fromRGB(34, 42, 60)
local COL_TEXT = Color3.fromRGB(220, 226, 236)

local uiParent = (type(gethui) == "function" and select(2, pcall(gethui))) or CoreGui
pcall(function() for _, r in ipairs({ LP:FindFirstChild("PlayerGui"), CoreGui, uiParent }) do if r then for _, g in ipairs(r:GetChildren()) do if g.Name == "ScriptVaultGui" then g:Destroy() end end end end end)

local function cloneSlots(t)
	local o = {}
	for i, s in ipairs(t or {}) do o[i] = { name = s.name or ("Ô " .. i), code = s.code or "", backupCode = s.backupCode or "" } end
	return o
end

local function loadData()
	local raw = (type(isfile) == "function" and type(readfile) == "function" and pcall(isfile, SAVE_FILE) and isfile(SAVE_FILE) and select(2, pcall(readfile, SAVE_FILE))) or _G.__EspMoveVaultFallback
	local ok, d = pcall(function() return type(raw) == "string" and #raw > 0 and HttpService:JSONDecode(raw) end)
	return (ok and type(d) == "table" and type(d.folders) == "table") and d or { activeFolder = 1, activeSlot = 1, folders = { { name = "Mục 1", slots = { { name = "Ô 1", code = "", backupCode = "" } } } } }
end

local data = loadData()
local function saveData()
	local ok, enc = pcall(function() return HttpService:JSONEncode(data) end)
	if not ok or type(enc) ~= "string" then return end
	_G.__EspMoveVaultFallback = enc
	if type(writefile) == "function" then pcall(writefile, SAVE_FILE, enc) end
end

local function sel()
	data.folders = type(data.folders) == "table" and data.folders or {}
	while #data.folders > MAX_FOLDERS do table.remove(data.folders) end
	if #data.folders == 0 then data.activeFolder, data.activeSlot = 0, 0 return nil, nil end
	data.activeFolder = math.clamp(data.activeFolder or 1, 1, #data.folders)
	local f = data.folders[data.activeFolder]
	f.slots = type(f.slots) == "table" and f.slots or {}
	while #f.slots > MAX_SLOTS do table.remove(f.slots) end
	if #f.slots == 0 then data.activeSlot = 0 return f, nil end
	data.activeSlot = math.clamp(data.activeSlot or 1, 1, #f.slots)
	local s = f.slots[data.activeSlot]; s.backupCode = s.backupCode or ""
	return f, s
end
sel(); saveData()

local function drag(h, t, onTap)
	local inp0, p0, u0, moved
	h.InputBegan:Connect(function(i) if (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1) and not inp0 then inp0, p0, u0, moved = i, i.Position, t.Position, false end end)
	UIS.InputChanged:Connect(function(i) if i == inp0 then local d = i.Position - p0; if d.Magnitude > 8 then moved = true end; t.Position = UDim2.new(u0.X.Scale, u0.X.Offset + d.X, u0.Y.Scale, u0.Y.Offset + d.Y) end end)
	UIS.InputEnded:Connect(function(i) if i == inp0 then local tap = not moved; inp0 = nil; if tap and onTap then onTap() end end end)
end

local gui = Instance.new("ScreenGui"); gui.Name, gui.ResetOnSpawn, gui.DisplayOrder, gui.Parent = "ScriptVaultGui", false, 998, uiParent
local function mkBtn(p, txt, x, y, w, h, bg, tsz)
	local b = Instance.new("TextButton"); b.Position, b.Size, b.BackgroundColor3, b.Text, b.TextColor3, b.Font, b.TextSize, b.BorderSizePixel, b.ClipsDescendants, b.TextTruncate, b.Parent = UDim2.fromOffset(x, y), UDim2.fromOffset(w, h), bg, txt, COL_TEXT, Enum.Font.GothamBold, tsz or 12, 0, true, Enum.TextTruncate.AtEnd, p
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5); return b
end
local function mkScroll(p, x, y, w, h, dir, auto)
	local s = Instance.new("ScrollingFrame"); s.Position, s.Size, s.BackgroundColor3, s.BorderSizePixel, s.ClipsDescendants, s.ScrollBarThickness, s.ScrollBarImageColor3, s.ScrollingDirection, s.CanvasSize, s.AutomaticCanvasSize, s.Parent = UDim2.fromOffset(x, y), UDim2.fromOffset(w, h), COL_PANEL, 0, true, 5, Color3.fromRGB(95, 105, 122), dir, UDim2.fromOffset(0, 0), auto, p
	Instance.new("UICorner", s).CornerRadius = UDim.new(0, 5); return s
end

local toggleBtn = mkBtn(gui, "VAULT", 24, 100, 66, 28, COL_BTN, 12)
local main = Instance.new("Frame"); main.Size, main.Position, main.BackgroundColor3, main.BorderSizePixel, main.ClipsDescendants, main.Parent = UDim2.fromOffset(600, 300), UDim2.fromOffset(58, 38), COL_BG, 0, true, gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 8)
Instance.new("UIScale", main).Scale = 0.82

local addSlotBtn = mkBtn(main, "+", 8, 8, 54, 26, COL_BTN, 16)
local delSlotBtn = mkBtn(main, "Xóa", 66, 8, 54, 26, COL_BTN, 12)
local rstSlotBtn = mkBtn(main, "KP", 124, 8, 54, 26, COL_BTN, 12)
local topBar = Instance.new("TextLabel"); topBar.Position, topBar.Size, topBar.BackgroundColor3, topBar.Text, topBar.TextColor3, topBar.Font, topBar.TextSize, topBar.Active, topBar.Parent = UDim2.fromOffset(184, 8), UDim2.fromOffset(232, 26), COL_TITLE_BG, "Script Vault", COL_TEXT, Enum.Font.GothamBold, 13, true, main
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 5)
local rstFolderBtn = mkBtn(main, "KP", 422, 8, 54, 26, COL_BTN, 12)
local delFolderBtn = mkBtn(main, "Xóa", 480, 8, 54, 26, COL_BTN, 12)
local addFolderBtn = mkBtn(main, "+", 538, 8, 54, 26, COL_BTN, 16)
drag(toggleBtn, toggleBtn, function() main.Visible = not main.Visible end); drag(topBar, main)

local folderBar = mkScroll(main, 8, 39, 584, 38, Enum.ScrollingDirection.X, Enum.AutomaticSize.X)
local fl = Instance.new("UIListLayout", folderBar); fl.FillDirection, fl.Padding, fl.VerticalAlignment = Enum.FillDirection.Horizontal, UDim.new(0, 5), Enum.VerticalAlignment.Center

local slotList = mkScroll(main, 8, 83, 164, 209, Enum.ScrollingDirection.Y, Enum.AutomaticSize.Y)
local sl = Instance.new("UIListLayout", slotList); sl.Padding = UDim.new(0, 4)

local rightPane = Instance.new("Frame"); rightPane.Position, rightPane.Size, rightPane.BackgroundColor3, rightPane.BorderSizePixel, rightPane.ClipsDescendants, rightPane.Parent = UDim2.fromOffset(178, 83), UDim2.fromOffset(414, 209), Color3.fromRGB(14, 17, 25), 0, true, main
Instance.new("UICorner", rightPane).CornerRadius = UDim.new(0, 6)
local edScroll = mkScroll(rightPane, 6, 6, 402, 166, Enum.ScrollingDirection.XY, Enum.AutomaticSize.XY); edScroll.BackgroundColor3 = Color3.fromRGB(9, 11, 16)
local codeBox = Instance.new("TextBox"); codeBox.Size, codeBox.AutomaticSize, codeBox.BackgroundTransparency, codeBox.TextColor3, codeBox.Font, codeBox.TextSize, codeBox.MultiLine, codeBox.TextXAlignment, codeBox.TextYAlignment, codeBox.ClearTextOnFocus, codeBox.PlaceholderText, codeBox.Parent = UDim2.fromOffset(390, 156), Enum.AutomaticSize.XY, 1, COL_TEXT, Enum.Font.Code, 12.5, true, Enum.TextXAlignment.Left, Enum.TextYAlignment.Top, false, "Nhập script hoặc chữ...", edScroll

local copyBtn = mkBtn(rightPane, "Sao chép", 6, 178, 96, 25, COL_BTN, 12)
local restoreBtn = mkBtn(rightPane, "Khôi phục", 108, 178, 96, 25, COL_BTN, 12)
local deleteBtn = mkBtn(rightPane, "Delete", 210, 178, 96, 25, COL_BTN, 12)
local runBtn = mkBtn(rightPane, "CHẠY", 312, 178, 96, 25, COL_BTN, 12)

local syncing, editKind, editIdx, lastKind, lastIdx, lastT = false, nil, nil, nil, nil, 0
local function clearList(f) for _, c in ipairs(f:GetChildren()) do if not c:IsA("UIListLayout") then c:Destroy() end end end
local function pad(b, l, r) local p = Instance.new("UIPadding", b); p.PaddingLeft, p.PaddingRight = UDim.new(0, l), UDim.new(0, r) end

local refresh
local function inlineEdit(btn, cur, bg, tsz, done)
	local tb = Instance.new("TextBox"); tb.Size, tb.BackgroundColor3, tb.TextColor3, tb.Font, tb.TextSize, tb.ClearTextOnFocus, tb.TextTruncate, tb.Text, tb.ZIndex, tb.Parent = UDim2.fromScale(1, 1), bg, Color3.new(1, 1, 1), Enum.Font.GothamBold, tsz, false, Enum.TextTruncate.AtEnd, cur, 10, btn
	Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 5)
	local ok = false
	tb.FocusLost:Connect(function() if ok then return end; ok = true; editKind, editIdx = nil, nil; done(tb.Text); refresh() end)
	task.defer(function() if tb.Parent then tb:CaptureFocus() end end)
end

local function tapRow(kind, i, isCur, pick)
	local now = os.clock(); local dbl = (lastKind == kind and lastIdx == i and now - lastT <= 0.45); lastKind, lastIdx, lastT = kind, i, now
	if not isCur then pick() elseif dbl or isCur then editKind, editIdx = kind, i; refresh() end
end

refresh = function()
	local f, s = sel(); clearList(folderBar); clearList(slotList)
	for i, fd in ipairs(data.folders) do
		local cur = i == data.activeFolder; local bg = cur and COL_FOLDER_ACTIVE or COL_FOLDER_IDLE
		local b = mkBtn(folderBar, fd.name or ("Mục " .. i), 0, 0, 124, 28, bg, 16); pad(b, 8, 8)
		if cur then b.TextColor3 = Color3.new(1, 1, 1) end
		if editKind == "f" and editIdx == i then inlineEdit(b, fd.name or "", bg, 16, function(v) fd.name = v ~= "" and v or ("Mục " .. i); saveData() end)
		else b.Activated:Connect(function() tapRow("f", i, cur, function() data.activeFolder, data.activeSlot = i, 1; saveData(); refresh() end) end) end
	end
	if f then
		for i = 1, math.min(MAX_SLOTS, #f.slots) do
			local slt = f.slots[i]; local cur = i == data.activeSlot; local bg = cur and COL_SLOT_ACTIVE or COL_SLOT_IDLE
			local b = mkBtn(slotList, (slt.name ~= "" and slt.name) or ("Ô " .. i), 0, 0, 154, 34, bg, 17.5); b.TextXAlignment = Enum.TextXAlignment.Left; pad(b, 8, 8)
			if cur then b.TextColor3 = Color3.new(1, 1, 1) end
			if editKind == "s" and editIdx == i then inlineEdit(b, slt.name or "", bg, 17.5, function(v) slt.name = v ~= "" and v or ("Ô " .. i); saveData() end)
			else b.Activated:Connect(function() tapRow("s", i, cur, function() data.activeSlot = i; saveData(); refresh() end) end) end
		end
	end
	syncing = true; codeBox.Text, codeBox.TextEditable = (s and s.code) or "", s ~= nil; syncing = false
end

addSlotBtn.Activated:Connect(function() local f = sel(); if f and #f.slots < MAX_SLOTS then table.insert(f.slots, { name = "Ô " .. (#f.slots + 1), code = "", backupCode = "" }); data.activeSlot, editKind = #f.slots, nil; saveData(); refresh() end end)
addFolderBtn.Activated:Connect(function() if #data.folders < MAX_FOLDERS then table.insert(data.folders, { name = "Mục " .. (#data.folders + 1), slots = { { name = "Ô 1", code = "", backupCode = "" } } }); data.activeFolder, data.activeSlot, editKind = #data.folders, 1, nil; saveData(); refresh() end end)

delSlotBtn.Activated:Connect(function()
	local f = sel(); if not f or #f.slots == 0 then return end
	local i = data.activeSlot; local r = table.remove(f.slots, i)
	if r then data.lastDeletedSlot = { folderIndex = data.activeFolder, slotIndex = i, slot = r } end
	data.activeSlot, editKind = #f.slots > 0 and math.clamp(i, 1, #f.slots) or 0, nil; saveData(); refresh()
end)
rstSlotBtn.Activated:Connect(function()
	local sn = data.lastDeletedSlot; if not sn or #data.folders == 0 then return end
	local fi = math.clamp(sn.folderIndex or 1, 1, #data.folders); local f = data.folders[fi]
	if #f.slots < MAX_SLOTS then table.insert(f.slots, math.clamp(sn.slotIndex or 1, 1, #f.slots + 1), sn.slot); data.activeFolder, data.activeSlot, data.lastDeletedSlot, editKind = fi, math.clamp(sn.slotIndex or 1, 1, #f.slots), nil, nil; saveData(); refresh() end
end)
delFolderBtn.Activated:Connect(function()
	local f = sel(); if not f then return end
	local i = data.activeFolder; local r = table.remove(data.folders, i)
	if r then data.lastDeletedFolder = { folderIndex = i, folder = { name = r.name, slots = cloneSlots(r.slots) } } end
	data.activeFolder = #data.folders > 0 and math.clamp(i, 1, #data.folders) or 0
	data.activeSlot = (data.activeFolder > 0 and #data.folders[data.activeFolder].slots > 0) and 1 or 0; editKind = nil; saveData(); refresh()
end)
rstFolderBtn.Activated:Connect(function()
	local sn = data.lastDeletedFolder; if not sn or #data.folders >= MAX_FOLDERS then return end
	local p = math.clamp(sn.folderIndex or 1, 1, #data.folders + 1)
	table.insert(data.folders, p, { name = sn.folder.name, slots = cloneSlots(sn.folder.slots) })
	data.activeFolder, data.activeSlot, data.lastDeletedFolder, editKind = p, #data.folders[p].slots > 0 and 1 or 0, nil, nil; saveData(); refresh()
end)

copyBtn.Activated:Connect(function()
	local _, s = sel(); local clip = setclipboard or toclipboard or toClipboard
	local ok = type(clip) == "function" and pcall(clip, (s and s.code) or codeBox.Text or "")
	copyBtn.Text = ok and "Đã chép" or "No clip"; task.delay(1, function() if copyBtn.Parent then copyBtn.Text = "Sao chép" end end)
end)
deleteBtn.Activated:Connect(function() local _, s = sel(); if s then if s.code ~= "" then s.backupCode = s.code end; s.code = ""; saveData(); refresh() end end)
restoreBtn.Activated:Connect(function() local _, s = sel(); if s and s.backupCode ~= "" then s.code = s.backupCode; saveData(); refresh() end end)
codeBox:GetPropertyChangedSignal("Text"):Connect(function() if syncing then return end; local _, s = sel(); if s then s.code = codeBox.Text; saveData() end end)
runBtn.Activated:Connect(function()
	local _, s = sel(); local src = s and s.code or ""; if src == "" or type(loadstring) ~= "function" then return end
	local fn, err = loadstring(src); if not fn then warn(err); return end; task.spawn(function() pcall(fn) end)
end)
refresh()
