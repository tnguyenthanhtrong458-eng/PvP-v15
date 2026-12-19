local aH,a9=pcall(function()
local bi=setclipboard or toclipboard or toClipboard
local UF,S=UDim2.fromOffset,Color3.fromRGB
local IN,V,ao,ae,aa,lw=Instance.new,table.insert,table.remove,table.find,math.clamp,string.lower
local ba,aI,GB,AS,SD=Enum.UserInputType,Enum.UserInputState,Enum.Font.GothamBold,Enum.AutomaticSize,Enum.ScrollingDirection
local function a3(t)return(t or""):match("^%s*(.-)%s*$")or""end
local UN,LF,TR=UDim.new,Enum.TextXAlignment.Left,Enum.TextTruncate.AtEnd
local UN,LF,TR=UDim.new,Enum.TextXAlignment.Left,Enum.TextTruncate.AtEnd
local function bn(b,f)b.Activated:Connect(f)end
local function rc(o,r)local c=IN("UICorner",o);c.CornerRadius=UN(0,r)end
local P,U,CG,HS=game:GetService("Players"),game:GetService("UserInputService"),game:GetService("CoreGui"),game:GetService("HttpService")
local LP,aO,b7=P.LocalPlayer,"EspMove4446_ScriptVault.json",Random.new()
local M,a4,bj,bl,bm,bo,aP,bp,aA,an=S(44,48,56),S(72,92,124),S(36,42,54),S(58,70,90),S(35,41,52),S(54,68,86),S(22,27,39),S(16,20,30),S(34,42,60),S(220,226,236)
local function am()local ok,h=pcall(gethui);if ok and typeof(h)=="Instance"then return h end;if pcall(function()IN("Folder",CG):Destroy()end)then return CG end;return LP:WaitForChild("PlayerGui")end
local bq=am()
do
local bb={CG,bq,LP:FindFirstChild("PlayerGui")}
for k=1,3 do
local r=bb[k]
if typeof(r)=="Instance" then
pcall(function()for _,g in ipairs(r:GetChildren())do if g.Name=="ScriptVaultGui"then g:Destroy()end end end)
end
end
end
local function ld()local ok,r=pcall(readfile,aO);if not(ok and r)then r=_G.__VaultFB end;local b8,d=pcall(function()return type(r)=="string"and#r>0 and HS:JSONDecode(r)end);return(b8 and type(d)=="table"and type(d.fo)=="table")and d or{aF=1,aS=1,fo={{name="Mục 1",sl={{name="Script 1",code="",bc=""}}}}}end
local D=ld()
for _,fd in ipairs(D.fo)do fd.sl=type(fd.sl)=="table"and fd.sl or{}end
for _,k in ipairs{"lS","lF"}do if D[k]and not D[k][1]then D[k]=nil end end
local function sv()local ok,e=pcall(function()return HS:JSONEncode(D)end);if ok and type(e)=="string"then _G.__VaultFB=e;pcall(writefile,aO,e)end end
local function ab()D.fo=type(D.fo)=="table"and D.fo or{};if#D.fo==0 then D.aF,D.aS=0,0;return nil,nil end;D.aF=aa(D.aF or 1,1,#D.fo);local f=D.fo[D.aF];f.sl=type(f.sl)=="table"and f.sl or{};if#f.sl==0 then D.aS=0;return f,nil end;D.aS=aa(D.aS or 1,1,#f.sl);local s=f.sl[D.aS];s.bc=s.bc or"";return f,s end
ab();sv()
local function aQ(h,t,aB,ap)
local i0,p0,u0,mv
h.InputBegan:Connect(function(i)if(i.UserInputType==ba.Touch or i.UserInputType==ba.MouseButton1)and not i0 then i0,p0,u0,mv=i,i.Position,t.Position,false end end)
U.InputChanged:Connect(function(i)if i==i0 then local d=i.Position-p0;if d.Magnitude>8 then mv=true end;t.Position=UDim2.new(u0.X.Scale,u0.X.Offset+d.X,u0.Y.Scale,u0.Y.Offset+d.Y)end end)
U.InputEnded:Connect(function(i)if i==i0 then local ok=not mv;i0=nil;if ok then if aB then aB()end elseif ap then local p=t.Position;D[ap]={p.X.Offset,p.Y.Offset};sv()end end end)
end
local av=IN("ScreenGui");av.Name,av.ResetOnSpawn,av.DisplayOrder,av.Parent="ScriptVaultGui",false,998,bq
local function N(p,t,x,y,w,h,bg,ts)local b=IN("TextButton");b.Position,b.Size,b.BackgroundColor3,b.Text,b.TextColor3,b.Font,b.TextSize,b.BorderSizePixel,b.ClipsDescendants,b.TextTruncate,b.Parent=UF(x,y),UF(w,h),bg,t,an,GB,ts or 12,0,true,TR,p;rc(b,5);return b end
local function bd(p,x,y,w,h,d,a)local s=IN("ScrollingFrame");s.Position,s.Size,s.BackgroundColor3,s.BorderSizePixel,s.ClipsDescendants,s.ScrollBarThickness,s.ScrollBarImageColor3,s.ScrollingDirection,s.CanvasSize,s.AutomaticCanvasSize,s.Parent=UF(x,y),UF(w,h),aP,0,true,5,S(95,105,122),d,UF(0,0),a,p;rc(s,5);return s end
local be=N(av,"VAULT",24,100,66,28,M,12)
local u=IN("Frame");u.Size,u.Position,u.BackgroundColor3,u.BorderSizePixel,u.ClipsDescendants,u.Parent=UF(600,316),UF(58,30),bp,0,true,av;rc(u,8);local us=IN("UIScale",u);us.Scale=aa(D.sc or .82,.5,1);if type(D.mp)=="table"and D.mp[2]then u.Position=UF(aa(D.mp[1],0,700),aa(D.mp[2],0,330))end;if type(D.tp)=="table"and D.tp[2]then be.Position=UF(aa(D.tp[1],0,700),aa(D.tp[2],0,330))end
local bs,aR,bt=N(u,"+",47,8,44,26,M,16),N(u,"Xóa",96,8,44,26,M,12),N(u,"KP",145,8,44,26,M,12)
local O=IN("TextLabel");O.Position,O.Size,O.BackgroundColor3,O.Text,O.TextColor3,O.Font,O.TextSize,O.Active,O.Parent=UF(194,8),UF(212,26),aA,"Script Vault",an,GB,13,true,u;rc(O,5)
local bu,aT,bv=N(u,"KP",411,8,44,26,M,12),N(u,"Xóa",460,8,44,26,M,12),N(u,"+",509,8,44,26,M,16)
local sA,sB=N(u,"A-",8,8,34,26,M,12),N(u,"A+",558,8,34,26,M,12)
local aw;aQ(be,be,function()u.Visible=not u.Visible end,"tp");aQ(O,u,function()if aw then aw()end end,"mp")
local af=bd(u,8,39,584,38,SD.X,AS.X);local fl=IN("UIListLayout",af);fl.FillDirection,fl.Padding,fl.VerticalAlignment=Enum.FillDirection.Horizontal,UN(0,5),Enum.VerticalAlignment.Center
local ak=bd(u,8,83,164,193,SD.Y,AS.Y);IN("UIListLayout",ak).Padding=UN(0,4)
local cL=IN("TextLabel");cL.Position,cL.Size,cL.BackgroundColor3,cL.TextColor3,cL.Font,cL.TextSize,cL.TextWrapped,cL.Parent=UF(8,282),UF(164,26),aA,an,GB,11,true,u;rc(cL,5)
local rp=IN("Frame");rp.Position,rp.Size,rp.BackgroundColor3,rp.BorderSizePixel,rp.ClipsDescendants,rp.Parent=UF(178,83),UF(414,225),S(14,17,25),0,true,u;rc(rp,6)
local E=IN("TextBox");E.Text,E.Position,E.Size,E.BackgroundColor3,E.TextColor3,E.Font,E.TextSize,E.ClearTextOnFocus,E.PlaceholderText,E.Parent="",UF(80,6),UF(142,24),aP,an,Enum.Font.Gotham,12,false,"Tìm tên script...",rp;rc(E,5);local qp=IN("UIPadding",E);qp.PaddingLeft,qp.PaddingRight=UN(0,7),UN(0,7)
local bf,b9,aC,bw=N(rp,"Tìm",226,6,50,24,M,11.5),N(rp,"Đi tới",280,6,50,24,M,11),N(rp,"Tất cả",334,6,52,24,M,11),N(rp,"×",390,6,18,24,M,13)
local aU=N(rp,"Ghim mục",6,6,70,24,M,10.5)
local W=IN("TextLabel");W.Position,W.Size,W.BackgroundTransparency,W.TextColor3,W.Font,W.TextSize,W.TextXAlignment,W.TextTruncate,W.Visible,W.Parent=UF(8,32),UF(398,18),1,S(165,215,195),GB,11.5,LF,TR,false,rp
local a8=bd(rp,6,34,402,158,SD.XY,AS.XY);a8.BackgroundColor3=S(9,11,16)
local I=IN("TextBox");I.Size,I.AutomaticSize,I.BackgroundTransparency,I.TextColor3,I.Font,I.TextSize,I.MultiLine,I.TextXAlignment,I.TextYAlignment,I.ClearTextOnFocus,I.PlaceholderText,I.Parent=UF(390,148),AS.XY,1,an,Enum.Font.Code,12,true,LF,Enum.TextYAlignment.Top,false,"Nhập script...",a8
local aJ,bA,bB,bx,aV,aK=N(rp,"Sao chép",6,197,63,24,M,11),N(rp,"Khôi phục",73,197,63,24,M,11),N(rp,"Delete",140,197,63,24,M,11),N(rp,"Nhân đôi",207,197,63,24,M,11),N(rp,"Ghim ô",274,197,63,24,M,11),N(rp,"CHẠY",341,197,63,24,M,11)
local aD,B,T,F=false
local az,ac,Q,K="",nil,false,false
local function by(f)for _,c in ipairs(f:GetChildren())do if c:IsA("GuiButton")then c:Destroy()end end end
local function bz(b)local p=IN("UIPadding",b);p.PaddingLeft,p.PaddingRight=UN(0,8),UN(0,8)end
local function aL(b,on)b.TextColor3=on and S(235,240,248)or an;local o=b:FindFirstChildOfClass("UIStroke");if o then o:Destroy()end;if on then local st=IN("UIStroke",b);st.Color,st.Thickness,st.Transparency,st.ApplyStrokeMode=S(120,145,180),1,.45,Enum.ApplyStrokeMode.Border end end
local function ar()aC.BackgroundColor3=Q and a4 or M;aL(aC,Q)end;ar()
local z,G=nil,nil
local function ad()
for _,b in ipairs({aR,aT})do b.BackgroundColor3=z and a4 or M;aL(b,z)end
O.Text=z and"Ấn 2 lần vào thứ cần xoá"or"Script Vault"
end;ad()
local function aW(k,e)D[k]=D[k]or{};V(D[k],e);if#D[k]>5 then ao(D[k],1)end end
local function a1(fi,si)
local f=D.fo[fi];if not f or not f.sl[si]then return end
local r=ao(f.sl,si);aW("lS",{fx=fi,sx=si,slot=r})
if fi==D.aF then local a=D.aS or 1;if a>si then a=a-1 end;D.aS=#f.sl>0 and aa(a,1,#f.sl)or 0 end
B,F,T,ac=nil,nil,nil,nil;sv()
end
local function aq(i)
local r=ao(D.fo,i);if not r then return end
aW("lF",{fx=i,folder=r})
if #D.fo==0 then D.aF,D.aS=0,0
else
if i<D.aF then D.aF=D.aF-1 elseif i==D.aF then D.aS=1 end
D.aF=aa(D.aF,1,#D.fo)
end
B,F,T,ac=nil,nil,nil,nil;sv()
end
local function R(t)if t and t~=""then W.Text,W.Visible=t,true;a8.Position,a8.Size=UF(6,52),UF(402,140)else W.Text,W.Visible="",false;a8.Position,a8.Size=UF(6,34),UF(402,158)end end
local function aE(s,q)local n=lw(a3(s.name));if n==q then return 1 end;if string.sub(n,1,#q)==q then return 2 end;if string.find(n,q,1,true)then return 3 end end
local function aX(q)local t={};for fi,fd in ipairs(D.fo)do for si,s in ipairs(fd.sl or{})do local r=aE(s,q);if r then V(t,{fi=fi,si=si,r=r})end end end;table.sort(t,function(a,b)if a.r~=b.r then return a.r<b.r end;if a.fi~=b.fi then return a.fi<b.fi end;return a.si<b.si end);return t end
local function as(t,q)if#t==0 then return end;local br=t[1].r;if br>1 and#q==1 then local g={};for _,m in ipairs(t)do if m.r==br then V(g,m)end end;if#g>1 then return g[b7:NextInteger(1,#g)]end end;return t[1] end
local j,at
local function rs()j();at(false)end
local function a5(ap,bh,b0)
if b0 then O.Text="Gỡ ghim trước khi xóa";task.delay(1.5,ad);return end
if G==ap then G=nil;bh();rs();return end
G=ap;j()
task.delay(3,function()if G==ap then G=nil;j()end end)
end
local C,ag,au=nil,0,nil
local function J(a)
local o={};for _,x in ipairs(a)do if x.pn then V(o,x)end end
for _,x in ipairs(a)do if not x.pn then V(o,x)end end
for i=1,#a do a[i]=o[i]end
end
local function a2(ai,it,b,L,H)
local function b1()if H then return D.fo end;local f=ab();return f and f.sl end
if not b1() or C then return end
local ax=H and"X"or"Y";local P=H and 129 or 34
local us=u:FindFirstChildOfClass("UIScale");local sc=us and us.Scale or 1
local b2=b.AbsolutePosition[ax]+b.AbsoluteSize[ax]/2-ai.Position[ax]
local c2
local function go(v)L.CanvasPosition=H and Vector2.new(v,0)or Vector2.new(0,v)end
local function a6()
if C~=it then return end
C=nil;L.ScrollingEnabled=true;ag=os.clock()+.35
if c2 then c2:Disconnect()end
if not H then
local f=ab()
if au and f and au~=D.aF and D.fo[au]then
local t=D.fo[au];t.sl=t.sl or{}
local x=ae(f.sl,it);if x then ao(f.sl,x);V(t.sl,it);J(t.sl)end
elseif f then local a0=f.sl[D.aS];J(f.sl);D.aS=a0 and ae(f.sl,a0)or D.aS end
end
au=nil
sv();local cp=L.CanvasPosition;j();L.CanvasPosition=cp
end
C=it;L.ScrollingEnabled=false
do local cp=L.CanvasPosition;j();L.CanvasPosition=cp end
c2=U.InputEnded:Connect(function(i)if i==ai then a6()end end)
task.spawn(function()
while C==it do
local st=ai.UserInputState
if st==aI.End or st==aI.Cancel then break end
local A=b1();if not A then break end
local t0,h0=L.AbsolutePosition[ax],L.AbsoluteSize[ax]
local ay=ai.Position[ax]+b2
local b3=not H and ay<af.AbsolutePosition.Y+af.AbsoluteSize.Y
local hv
if b3 then local k=0;for _,c in ipairs(af:GetChildren())do if c:IsA("GuiButton")then k=k+1;local px=c.AbsolutePosition.X;if ai.Position.X>=px and ai.Position.X<=px+c.AbsoluteSize.X then hv=k;break end end end end
if hv~=au then au=hv;local cp=L.CanvasPosition;j();L.CanvasPosition=cp end
local cv=L.CanvasPosition[ax]
if ay<t0+22 then go(math.max(0,cv-8))elseif ay>t0+h0-22 then go(cv+8)end
local np=0;for _,x in ipairs(A)do if x.pn then np=np+1 end end
local aY=aa(math.floor(((ay-t0)/sc+L.CanvasPosition[ax])/P)+1,np+1,#A)
local Z=ae(A,it)
if Z and aY~=Z and not b3 then
local a0=H and D.fo[D.aF]or A[D.aS]
ao(A,Z);V(A,aY,it)
if H then D.aF=a0 and ae(A,a0)or D.aF else D.aS=a0 and ae(A,a0)or D.aS end
local cp=L.CanvasPosition;j();L.CanvasPosition=cp
end
task.wait()
end
a6()
end)
end
local function ah(b,it,L,H)
b.InputBegan:Connect(function(ai)
if C or ai.UserInputType~=ba.Touch then return end
local p0=ai.Position
task.delay(.4,function()
if C or not b.Parent then return end
local st=ai.UserInputState
if st==aI.End or st==aI.Cancel then return end
if(ai.Position-p0).Magnitude>12 then return end
a2(ai,it,b,L,H)
end)
end)
end
local function a7(b,Z,bg,ts,b4)local tb=IN("TextBox");tb.Size,tb.BackgroundColor3,tb.TextColor3,tb.Font,tb.TextSize,tb.ClearTextOnFocus,tb.TextTruncate,tb.Text,tb.ZIndex,tb.Parent=UDim2.fromScale(1,1),bg,Color3.new(1,1,1),GB,ts,false,TR,Z,10,b;rc(tb,5);local ok=false;tb.FocusLost:Connect(function()if ok then return end;ok=true;B,T,F=nil,nil,nil;b4(tb.Text);rs()end);task.defer(function()if tb.Parent then tb:CaptureFocus()end end)end
local function aB(Z,b5,ed)if os.clock()<ag then return end;if not Z then b5()else ed();j()end end
j=function()
local f,s=ab();by(af);by(ak)
for i,fd in ipairs(D.fo)do local Z=i==D.aF;local dg=C==fd or au==i;local bg=dg and a4 or Z and bl or bj;local b=N(af,(z and(G=="f"..i and"× Xoá?"or"× "..(fd.name or("Mục "..i)))or(fd.name or("Mục "..i))),0,0,124,28,bg,15);bz(b);aL(b,dg or Z);if fd.pn then b.Text="★ "..b.Text end;if not z and not B and not fd.pn then ah(b,fd,af,true)end
if B=="f"and T==i then a7(b,fd.name or"",bg,15,function(v)fd.name=v~=""and v or("Mục "..i);sv()end)
elseif z then bn(b,function()a5("f"..i,function()aq(i)end,fd.pn)end)
else bn(b,function()aB(Z,function()K=false;D.aF,D.aS=i,1;sv();j()end,function()B,T,F="f",i,nil end)end)end
end
local q=lw(a3(E.Text))
local aG={}
local A=K and Q and q~=""
for fi,fd in ipairs(D.fo)do if A or fi==D.aF then for si,aj in ipairs(fd.sl or{})do local r=q==""and 0 or aE(aj,q);if r then V(aG,{fi=fi,si=si,s=aj,r=r,p=ac and ac.q==q and ac.fi==fi and ac.si==si})end end end end
if q~=""then table.sort(aG,function(a,b)if a.p~=b.p then return a.p end;if a.r~=b.r then return a.r<b.r end;if a.fi~=b.fi then return a.fi<b.fi end;return a.si<b.si end)end
for _,rw in ipairs(aG)do local fi,si,aj=rw.fi,rw.si,rw.s;local nm=(aj.name~=""and aj.name or("Script "..si));if rw.p then nm="★ "..nm end;if aj.pn and q==""then nm="★ "..nm end;if A then nm=nm.." [M"..fi.."]"end;local ap="s"..fi..":"..si;if z then nm=(G==ap)and"× Xoá?"or"× "..nm end;local Z=fi==D.aF and si==D.aS;local dg=C==aj;local bg=dg and a4 or Z and bo or bm;local b=N(ak,nm,0,0,154,30,bg,14);b.TextXAlignment=LF;bz(b);aL(b,dg or Z);if q==""and not z and not B and not aj.pn then ah(b,aj,ak,false)end
if B=="s"and F==fi and T==si then a7(b,aj.name or"",bg,14,function(v)aj.name=v~=""and v or("Script "..si);sv()end)
elseif z then bn(b,function()a5(ap,function()a1(fi,si)end,aj.pn)end)
else bn(b,function()aB(Z,function()D.aF,D.aS=fi,si;sv();j()end,function()B,F,T="s",fi,si end)end)end
end
cL.Text=f and"Tổng "..#D.fo.." mục\nMục này: "..#f.sl.." ô script"or"Chưa có mục nào";aV.Text=s and s.pn and"Bỏ ghim ô"or"Ghim ô";aU.Text=f and f.pn and"Bỏ ghim mục"or"Ghim mục";aD=true;local tx=(s and s.code)or"";I.Text,I.TextEditable=tx,s~=nil;aD=false
end
at=function(aZ)
local q=lw(a3(E.Text))
if q~=az then az,ac=q,nil end
if q==""then ac,K=nil,false;R("");j();return end
local m=aX(q);if#m==0 then ac=nil;R("Không thấy");j();return end
local O=as(m,q);ac={fi=O.fi,si=O.si,q=q}
if Q and aZ then K=true end
j()
if aZ or W.Visible then R(Q and#m>1 and string.format("%d kết quả | Mục %d, Script %d",#m,O.fi,O.si)or string.format("Mục %d, Script %d",O.fi,O.si))end
end
bn(aC,function()Q=not Q;ar();if not Q then K=false;j()end;if(E.Text or""):match("%S")then at(Q)end end)
E:GetPropertyChangedSignal("Text"):Connect(function()if Q then K=(E.Text or""):match("%S")~=nil end;at(false)end)
bn(bf,function()at(true)end)
bn(b9,function()
local q=lw(a3(E.Text));if q==""then R("Nhập tên trước.");return end
local m=aX(q);if#m==0 then ac=nil;R("Không thấy");j();return end
local t=as(m,q);ac={fi=t.fi,si=t.si,q=q};K=false;D.aF,D.aS,B,F=t.fi,t.si,nil,nil;sv();j();R(string.format("Mục %d, Script %d",t.fi,t.si))
end)
bn(bw,function()E.Text,az,ac,K="","",nil,false;R("");j()end)
bn(bs,function()local f=ab();if f then V(f.sl,{name="Script "..(#f.sl+1),code="",bc=""});D.aS,B,F=#f.sl,nil,nil;sv();rs()end end)
bn(bv,function()V(D.fo,{name="Mục "..(#D.fo+1),sl={{name="Script 1",code="",bc=""}}});D.aF,D.aS,B,F=#D.fo,1,nil,nil;sv();rs()end)
bn(aR,function()z=(not z)and true or nil;G=nil;B,F,T=nil,nil,nil;ad();j()end)
bn(bt,function()local sn=#D.fo>0 and D.lS and ao(D.lS);if not sn then return end;local f=D.fo[aa(sn.fx or 1,1,#D.fo)];f.sl=type(f.sl)=="table"and f.sl or{};V(f.sl,aa(sn.sx or 1,1,#f.sl+1),sn.slot);J(f.sl);D.aF,D.aS,B,F=ae(D.fo,f),ae(f.sl,sn.slot),nil,nil;sv();rs()end)
bn(aT,function()z=(not z)and true or nil;G=nil;B,F,T=nil,nil,nil;ad();j()end)
bn(bu,function()local sn=D.lF and ao(D.lF);if not sn then return end;V(D.fo,aa(sn.fx or 1,1,#D.fo+1),sn.folder);J(D.fo);D.aF,D.aS,B,F=ae(D.fo,sn.folder),#sn.folder.sl>0 and 1 or 0,nil,nil;sv();rs()end)
bn(aJ,function()local _,s=ab();local ok=pcall(bi,(s and s.code)or I.Text or"");aJ.Text=ok and"Đã chép"or"No clip";task.delay(1,function()if aJ.Parent then aJ.Text="Sao chép"end end)end)
bn(bB,function()local _,s=ab();if s then if s.code~=""then s.bc=s.code end;s.code="";sv();j()end end)
bn(bA,function()local _,s=ab();if s and s.bc~=""then s.code=s.bc;sv();j()end end)
I:GetPropertyChangedSignal("Text"):Connect(function()if aD then return end;local _,s=ab();if s and s.code~=I.Text then s.code=I.Text;sv()end end)
bn(aK,function()
local _,s=ab();local b6=s and s.code or""
local function aM(t)aK.Text=t;task.delay(1.2,function()if aK.Parent then aK.Text="CHẠY"end end)end
if b6==""then aM("Trống");return end
if type(loadstring)~="function"then aM("No loadstring");return end
local fn,bC=loadstring(b6);if not fn then warn(bC);aM("Lỗi cú pháp");return end
aM("Đã chạy")
task.spawn(function()local ok,e=pcall(fn);if not ok then warn(e)end end)
end)
local BK="EspMove4446_ScriptVault_backup.json"
local bk=IN("Frame");bk.Size,bk.Position,bk.BackgroundColor3,bk.BorderSizePixel,bk.Active,bk.Visible,bk.ZIndex,bk.Parent=UF(290,50),UF(155,80),aA,0,true,false,30,u;rc(bk,8)
local bS,bR=N(bk,"Sao lưu",10,10,130,30,M,12),N(bk,"Khôi phục",150,10,130,30,M,12)
local function fb(b,t,o)b.Text=t;task.delay(1.5,function()b.Text=o end)end
aw=function()bk.Visible=not bk.Visible end
bn(bS,function()
local ok,e=pcall(function()return HS:JSONEncode(D)end)
local w=ok and pcall(writefile,BK,e)
if ok then pcall(bi,e)end
fb(bS,w and"Đã lưu"or"Lỗi","Sao lưu")
end)
local aN=false
bn(bR,function()
if not aN then aN=true;fb(bR,"Ấn lại!","Khôi phục");task.delay(3,function()aN=false end);return end
aN=false
local ok,d=pcall(function()return HS:JSONDecode(readfile(BK))end)
if not(ok and type(d)=="table"and type(d.fo)=="table")then fb(bR,"Không có file","Khôi phục");return end
for _,fd in ipairs(d.fo)do fd.sl=type(fd.sl)=="table"and fd.sl or{}end
D=d;ab();sv();B,T,F,ac=nil,nil,nil,nil;fb(bR,"Đã khôi phục","Khôi phục");rs()
end)
bn(bx,function()local f,s=ab();if s then local c={name=(s.name or"").." 2",code=s.code,bc=s.bc};V(f.sl,D.aS+1,c);J(f.sl);D.aS=ae(f.sl,c)or D.aS;sv();rs()end end)
local function zm(d)us.Scale=aa(us.Scale+d,.5,1);D.sc=us.Scale;sv()end
bn(sA,function()zm(-.06)end);bn(sB,function()zm(.06)end)
bn(aV,function()local f,s=ab();if s then s.pn=not s.pn or nil;if s.pn then ao(f.sl,ae(f.sl,s));V(f.sl,1,s)end;J(f.sl);D.aS=ae(f.sl,s)or 1;ak.CanvasPosition=Vector2.new(0,0);sv();rs()end end)
bn(aU,function()local f=ab();if f then f.pn=not f.pn or nil;if f.pn then ao(D.fo,ae(D.fo,f));V(D.fo,1,f)end;J(D.fo);D.aF=ae(D.fo,f)or 1;af.CanvasPosition=Vector2.new(0,0);sv();rs()end end)
local function sl(x,al)local l=IN("TextLabel");l.Position,l.Size,l.BackgroundTransparency,l.TextColor3,l.Font,l.TextSize,l.TextXAlignment,l.Text,l.Parent=UF(x,0),UF(62,26),1,S(255,255,255),GB,11,al,"--",O;return l end
local fa,pg=sl(6,LF),sl(144,Enum.TextXAlignment.Right)
O:GetPropertyChangedSignal("Text"):Connect(function()local v=O.Text=="Script Vault";fa.Visible,pg.Visible=v,v end)
local fr,ST=0,game:GetService("Stats")
local hb=game:GetService("RunService").Heartbeat:Connect(function()fr=fr+1 end)
task.spawn(function()
local t0=os.clock()
while av.Parent do
task.wait(1)
local t=os.clock();fa.Text="FPS "..math.floor(fr/(t-t0)+.5);fr=0;t0=t
local ok,p=pcall(function()return ST.Network.ServerStatsItem["Data Ping"]:GetValue()end)
pg.Text=ok and p and"Ping "..math.floor(p+.5).."ms"or"Ping --"
end
hb:Disconnect()
end)
j()
end)
if not aH then warn("ScriptVault error:",a9)end
