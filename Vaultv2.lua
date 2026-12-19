local okInit,errInit=pcall(function()
local N,O,RGB,UD,GB=Instance.new,UDim2.fromOffset,Color3.fromRGB,UDim.new,Enum.Font.GothamBold
local CL,TI,TR,IP,LW,UT,US,LF=math.clamp,table.insert,table.remove,ipairs,string.lower,Enum.UserInputType,Enum.UserInputState,Enum.TextXAlignment.Left
local function on(b,f)b.Activated:Connect(f)end
local P,U,CG,HS=game:GetService("Players"),game:GetService("UserInputService"),game:GetService("CoreGui"),game:GetService("HttpService")
local LP,FILE,RNG=P.LocalPlayer,"EspMove4446_ScriptVault.json",Random.new()
local C_B,C_ON,C_FI,C_FA,C_SI,C_SA,C_PN,C_BG,C_TB,C_TX=RGB(44,48,56),RGB(72,92,124),RGB(36,42,54),RGB(58,70,90),RGB(35,41,52),RGB(54,68,86),RGB(22,27,39),RGB(16,20,30),RGB(34,42,60),RGB(220,226,236)
local function getGuiParent()
if type(gethui)=="function" then
local ok,h=pcall(gethui)
if ok and typeof(h)=="Instance" then return h end
end
local okC=pcall(function()local t=N("Folder");t.Parent=CG;t:Destroy()end)
if okC then return CG end
return LP:WaitForChild("PlayerGui")
end
local par=getGuiParent()
do
local roots={CG,par,LP:FindFirstChild("PlayerGui")}
for k=1,3 do
local r=roots[k]
if typeof(r)=="Instance" then
pcall(function()for _,g in IP(r:GetChildren())do if g.Name=="ScriptVaultGui"then g:Destroy()end end end)
end
end
end
local function cl(t)local o={};for i,s in IP(t or{})do o[i]={name=s.name or("Script "..i),code=s.code or"",backupCode=s.backupCode or""}end;return o end
local function ld()local r;if type(isfile)=="function"and type(readfile)=="function"then local okF,ex=pcall(isfile,FILE);if okF and ex then local okR,txt=pcall(readfile,FILE);if okR then r=txt end end end;r=r or _G.__VaultFB;local ok,d=pcall(function()return type(r)=="string"and#r>0 and HS:JSONDecode(r)end);return(ok and type(d)=="table"and type(d.folders)=="table")and d or{activeFolder=1,activeSlot=1,folders={{name="Mục 1",slots={{name="Script 1",code="",backupCode=""}}}}}end
local D=ld()
for _,fd in IP(D.folders)do fd.slots=type(fd.slots)=="table"and fd.slots or{}end
local function sv()local ok,e=pcall(function()return HS:JSONEncode(D)end);if ok and type(e)=="string"then _G.__VaultFB=e;if type(writefile)=="function"then pcall(writefile,FILE,e)end end end
local function sel()D.folders=type(D.folders)=="table"and D.folders or{};if#D.folders==0 then D.activeFolder,D.activeSlot=0,0;return nil,nil end;D.activeFolder=CL(D.activeFolder or 1,1,#D.folders);local f=D.folders[D.activeFolder];f.slots=type(f.slots)=="table"and f.slots or{};if#f.slots==0 then D.activeSlot=0;return f,nil end;D.activeSlot=CL(D.activeSlot or 1,1,#f.slots);local s=f.slots[D.activeSlot];s.backupCode=s.backupCode or"";return f,s end
sel();sv()
local conns={}
local function drag(h,t,tap)
local i0,p0,u0,mv
local M1,MM=UT.MouseButton1,UT.MouseMovement
h.InputBegan:Connect(function(i)if(i.UserInputType==UT.Touch or i.UserInputType==M1)and not i0 then i0,p0,u0,mv=i,i.Position,t.Position,false end end)
TI(conns,U.InputChanged:Connect(function(i)if i0 and(i==i0 or(i0.UserInputType==M1 and i.UserInputType==MM))then local d=i.Position-p0;if d.Magnitude>8 then mv=true end;t.Position=UDim2.new(u0.X.Scale,u0.X.Offset+d.X,u0.Y.Scale,u0.Y.Offset+d.Y)end end))
TI(conns,U.InputEnded:Connect(function(i)if i0 and(i==i0 or(i0.UserInputType==M1 and i.UserInputType==M1))then local ok=not mv;i0=nil;if ok and tap then tap()end end end))
end
local gui=N("ScreenGui");gui.Name,gui.ResetOnSpawn,gui.DisplayOrder,gui.Parent="ScriptVaultGui",false,998,par
gui.Destroying:Connect(function()for _,c in IP(conns)do pcall(function()c:Disconnect()end)end end)
local function btn(p,t,x,y,w,h,bg,ts)local b=N("TextButton");b.Position,b.Size,b.BackgroundColor3,b.Text,b.TextColor3,b.Font,b.TextSize,b.BorderSizePixel,b.ClipsDescendants,b.TextTruncate,b.Parent=O(x,y),O(w,h),bg,t,C_TX,GB,ts or 12,0,true,Enum.TextTruncate.AtEnd,p;N("UICorner",b).CornerRadius=UD(0,5);return b end
local function scr(p,x,y,w,h,d,a)local s=N("ScrollingFrame");s.Position,s.Size,s.BackgroundColor3,s.BorderSizePixel,s.ClipsDescendants,s.ScrollBarThickness,s.ScrollBarImageColor3,s.ScrollingDirection,s.CanvasSize,s.AutomaticCanvasSize,s.Parent=O(x,y),O(w,h),C_PN,0,true,5,RGB(95,105,122),d,O(0,0),a,p;N("UICorner",s).CornerRadius=UD(0,5);return s end
local tog=btn(gui,"VAULT",24,100,66,28,C_B,12)
local main=N("Frame");main.Size,main.Position,main.BackgroundColor3,main.BorderSizePixel,main.ClipsDescendants,main.Parent=O(600,316),O(58,30),C_BG,0,true,gui;N("UICorner",main).CornerRadius=UD(0,8);N("UIScale",main).Scale=0.82
local addS,delS,rstS=btn(main,"+",8,8,54,26,C_B,16),btn(main,"Xóa",66,8,54,26,C_B,12),btn(main,"KP",124,8,54,26,C_B,12)
local top=N("TextLabel");top.Position,top.Size,top.BackgroundColor3,top.Text,top.TextColor3,top.Font,top.TextSize,top.Active,top.Parent=O(184,8),O(232,26),C_TB,"Script Vault",C_TX,GB,13,true,main;N("UICorner",top).CornerRadius=UD(0,5)
local rstF,delF,addF=btn(main,"KP",422,8,54,26,C_B,12),btn(main,"Xóa",480,8,54,26,C_B,12),btn(main,"+",538,8,54,26,C_B,16)
drag(tog,tog,function()main.Visible=not main.Visible end);drag(top,main)
local fBar=scr(main,8,39,584,38,Enum.ScrollingDirection.X,Enum.AutomaticSize.X);local fl=N("UIListLayout",fBar);fl.FillDirection,fl.Padding,fl.VerticalAlignment=Enum.FillDirection.Horizontal,UD(0,5),Enum.VerticalAlignment.Center
local sList=scr(main,8,83,164,225,Enum.ScrollingDirection.Y,Enum.AutomaticSize.Y);N("UIListLayout",sList).Padding=UD(0,4)
local rp=N("Frame");rp.Position,rp.Size,rp.BackgroundColor3,rp.BorderSizePixel,rp.ClipsDescendants,rp.Parent=O(178,83),O(414,225),RGB(14,17,25),0,true,main;N("UICorner",rp).CornerRadius=UD(0,6)
local qBox=N("TextBox");qBox.Text,qBox.Position,qBox.Size,qBox.BackgroundColor3,qBox.TextColor3,qBox.Font,qBox.TextSize,qBox.ClearTextOnFocus,qBox.PlaceholderText,qBox.Parent="",O(6,6),O(192,24),C_PN,C_TX,Enum.Font.Gotham,12,false,"Tìm tên script...",rp;N("UICorner",qBox).CornerRadius=UD(0,5);local qp=N("UIPadding",qBox);qp.PaddingLeft,qp.PaddingRight=UD(0,7),UD(0,7)
local findB,goB,allB,clrB=btn(rp,"Tìm",202,6,58,24,C_B,11.5),btn(rp,"Đi tới",264,6,58,24,C_B,11),btn(rp,"Tất cả",326,6,58,24,C_B,11),btn(rp,"×",388,6,20,24,C_B,13)
local stL=N("TextLabel");stL.Position,stL.Size,stL.BackgroundTransparency,stL.TextColor3,stL.Font,stL.TextSize,stL.TextXAlignment,stL.TextTruncate,stL.Visible,stL.Parent=O(8,32),O(398,18),1,RGB(165,215,195),GB,11.5,LF,Enum.TextTruncate.AtEnd,false,rp
local edS=scr(rp,6,34,402,158,Enum.ScrollingDirection.XY,Enum.AutomaticSize.XY);edS.BackgroundColor3=RGB(9,11,16)
local cBox=N("TextBox");cBox.Size,cBox.AutomaticSize,cBox.BackgroundTransparency,cBox.TextColor3,cBox.Font,cBox.TextSize,cBox.MultiLine,cBox.TextXAlignment,cBox.TextYAlignment,cBox.ClearTextOnFocus,cBox.PlaceholderText,cBox.Parent=O(390,148),Enum.AutomaticSize.XY,1,C_TX,Enum.Font.Code,12,true,LF,Enum.TextYAlignment.Top,false,"Nhập script...",edS
local cpB,rsB,dlB,rnB=btn(rp,"Sao chép",6,197,96,24,C_B,11.5),btn(rp,"Khôi phục",108,197,96,24,C_B,11.5),btn(rp,"Delete",210,197,96,24,C_B,11.5),btn(rp,"CHẠY",312,197,96,24,C_B,11.5)
local sync,eKind,eIdx,eFIdx,lKind,lIdx,lT=false,nil,nil,nil,nil,nil,0
local lastQ,pin,allOn,allView="",nil,false,false
local function clr(f)for _,c in IP(f:GetChildren())do if c:IsA("GuiButton")then c:Destroy()end end end
local function pad(b)local p=N("UIPadding",b);p.PaddingLeft,p.PaddingRight=UD(0,8),UD(0,8)end
local function act(b,on)b.TextColor3=on and RGB(235,240,248)or C_TX;local o=b:FindFirstChildOfClass("UIStroke");if o then o:Destroy()end;if on then local st=N("UIStroke",b);st.Color,st.Thickness,st.Transparency,st.ApplyStrokeMode=RGB(120,145,180),1,.45,Enum.ApplyStrokeMode.Border end end
local function syncAll()allB.BackgroundColor3=allOn and C_ON or C_B;act(allB,allOn)end;syncAll()
local delMode,delPend=nil,nil
local function syncDel()
for _,b in IP({delS,delF})do b.BackgroundColor3=delMode and C_ON or C_B;act(b,delMode)end
top.Text=delMode and"Ấn 2 lần vào thứ cần xoá"or"Script Vault"
end;syncDel()
local function delSlotAt(fi,si)
local f=D.folders[fi];if not f or not f.slots[si]then return end
local r=TR(f.slots,si);D.lastDeletedSlot={folderIndex=fi,slotIndex=si,slot=r}
if fi==D.activeFolder then local a=D.activeSlot or 1;if a>si then a=a-1 end;D.activeSlot=#f.slots>0 and CL(a,1,#f.slots)or 0 end
eKind,eFIdx,eIdx,pin=nil,nil,nil,nil;sv()
end
local function delFolderAt(i)
local r=TR(D.folders,i);if not r then return end
D.lastDeletedFolder={folderIndex=i,folder={name=r.name,slots=cl(r.slots)}}
if #D.folders==0 then D.activeFolder,D.activeSlot=0,0
else
if i<D.activeFolder then D.activeFolder=D.activeFolder-1 elseif i==D.activeFolder then D.activeSlot=1 end
D.activeFolder=CL(D.activeFolder,1,#D.folders)
end
eKind,eFIdx,eIdx,pin=nil,nil,nil,nil;sv()
end
local function status(t)if t and t~=""then stL.Text,stL.Visible=t,true;edS.Position,edS.Size=O(6,52),O(402,140)else stL.Text,stL.Visible="",false;edS.Position,edS.Size=O(6,34),O(402,158)end end
local function rankN(s,q)local n=LW((s.name or""):match("^%s*(.-)%s*$")or"");if n==q then return 1 end;if string.sub(n,1,#q)==q then return 2 end;if string.find(n,q,1,true)then return 3 end end
local function allM(q)local t={};for fi,fd in IP(D.folders)do for si,s in IP(fd.slots or{})do local r=rankN(s,q);if r then TI(t,{fi=fi,si=si,r=r})end end end;table.sort(t,function(a,b)if a.r~=b.r then return a.r<b.r end;if a.fi~=b.fi then return a.fi<b.fi end;return a.si<b.si end);return t end
local function pickTop(t,q)if#t==0 then return end;local br=t[1].r;if br>1 and#q==1 then local g={};for _,m in IP(t)do if m.r==br then TI(g,m)end end;if#g>1 then return g[RNG:NextInteger(1,#g)]end end;return t[1] end
local refresh,scan
local function delTap(key,doDel)
if delPend==key then delPend=nil;doDel();refresh();scan(false);return end
delPend=key;refresh()
task.delay(3,function()if delPend==key then delPend=nil;refresh()end end)
end
local dragSlot,noTapUntil=nil,0
local function startDrag(inp,slt,b)
if not sel() or dragSlot then return end
local M1,MM=UT.MouseButton1,UT.MouseMovement
local us=main:FindFirstChildOfClass("UIScale");local sc=us and us.Scale or 1
local conv=(b.AbsolutePosition.Y+b.AbsoluteSize.Y/2)-inp.Position.Y
local lastY=inp.Position.Y
local c1,c2
local function finish()
if dragSlot~=slt then return end
dragSlot=nil;sList.ScrollingEnabled=true;noTapUntil=os.clock()+.35
if c1 then c1:Disconnect()end;if c2 then c2:Disconnect()end
sv();local cp=sList.CanvasPosition;refresh();sList.CanvasPosition=cp
end
dragSlot=slt;sList.ScrollingEnabled=false
do local cp=sList.CanvasPosition;refresh();sList.CanvasPosition=cp end
c1=U.InputChanged:Connect(function(i)if i==inp or(inp.UserInputType==M1 and i.UserInputType==MM)then lastY=i.Position.Y end end)
c2=U.InputEnded:Connect(function(i)if i==inp or(inp.UserInputType==M1 and i.UserInputType==M1)then finish()end end)
task.spawn(function()
while dragSlot==slt do
local st=inp.UserInputState
if st==US.End or st==US.Cancel then break end
local f=sel();if not f then break end
if inp.UserInputType==UT.Touch then lastY=inp.Position.Y end
local top0,h0=sList.AbsolutePosition.Y,sList.AbsoluteSize.Y
local ay=lastY+conv
if ay<top0+22 then sList.CanvasPosition=Vector2.new(0,math.max(0,sList.CanvasPosition.Y-8))
elseif ay>top0+h0-22 then sList.CanvasPosition=Vector2.new(0,sList.CanvasPosition.Y+8)end
local rel=(ay-top0)/sc+sList.CanvasPosition.Y
local want=CL(math.floor(rel/34)+1,1,#f.slots)
local cur=table.find(f.slots,slt)
if cur and want~=cur then
local a0=f.slots[D.activeSlot]
TR(f.slots,cur);TI(f.slots,want,slt)
D.activeSlot=table.find(f.slots,a0)or D.activeSlot
local cp=sList.CanvasPosition;refresh();sList.CanvasPosition=cp
end
task.wait()
end
finish()
end)
end
local function attachDrag(b,slt)
b.InputBegan:Connect(function(inp)
if dragSlot or(inp.UserInputType~=UT.Touch and inp.UserInputType~=UT.MouseButton1)then return end
local p0=inp.Position
task.delay(.4,function()
if dragSlot or not b.Parent then return end
local st=inp.UserInputState
if st==US.End or st==US.Cancel then return end
if(inp.Position-p0).Magnitude>12 then return end
startDrag(inp,slt,b)
end)
end)
end
local function editIn(b,cur,bg,ts,done)local tb=N("TextBox");tb.Size,tb.BackgroundColor3,tb.TextColor3,tb.Font,tb.TextSize,tb.ClearTextOnFocus,tb.TextTruncate,tb.Text,tb.ZIndex,tb.Parent=UDim2.fromScale(1,1),bg,Color3.new(1,1,1),GB,ts,false,Enum.TextTruncate.AtEnd,cur,10,b;N("UICorner",tb).CornerRadius=UD(0,5);local ok=false;tb.FocusLost:Connect(function()if ok then return end;ok=true;eKind,eIdx,eFIdx=nil,nil,nil;done(tb.Text);refresh();scan(false)end);task.defer(function()if tb.Parent then tb:CaptureFocus()end end)end
local function tap(k,key,cur,pick,ed)if os.clock()<noTapUntil then return end;local now=os.clock();local db=(lKind==k and lIdx==key and now-lT<=.45);lKind,lIdx,lT=k,key,now;if not cur then pick()elseif db or cur then ed();refresh()end end
refresh=function()
local f,s=sel();clr(fBar);clr(sList)
for i,fd in IP(D.folders)do local cur=i==D.activeFolder;local bg=cur and C_FA or C_FI;local b=btn(fBar,(delMode and(delPend=="f"..i and"× Xoá?"or"× "..(fd.name or("Mục "..i)))or(fd.name or("Mục "..i))),0,0,124,28,bg,15);pad(b);act(b,cur)
if eKind=="f"and eIdx==i then editIn(b,fd.name or"",bg,15,function(v)fd.name=v~=""and v or("Mục "..i);sv()end)
elseif delMode then on(b,function()delTap("f"..i,function()delFolderAt(i)end)end)
else on(b,function()tap("f","f"..i,cur,function()allView=false;D.activeFolder,D.activeSlot=i,1;sv();refresh()end,function()eKind,eIdx,eFIdx="f",i,nil end)end)end
end
local q=LW((qBox.Text or""):match("^%s*(.-)%s*$")or"")
local rows={}
if allView and allOn and q~=""then
for fi,fd in IP(D.folders)do for si,slt in IP(fd.slots or{})do local r=rankN(slt,q);if r then TI(rows,{fi=fi,si=si,s=slt,r=r,p=pin and pin.q==q and pin.fi==fi and pin.si==si})end end end
table.sort(rows,function(a,b)if a.p~=b.p then return a.p end;if a.r~=b.r then return a.r<b.r end;if a.fi~=b.fi then return a.fi<b.fi end;return a.si<b.si end)
for _,rw in IP(rows)do local fi,si,slt=rw.fi,rw.si,rw.s;local nm=(slt.name~=""and slt.name or("Script "..si));if rw.p then nm="★ "..nm end;nm=nm.." [M"..fi.."]";if delMode then nm=(delPend=="s"..fi..":"..si)and"× Xoá?"or"× "..nm end;local cur=(fi==D.activeFolder and si==D.activeSlot);local bg=cur and C_SA or C_SI;local b=btn(sList,nm,0,0,154,30,bg,14);b.TextXAlignment=LF;pad(b);act(b,cur)
if eKind=="s"and eFIdx==fi and eIdx==si then editIn(b,slt.name or"",bg,14,function(v)slt.name=v~=""and v or("Script "..si);sv()end)
elseif delMode then on(b,function()delTap("s"..fi..":"..si,function()delSlotAt(fi,si)end)end)
else on(b,function()tap("s",fi..":"..si,cur,function()D.activeFolder,D.activeSlot=fi,si;sv();refresh()end,function()eKind,eFIdx,eIdx="s",fi,si end)end)end
end
elseif f then
for i,slt in IP(f.slots)do local r=(q==""and 0)or rankN(slt,q);if r then TI(rows,{si=i,s=slt,r=r,p=pin and pin.q==q and pin.fi==D.activeFolder and pin.si==i})end end
if q~=""then table.sort(rows,function(a,b)if a.p~=b.p then return a.p end;if a.r~=b.r then return a.r<b.r end;return a.si<b.si end)end
for _,rw in IP(rows)do local i,slt=rw.si,rw.s;local nm=(slt.name~=""and slt.name or("Script "..i));if rw.p then nm="★ "..nm end;if delMode then nm=(delPend=="s"..D.activeFolder..":"..i)and"× Xoá?"or"× "..nm end;local cur=i==D.activeSlot;local dg=dragSlot==slt;local bg=dg and C_ON or cur and C_SA or C_SI;local b=btn(sList,nm,0,0,154,30,bg,14);b.TextXAlignment=LF;pad(b);act(b,dg or cur);if q==""and not delMode and not eKind then attachDrag(b,slt)end
if eKind=="s"and eFIdx==D.activeFolder and eIdx==i then editIn(b,slt.name or"",bg,14,function(v)slt.name=v~=""and v or("Script "..i);sv()end)
elseif delMode then on(b,function()local af=D.activeFolder;delTap("s"..af..":"..i,function()delSlotAt(af,i)end)end)
else on(b,function()tap("s",D.activeFolder..":"..i,cur,function()D.activeSlot=i;sv();refresh()end,function()eKind,eFIdx,eIdx="s",D.activeFolder,i end)end)end
end
end
if s and LW(s.code or"")=="textbox"then s.code=""end
sync=true;local tx=(s and s.code)or"";cBox.Text,cBox.TextEditable=tx,s~=nil;sync=false
end
scan=function(show)
local q=LW((qBox.Text or""):match("^%s*(.-)%s*$")or"")
if q~=lastQ then lastQ,pin=q,nil end
if q==""then pin,allView=nil,false;status("");refresh();return end
local m=allM(q);if#m==0 then pin=nil;status("Không tìm thấy script nào.");refresh();return end
local top=pickTop(m,q);pin={fi=top.fi,si=top.si,q=q}
if allOn and show then allView=true end
refresh()
if show or stL.Visible then status(allOn and#m>1 and string.format("Thấy %d kết quả | Gần nhất: Mục thứ %d, Script thứ %d",#m,top.fi,top.si)or string.format("Có ở Mục thứ %d, Script thứ %d",top.fi,top.si))end
end
on(allB,function()allOn=not allOn;syncAll();if not allOn then allView=false;refresh()end;if(qBox.Text or""):match("%S")then scan(allOn)end end)
qBox:GetPropertyChangedSignal("Text"):Connect(function()if allOn then allView=(qBox.Text or""):match("%S")~=nil end;scan(false)end)
on(findB,function()scan(true)end)
on(goB,function()
local q=LW((qBox.Text or""):match("^%s*(.-)%s*$")or"");if q==""then status("Nhập tên script trước.");return end
local m=allM(q);if#m==0 then pin=nil;status("Không tìm thấy script nào.");refresh();return end
local t=pickTop(m,q);pin={fi=t.fi,si=t.si,q=q};allView=false;D.activeFolder,D.activeSlot,eKind,eFIdx=t.fi,t.si,nil,nil;sv();refresh();status(string.format("Có ở Mục thứ %d, Script thứ %d",t.fi,t.si))
end)
on(clrB,function()qBox.Text,lastQ,pin,allView="","",nil,false;status("");refresh()end)
on(addS,function()local f=sel();if f then TI(f.slots,{name="Script "..(#f.slots+1),code="",backupCode=""});D.activeSlot,eKind,eFIdx=#f.slots,nil,nil;sv();refresh();scan(false)end end)
on(addF,function()TI(D.folders,{name="Mục "..(#D.folders+1),slots={{name="Script 1",code="",backupCode=""}}});D.activeFolder,D.activeSlot,eKind,eFIdx=#D.folders,1,nil,nil;sv();refresh();scan(false)end)
on(delS,function()delMode=(not delMode)and true or nil;delPend=nil;eKind,eFIdx,eIdx=nil,nil,nil;syncDel();refresh()end)
on(rstS,function()local sn=D.lastDeletedSlot;if not sn or#D.folders==0 then return end;local fi=CL(sn.folderIndex or 1,1,#D.folders);local f=D.folders[fi];f.slots=type(f.slots)=="table"and f.slots or{};TI(f.slots,CL(sn.slotIndex or 1,1,#f.slots+1),sn.slot);D.activeFolder,D.activeSlot,D.lastDeletedSlot,eKind,eFIdx=fi,CL(sn.slotIndex or 1,1,#f.slots),nil,nil,nil;sv();refresh();scan(false)end)
on(delF,function()delMode=(not delMode)and true or nil;delPend=nil;eKind,eFIdx,eIdx=nil,nil,nil;syncDel();refresh()end)
on(rstF,function()local sn=D.lastDeletedFolder;if not sn then return end;local p=CL(sn.folderIndex or 1,1,#D.folders+1);TI(D.folders,p,{name=sn.folder.name,slots=cl(sn.folder.slots)});D.activeFolder,D.activeSlot,D.lastDeletedFolder,eKind,eFIdx=p,#D.folders[p].slots>0 and 1 or 0,nil,nil,nil;sv();refresh();scan(false)end)
on(cpB,function()local _,s=sel();local clp=setclipboard or toclipboard or toClipboard;local ok=type(clp)=="function"and pcall(clp,(s and s.code)or cBox.Text or"");cpB.Text=ok and"Đã chép"or"No clip";task.delay(1,function()if cpB.Parent then cpB.Text="Sao chép"end end)end)
on(dlB,function()local _,s=sel();if s then if s.code~=""then s.backupCode=s.code end;s.code="";sv();refresh()end end)
on(rsB,function()local _,s=sel();if s and s.backupCode~=""then s.code=s.backupCode;sv();refresh()end end)
cBox:GetPropertyChangedSignal("Text"):Connect(function()if sync then return end;local _,s=sel();if s and s.code~=cBox.Text then s.code=cBox.Text;sv()end end)
on(rnB,function()
local _,s=sel();local src=s and s.code or""
local function say(t)rnB.Text=t;task.delay(1.2,function()if rnB.Parent then rnB.Text="CHẠY"end end)end
if src==""then say("Trống");return end
if type(loadstring)~="function"then say("No loadstring");return end
local fn,err=loadstring(src);if not fn then warn(err);say("Lỗi cú pháp");return end
say("Đã chạy")
task.spawn(function()local ok,e=pcall(fn);if not ok then warn(e)end end)
end)
refresh()
end)
if not okInit then warn("ScriptVault error:",errInit)end
