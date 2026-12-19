local aV,aO=pcall(function()
local bK=setclipboard or toclipboard or toClipboard
local UF,a5=UDim2.fromOffset,Color3.fromRGB
local IN,aH,b0,aZ,aP,lw=Instance.new,table.insert,table.remove,table.find,math.clamp,string.lower
local b6,b1,GB,AS,SD=Enum.UserInputType,Enum.UserInputState,Enum.Font.GothamBold,Enum.AutomaticSize,Enum.ScrollingDirection
local function aQ(t)return(t or""):match("^%s*(.-)%s*$")or""end
local UN,LF,TR=UDim.new,Enum.TextXAlignment.Left,Enum.TextTruncate.AtEnd
local UN,LF,TR=UDim.new,Enum.TextXAlignment.Left,Enum.TextTruncate.AtEnd
local function bn(b,f)b.Activated:Connect(f)end
local function rc(o,r)local c=IN("UICorner",o);c.CornerRadius=UN(0,r)end
local P,U,CG,HS=game:GetService("Players"),game:GetService("UserInputService"),game:GetService("CoreGui"),game:GetService("HttpService")
local LP,aW,bV=P.LocalPlayer,"EspMove4446_ScriptVault.json",Random.new()
local as,aR,b7,b8,bf,bh,bi,b9,bj,aD=a5(44,48,56),a5(72,92,124),a5(36,42,54),a5(58,70,90),a5(35,41,52),a5(54,68,86),a5(22,27,39),a5(16,20,30),a5(34,42,60),a5(220,226,236)
local function av()
if type(gethui)=="function" then
local ok,h=pcall(gethui)
if ok and typeof(h)=="Instance" then return h end
end
local bW=pcall(function()local t=IN("Folder");t.Parent=CG;t:Destroy()end)
if bW then return CG end
return LP:WaitForChild("PlayerGui")
end
local bL=av()
do
local bl={CG,bL,LP:FindFirstChild("PlayerGui")}
for k=1,3 do
local r=bl[k]
if typeof(r)=="Instance" then
pcall(function()for _,g in ipairs(r:GetChildren())do if g.Name=="ScriptVaultGui"then g:Destroy()end end end)
end
end
end
local function mg(d)if d.folders then d.fo,d.folders=d.folders,nil;d.lastDeletedSlot,d.lastDeletedFolder=nil,nil;for _,f in ipairs(d.fo)do f.sl,f.slots=f.slots or{},nil;for _,t in ipairs(f.sl)do t.bc,t.backupCode=t.backupCode,nil end end end end
local function ld()local r;if type(isfile)=="function"and type(readfile)=="function"then local bY,ex=pcall(isfile,aW);if bY and ex then local bZ,ca=pcall(readfile,aW);if bZ then r=ca end end end;r=r or _G.__VaultFB;local ok,d=pcall(function()local x=type(r)=="string"and#r>0 and HS:JSONDecode(r);if type(x)=="table"then mg(x)end;return x end);return(ok and type(d)=="table"and type(d.fo)=="table")and d or{aF=1,aS=1,fo={{name="Mục 1",sl={{name="Script 1",code="",bc=""}}}}}end
local D=ld()
D.aF=D.aF or D.activeFolder or 1;D.aS=D.aS or D.activeSlot or 1;D.activeFolder,D.activeSlot=nil,nil
for _,fd in ipairs(D.fo)do fd.sl=type(fd.sl)=="table"and fd.sl or{}end
local function sv()local ok,e=pcall(function()return HS:JSONEncode(D)end);if ok and type(e)=="string"then _G.__VaultFB=e;if type(writefile)=="function"then pcall(writefile,aW,e)end end end
local function aI()D.fo=type(D.fo)=="table"and D.fo or{};if#D.fo==0 then D.aF,D.aS=0,0;return nil,nil end;D.aF=aP(D.aF or 1,1,#D.fo);local f=D.fo[D.aF];f.sl=type(f.sl)=="table"and f.sl or{};if#f.sl==0 then D.aS=0;return f,nil end;D.aS=aP(D.aS or 1,1,#f.sl);local s=f.sl[D.aS];s.bc=s.bc or"";return f,s end
aI();sv()
local function bo(h,t,ba)
local i0,p0,u0,mv
h.InputBegan:Connect(function(i)if(i.UserInputType==b6.Touch or i.UserInputType==b6.MouseButton1)and not i0 then i0,p0,u0,mv=i,i.Position,t.Position,false end end)
U.InputChanged:Connect(function(i)if i==i0 then local d=i.Position-p0;if d.Magnitude>8 then mv=true end;t.Position=UDim2.new(u0.X.Scale,u0.X.Offset+d.X,u0.Y.Scale,u0.Y.Offset+d.Y)end end)
U.InputEnded:Connect(function(i)if i==i0 then local ok=not mv;i0=nil;if ok and ba then ba()end end end)
end
local bb=IN("ScreenGui");bb.Name,bb.ResetOnSpawn,bb.DisplayOrder,bb.Parent="ScriptVaultGui",false,998,bL
local function ar(p,t,x,y,w,h,bg,ts)local b=IN("TextButton");b.Position,b.Size,b.BackgroundColor3,b.Text,b.TextColor3,b.Font,b.TextSize,b.BorderSizePixel,b.ClipsDescendants,b.TextTruncate,b.Parent=UF(x,y),UF(w,h),bg,t,aD,GB,ts or 12,0,true,TR,p;rc(b,5);return b end
local function bA(p,x,y,w,h,d,a)local s=IN("ScrollingFrame");s.Position,s.Size,s.BackgroundColor3,s.BorderSizePixel,s.ClipsDescendants,s.ScrollBarThickness,s.ScrollBarImageColor3,s.ScrollingDirection,s.CanvasSize,s.AutomaticCanvasSize,s.Parent=UF(x,y),UF(w,h),bi,0,true,5,a5(95,105,122),d,UF(0,0),a,p;rc(s,5);return s end
local bM=ar(bb,"VAULT",24,100,66,28,as,12)
local ah=IN("Frame");ah.Size,ah.Position,ah.BackgroundColor3,ah.BorderSizePixel,ah.ClipsDescendants,ah.Parent=UF(600,316),UF(58,30),b9,0,true,bb;rc(ah,8);IN("UIScale",ah).Scale=0.82
local bB,bp,bC=ar(ah,"+",8,8,54,26,as,16),ar(ah,"Xóa",66,8,54,26,as,12),ar(ah,"KP",124,8,54,26,as,12)
local aw=IN("TextLabel");aw.Position,aw.Size,aw.BackgroundColor3,aw.Text,aw.TextColor3,aw.Font,aw.TextSize,aw.Active,aw.Parent=UF(184,8),UF(232,26),bj,"Script Vault",aD,GB,13,true,ah;rc(aw,5)
local bD,bq,bE=ar(ah,"KP",422,8,54,26,as,12),ar(ah,"Xóa",480,8,54,26,as,12),ar(ah,"+",538,8,54,26,as,16)
local aA;bo(bM,bM,function()ah.Visible=not ah.Visible end);bo(aw,ah,function()if aA then aA()end end)
local a6=bA(ah,8,39,584,38,SD.X,AS.X);local fl=IN("UIListLayout",a6);fl.FillDirection,fl.Padding,fl.VerticalAlignment=Enum.FillDirection.Horizontal,UN(0,5),Enum.VerticalAlignment.Center
local a3=bA(ah,8,83,164,225,SD.Y,AS.Y);IN("UIListLayout",a3).Padding=UN(0,4)
local rp=IN("Frame");rp.Position,rp.Size,rp.BackgroundColor3,rp.BorderSizePixel,rp.ClipsDescendants,rp.Parent=UF(178,83),UF(414,225),a5(14,17,25),0,true,ah;rc(rp,6)
local aj=IN("TextBox");aj.Text,aj.Position,aj.Size,aj.BackgroundColor3,aj.TextColor3,aj.Font,aj.TextSize,aj.ClearTextOnFocus,aj.PlaceholderText,aj.Parent="",UF(6,6),UF(192,24),bi,aD,Enum.Font.Gotham,12,false,"Tìm tên script...",rp;rc(aj,5);local qp=IN("UIPadding",aj);qp.PaddingLeft,qp.PaddingRight=UN(0,7),UN(0,7)
local bs,cb,aX,bF=ar(rp,"Tìm",202,6,58,24,as,11.5),ar(rp,"Đi tới",264,6,58,24,as,11),ar(rp,"Tất cả",326,6,58,24,as,11),ar(rp,"×",388,6,20,24,as,13)
local a7=IN("TextLabel");a7.Position,a7.Size,a7.BackgroundTransparency,a7.TextColor3,a7.Font,a7.TextSize,a7.TextXAlignment,a7.TextTruncate,a7.Visible,a7.Parent=UF(8,32),UF(398,18),1,a5(165,215,195),GB,11.5,LF,TR,false,rp
local bd=bA(rp,6,34,402,158,SD.XY,AS.XY);bd.BackgroundColor3=a5(9,11,16)
local ak=IN("TextBox");ak.Size,ak.AutomaticSize,ak.BackgroundTransparency,ak.TextColor3,ak.Font,ak.TextSize,ak.MultiLine,ak.TextXAlignment,ak.TextYAlignment,ak.ClearTextOnFocus,ak.PlaceholderText,ak.Parent=UF(390,148),AS.XY,1,aD,Enum.Font.Code,12,true,LF,Enum.TextYAlignment.Top,false,"Nhập script...",bd
local b2,cc,cd,bt,b3=ar(rp,"Sao chép",6,197,76,24,as,11.5),ar(rp,"Khôi phục",87,197,76,24,as,11.5),ar(rp,"Delete",168,197,76,24,as,11.5),ar(rp,"Ghim",249,197,76,24,as,11.5),ar(rp,"CHẠY",330,197,76,24,as,11.5)
local aY,ac,an,ag,aT,bu,lT=false,nil,nil,nil,nil,nil,0
local aK,a1,al,ai="",nil,false,false
local function bN(f)for _,c in ipairs(f:GetChildren())do if c:IsA("GuiButton")then c:Destroy()end end end
local function bG(b)local p=IN("UIPadding",b);p.PaddingLeft,p.PaddingRight=UN(0,8),UN(0,8)end
local function bv(b,on)b.TextColor3=on and a5(235,240,248)or aD;local o=b:FindFirstChildOfClass("UIStroke");if o then o:Destroy()end;if on then local st=IN("UIStroke",b);st.Color,st.Thickness,st.Transparency,st.ApplyStrokeMode=a5(120,145,180),1,.45,Enum.ApplyStrokeMode.Border end end
local function aB()aX.BackgroundColor3=al and aR or as;bv(aX,al)end;aB()
local ab,ae=nil,nil
local function az()
for _,b in ipairs({bp,bq})do b.BackgroundColor3=ab and aR or as;bv(b,ab)end
aw.Text=ab and"Ấn 2 lần vào thứ cần xoá"or"Script Vault | Sao lưu"
end;az()
local function at(fi,si)
local f=D.fo[fi];if not f or not f.sl[si]then return end
local r=b0(f.sl,si);D.lS={fx=fi,sx=si,slot=r}
if fi==D.aF then local a=D.aS or 1;if a>si then a=a-1 end;D.aS=#f.sl>0 and aP(a,1,#f.sl)or 0 end
ac,ag,an,a1=nil,nil,nil,nil;sv()
end
local function a4(i)
local r=b0(D.fo,i);if not r then return end
D.lF={fx=i,folder=r}
if #D.fo==0 then D.aF,D.aS=0,0
else
if i<D.aF then D.aF=D.aF-1 elseif i==D.aF then D.aS=1 end
D.aF=aP(D.aF,1,#D.fo)
end
ac,ag,an,a1=nil,nil,nil,nil;sv()
end
local function am(t)if t and t~=""then a7.Text,a7.Visible=t,true;bd.Position,bd.Size=UF(6,52),UF(402,140)else a7.Text,a7.Visible="",false;bd.Position,bd.Size=UF(6,34),UF(402,158)end end
local function aL(s,q)local n=lw(aQ(s.name));if n==q then return 1 end;if string.sub(n,1,#q)==q then return 2 end;if string.find(n,q,1,true)then return 3 end end
local function bw(q)local t={};for fi,fd in ipairs(D.fo)do for si,s in ipairs(fd.sl or{})do local r=aL(s,q);if r then aH(t,{fi=fi,si=si,r=r})end end end;table.sort(t,function(a,b)if a.r~=b.r then return a.r<b.r end;if a.fi~=b.fi then return a.fi<b.fi end;return a.si<b.si end);return t end
local function aC(t,q)if#t==0 then return end;local br=t[1].r;if br>1 and#q==1 then local g={};for _,m in ipairs(t)do if m.r==br then aH(g,m)end end;if#g>1 then return g[bV:NextInteger(1,#g)]end end;return t[1] end
local aa,aM
local function rs()aa();aM(false)end
local function a8(be,bx)
if ae==be then ae=nil;bx();rs();return end
ae=be;aa()
task.delay(3,function()if ae==be then ae=nil;aa()end end)
end
local ad,ao,aU=nil,0,nil
local function ap(a)
local o={};for _,x in ipairs(a)do if x.pn then aH(o,x)end end
for _,x in ipairs(a)do if not x.pn then aH(o,x)end end
for i=1,#a do a[i]=o[i]end
end
local function aE(aJ,it,b,L,H)
local function bO()if H then return D.fo end;local f=aI();return f and f.sl end
if not bO() or ad then return end
local ax=H and"X"or"Y";local P=H and 129 or 34
local us=ah:FindFirstChildOfClass("UIScale");local sc=us and us.Scale or 1
local bH=b.AbsolutePosition[ax]+b.AbsoluteSize[ax]/2-aJ.Position[ax]
local c2
local function go(v)L.CanvasPosition=H and Vector2.new(v,0)or Vector2.new(0,v)end
local function aN()
if ad~=it then return end
ad=nil;L.ScrollingEnabled=true;ao=os.clock()+.35
if c2 then c2:Disconnect()end
if not H then
local f=aI()
if aU and f and aU~=D.aF and D.fo[aU]then
local t=D.fo[aU];t.sl=t.sl or{}
local x=aZ(f.sl,it);if x then b0(f.sl,x);aH(t.sl,it);ap(t.sl)end
elseif f then local a0=f.sl[D.aS];ap(f.sl);D.aS=a0 and aZ(f.sl,a0)or D.aS end
end
aU=nil
sv();local cp=L.CanvasPosition;aa();L.CanvasPosition=cp
end
ad=it;L.ScrollingEnabled=false
do local cp=L.CanvasPosition;aa();L.CanvasPosition=cp end
c2=U.InputEnded:Connect(function(i)if i==aJ then aN()end end)
task.spawn(function()
while ad==it do
local st=aJ.UserInputState
if st==b1.End or st==b1.Cancel then break end
local A=bO();if not A then break end
local t0,h0=L.AbsolutePosition[ax],L.AbsoluteSize[ax]
local ay=aJ.Position[ax]+bH
local bP=not H and ay<a6.AbsolutePosition.Y+a6.AbsoluteSize.Y
local hv
if bP then local k=0;for _,c in ipairs(a6:GetChildren())do if c:IsA("GuiButton")then k=k+1;local px=c.AbsolutePosition.X;if aJ.Position.X>=px and aJ.Position.X<=px+c.AbsoluteSize.X then hv=k;break end end end end
if hv~=aU then aU=hv;local cp=L.CanvasPosition;aa();L.CanvasPosition=cp end
local cv=L.CanvasPosition[ax]
if ay<t0+22 then go(math.max(0,cv-8))elseif ay>t0+h0-22 then go(cv+8)end
local by=aP(math.floor(((ay-t0)/sc+L.CanvasPosition[ax])/P)+1,1,#A)
local au=aZ(A,it)
if au and by~=au and not bP then
local a0=H and D.fo[D.aF]or A[D.aS]
b0(A,au);aH(A,by,it)
if H then D.aF=a0 and aZ(A,a0)or D.aF else D.aS=a0 and aZ(A,a0)or D.aS end
local cp=L.CanvasPosition;aa();L.CanvasPosition=cp
end
task.wait()
end
aN()
end)
end
local function aq(b,it,L,H)
b.InputBegan:Connect(function(aJ)
if ad or aJ.UserInputType~=b6.Touch then return end
local p0=aJ.Position
task.delay(.4,function()
if ad or not b.Parent then return end
local st=aJ.UserInputState
if st==b1.End or st==b1.Cancel then return end
if(aJ.Position-p0).Magnitude>12 then return end
aE(aJ,it,b,L,H)
end)
end)
end
local function a9(b,au,bg,ts,bI)local tb=IN("TextBox");tb.Size,tb.BackgroundColor3,tb.TextColor3,tb.Font,tb.TextSize,tb.ClearTextOnFocus,tb.TextTruncate,tb.Text,tb.ZIndex,tb.Parent=UDim2.fromScale(1,1),bg,Color3.new(1,1,1),GB,ts,false,TR,au,10,b;rc(tb,5);local ok=false;tb.FocusLost:Connect(function()if ok then return end;ok=true;ac,an,ag=nil,nil,nil;bI(tb.Text);rs()end);task.defer(function()if tb.Parent then tb:CaptureFocus()end end)end
local function ba(k,be,au,bJ,ed)if os.clock()<ao then return end;local bQ=os.clock();local db=(aT==k and bu==be and bQ-lT<=.45);aT,bu,lT=k,be,bQ;if not au then bJ()elseif db or au then ed();aa()end end
aa=function()
local f,s=aI();bN(a6);bN(a3)
for i,fd in ipairs(D.fo)do local au=i==D.aF;local dg=ad==fd or aU==i;local bg=dg and aR or au and b8 or b7;local b=ar(a6,(ab and(ae=="f"..i and"× Xoá?"or"× "..(fd.name or("Mục "..i)))or(fd.name or("Mục "..i))),0,0,124,28,bg,15);bG(b);bv(b,dg or au);if not ab and not ac then aq(b,fd,a6,true)end
if ac=="f"and an==i then a9(b,fd.name or"",bg,15,function(v)fd.name=v~=""and v or("Mục "..i);sv()end)
elseif ab then bn(b,function()a8("f"..i,function()a4(i)end)end)
else bn(b,function()ba("f","f"..i,au,function()ai=false;D.aF,D.aS=i,1;sv();aa()end,function()ac,an,ag="f",i,nil end)end)end
end
local q=lw(aQ(aj.Text))
local aG={}
if ai and al and q~=""then
for fi,fd in ipairs(D.fo)do for si,a2 in ipairs(fd.sl or{})do local r=aL(a2,q);if r then aH(aG,{fi=fi,si=si,s=a2,r=r,p=a1 and a1.q==q and a1.fi==fi and a1.si==si})end end end
table.sort(aG,function(a,b)if a.p~=b.p then return a.p end;if a.r~=b.r then return a.r<b.r end;if a.fi~=b.fi then return a.fi<b.fi end;return a.si<b.si end)
for _,rw in ipairs(aG)do local fi,si,a2=rw.fi,rw.si,rw.s;local nm=(a2.name~=""and a2.name or("Script "..si));if rw.p then nm="★ "..nm end;nm=nm.." [M"..fi.."]";if ab then nm=(ae=="s"..fi..":"..si)and"× Xoá?"or"× "..nm end;local au=(fi==D.aF and si==D.aS);local bg=au and bh or bf;local b=ar(a3,nm,0,0,154,30,bg,14);b.TextXAlignment=LF;bG(b);bv(b,au)
if ac=="s"and ag==fi and an==si then a9(b,a2.name or"",bg,14,function(v)a2.name=v~=""and v or("Script "..si);sv()end)
elseif ab then bn(b,function()a8("s"..fi..":"..si,function()at(fi,si)end)end)
else bn(b,function()ba("s",fi..":"..si,au,function()D.aF,D.aS=fi,si;sv();aa()end,function()ac,ag,an="s",fi,si end)end)end
end
elseif f then
for i,a2 in ipairs(f.sl)do local r=(q==""and 0)or aL(a2,q);if r then aH(aG,{si=i,s=a2,r=r,p=a1 and a1.q==q and a1.fi==D.aF and a1.si==i})end end
if q~=""then table.sort(aG,function(a,b)if a.p~=b.p then return a.p end;if a.r~=b.r then return a.r<b.r end;return a.si<b.si end)end
for _,rw in ipairs(aG)do local i,a2=rw.si,rw.s;local nm=(a2.name~=""and a2.name or("Script "..i));if rw.p then nm="★ "..nm end;if a2.pn and q==""then nm="★ "..nm end;if ab then nm=(ae=="s"..D.aF..":"..i)and"× Xoá?"or"× "..nm end;local au=i==D.aS;local dg=ad==a2;local bg=dg and aR or au and bh or bf;local b=ar(a3,nm,0,0,154,30,bg,14);b.TextXAlignment=LF;bG(b);bv(b,dg or au);if q==""and not ab and not ac then aq(b,a2,a3,false)end
if ac=="s"and ag==D.aF and an==i then a9(b,a2.name or"",bg,14,function(v)a2.name=v~=""and v or("Script "..i);sv()end)
elseif ab then bn(b,function()local af=D.aF;a8("s"..af..":"..i,function()at(af,i)end)end)
else bn(b,function()ba("s",D.aF..":"..i,au,function()D.aS=i;sv();aa()end,function()ac,ag,an="s",D.aF,i end)end)end
end
end
if s and lw(s.code or"")=="textbox"then s.code=""end
bt.Text=s and s.pn and"Bỏ ghim"or"Ghim";aY=true;local tx=(s and s.code)or"";ak.Text,ak.TextEditable=tx,s~=nil;aY=false
end
aM=function(bz)
local q=lw(aQ(aj.Text))
if q~=aK then aK,a1=q,nil end
if q==""then a1,ai=nil,false;am("");aa();return end
local m=bw(q);if#m==0 then a1=nil;am("Không tìm thấy script nào.");aa();return end
local aw=aC(m,q);a1={fi=aw.fi,si=aw.si,q=q}
if al and bz then ai=true end
aa()
if bz or a7.Visible then am(al and#m>1 and string.format("Thấy %d kết quả | Gần nhất: Mục thứ %d, Script thứ %d",#m,aw.fi,aw.si)or string.format("Có ở Mục thứ %d, Script thứ %d",aw.fi,aw.si))end
end
bn(aX,function()al=not al;aB();if not al then ai=false;aa()end;if(aj.Text or""):match("%S")then aM(al)end end)
aj:GetPropertyChangedSignal("Text"):Connect(function()if al then ai=(aj.Text or""):match("%S")~=nil end;aM(false)end)
bn(bs,function()aM(true)end)
bn(cb,function()
local q=lw(aQ(aj.Text));if q==""then am("Nhập tên script trước.");return end
local m=bw(q);if#m==0 then a1=nil;am("Không tìm thấy script nào.");aa();return end
local t=aC(m,q);a1={fi=t.fi,si=t.si,q=q};ai=false;D.aF,D.aS,ac,ag=t.fi,t.si,nil,nil;sv();aa();am(string.format("Có ở Mục thứ %d, Script thứ %d",t.fi,t.si))
end)
bn(bF,function()aj.Text,aK,a1,ai="","",nil,false;am("");aa()end)
bn(bB,function()local f=aI();if f then aH(f.sl,{name="Script "..(#f.sl+1),code="",bc=""});D.aS,ac,ag=#f.sl,nil,nil;sv();rs()end end)
bn(bE,function()aH(D.fo,{name="Mục "..(#D.fo+1),sl={{name="Script 1",code="",bc=""}}});D.aF,D.aS,ac,ag=#D.fo,1,nil,nil;sv();rs()end)
bn(bp,function()ab=(not ab)and true or nil;ae=nil;ac,ag,an=nil,nil,nil;az();aa()end)
bn(bC,function()local sn=D.lS;if not sn or#D.fo==0 then return end;local fi=aP(sn.fx or 1,1,#D.fo);local f=D.fo[fi];f.sl=type(f.sl)=="table"and f.sl or{};aH(f.sl,aP(sn.sx or 1,1,#f.sl+1),sn.slot);D.aF,D.aS,D.lS,ac,ag=fi,aP(sn.sx or 1,1,#f.sl),nil,nil,nil;sv();rs()end)
bn(bq,function()ab=(not ab)and true or nil;ae=nil;ac,ag,an=nil,nil,nil;az();aa()end)
bn(bD,function()local sn=D.lF;if not sn then return end;local p=aP(sn.fx or 1,1,#D.fo+1);aH(D.fo,p,sn.folder);D.aF,D.aS,D.lF,ac,ag=p,#D.fo[p].sl>0 and 1 or 0,nil,nil,nil;sv();rs()end)
bn(b2,function()local _,s=aI();local bT=bK;local ok=type(bT)=="function"and pcall(bT,(s and s.code)or ak.Text or"");b2.Text=ok and"Đã chép"or"No clip";task.delay(1,function()if b2.Parent then b2.Text="Sao chép"end end)end)
bn(cd,function()local _,s=aI();if s then if s.code~=""then s.bc=s.code end;s.code="";sv();aa()end end)
bn(cc,function()local _,s=aI();if s and s.bc~=""then s.code=s.bc;sv();aa()end end)
ak:GetPropertyChangedSignal("Text"):Connect(function()if aY then return end;local _,s=aI();if s and s.code~=ak.Text then s.code=ak.Text;sv()end end)
bn(b3,function()
local _,s=aI();local bU=s and s.code or""
local function b4(t)b3.Text=t;task.delay(1.2,function()if b3.Parent then b3.Text="CHẠY"end end)end
if bU==""then b4("Trống");return end
if type(loadstring)~="function"then b4("No loadstring");return end
local fn,ce=loadstring(bU);if not fn then warn(ce);b4("Lỗi cú pháp");return end
b4("Đã chạy")
task.spawn(function()local ok,e=pcall(fn);if not ok then warn(e)end end)
end)
local BK="EspMove4446_ScriptVault_backup.json"
local bk=IN("Frame");bk.Size,bk.Position,bk.BackgroundColor3,bk.BorderSizePixel,bk.Active,bk.Visible,bk.ZIndex,bk.Parent=UF(300,128),UF(150,80),bj,0,true,false,30,ah;rc(bk,8)
local bm=IN("TextLabel");bm.Position,bm.Size,bm.BackgroundTransparency,bm.TextColor3,bm.Font,bm.TextSize,bm.TextWrapped,bm.Text,bm.Parent=UF(10,6),UF(280,44),1,aD,GB,12,true,"Sao lưu / Khôi phục",bk
local bS,bR,bX=ar(bk,"Sao lưu",10,56,136,30,as,12),ar(bk,"Khôi phục",154,56,136,30,as,12),ar(bk,"Đóng",10,92,280,28,as,12)
aA=function()bk.Visible=not bk.Visible end
bn(bX,aA)
bn(bS,function()
local ok,e=pcall(function()return HS:JSONEncode(D)end)
if not ok then bm.Text="Lỗi mã hóa";return end
local w=type(writefile)=="function"and pcall(writefile,BK,e)
local c=bK
local k=type(c)=="function"and pcall(c,e)
bm.Text=(w and"Đã lưu file"or"Không ghi được file")..(k and" + clipboard"or"")
end)
local b5=false
bn(bR,function()
if not b5 then b5=true;bm.Text="Ấn lại để xác nhận";task.delay(3,function()b5=false end);return end
b5=false
local ok,d=pcall(function()local x=HS:JSONDecode(readfile(BK));mg(x);return x end)
if not(ok and type(d)=="table"and type(d.fo)=="table")then bm.Text="Không có bản sao lưu";return end
for _,fd in ipairs(d.fo)do fd.sl=type(fd.sl)=="table"and fd.sl or{}end
D=d;aI();sv();ac,an,ag,a1=nil,nil,nil,nil;bm.Text="Đã khôi phục";rs()
end)
bn(bt,function()local f,s=aI();if s then s.pn=not s.pn or nil;ap(f.sl);D.aS=aZ(f.sl,s)or 1;sv();rs()end end)
aa()
end)
if not aV then warn("ScriptVault error:",aO)end
