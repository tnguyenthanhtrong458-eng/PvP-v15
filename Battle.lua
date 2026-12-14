local P,LP,UIS,RS=game:GetService("Players"),game:GetService("Players").LocalPlayer,game:GetService("UserInputService"),game:GetService("RunService")
local PG,Cam=LP:WaitForChild("PlayerGui"),workspace.CurrentCamera
if PG:FindFirstChild("LoopV12")then pcall(function()PG.LoopV12:Destroy()end)end

local isL,isS,isR,isH,isE,isN,isFog,isAutoHigh,isForceHigh,isEvadingHigh,isOrbit,isVoidTp,isFly=false,false,false,false,false,false,false,false,false,false,false,false,false
local lowHpThreshold,recoverHpThreshold,autoHighHeight,d,sp,jp,orbitSpeed,orbitAngle=30,12,15,3,16,50,7,0
local voidStud,voidDuration,voidAnchorPos,voidOriginCFrame,voidEndClock=1000,4,nil,nil,0
local customTpDist,flySpeed=2500,60
local tP,e0,noclipCache,fogCache=nil,{},{},nil
local poseList,poseIndex={"Sau lưng","Trên cao","Phía dưới"},1
local RED_BTN,GREEN_BTN,BLUE_BTN=Color3.fromRGB(150,50,50),Color3.fromRGB(45,150,70),Color3.fromRGB(45,85,135)

local g=Instance.new("ScreenGui",PG)
g.Name,g.ResetOnSpawn,g.IgnoreGuiInset="LoopV12",false,true

local m=Instance.new("Frame",g)
m.Size,m.Position,m.BackgroundColor3,m.BorderSizePixel,m.ClipsDescendants,m.Active,m.ZIndex=UDim2.new(0,264,0,280),UDim2.new(0.5,-132,0.06,0),Color3.fromRGB(20,22,30),0,true,true,2
Instance.new("UICorner",m).CornerRadius=UDim.new(0,8)

local tb=Instance.new("Frame",m)
tb.Size,tb.BackgroundColor3,tb.BorderSizePixel,tb.Active,tb.ZIndex=UDim2.new(1,0,0,20),Color3.fromRGB(30,35,45),0,true,3
Instance.new("UICorner",tb).CornerRadius=UDim.new(0,8)

local t=Instance.new("TextLabel",tb)
t.Size,t.Position,t.BackgroundTransparency,t.Text,t.TextColor3,t.Font,t.TextSize,t.TextXAlignment,t.ZIndex=UDim2.new(1,-8,1,0),UDim2.new(0,8,0,0),1,"LOOP & SPECTATE V15",Color3.fromRGB(100,200,255),Enum.Font.GothamBold,8,Enum.TextXAlignment.Left,4

local function mkLbl(txt,x,y,w,h,sz)
	local l=Instance.new("TextLabel",m)
	l.Size,l.Position,l.BackgroundTransparency,l.Text,l.TextColor3,l.Font,l.TextSize,l.TextXAlignment,l.Active,l.ZIndex=UDim2.new(0,w,0,h),UDim2.new(0,x,0,y),1,txt,Color3.new(1,1,1),Enum.Font.GothamBold,sz or 7,Enum.TextXAlignment.Left,true,4
	return l
end

local l1,l2=mkLbl("PLAYER",6,22,102,12,7),mkLbl("CHỈ SỐ",112,22,38,12,7)
local s1l,j1l,d1=mkLbl("Spd:",112,37,24,14,7),mkLbl("Jmp:",112,54,24,14,7),mkLbl("Kc loop:",6,105,46,14,7)
mkLbl("Máu:",6,184,22,13,7) mkLbl("Tốc:",66,184,22,13,7) mkLbl("Cao:",106,184,26,13,7) mkLbl("Xoay:",166,184,28,13,7)
mkLbl("Stud:",6,226,28,13,7) mkLbl("Giây:",66,226,26,13,7)
mkLbl("Xa map:",6,244,36,13,7) mkLbl("Bay:",118,244,22,13,7)

local function mkBtn(x,y,w,h,txt,bg,sz)
	local b=Instance.new("TextButton",m)
	b.Size,b.Position,b.BackgroundColor3,b.TextColor3,b.Font,b.TextSize,b.Text,b.BorderSizePixel,b.ZIndex=UDim2.new(0,w,0,h),UDim2.new(0,x,0,y),bg or RED_BTN,Color3.new(1,1,1),Enum.Font.GothamBold,sz or 7,txt,0,4
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,3)
	return b
end

local rstBtn,levBtn,nBtn=mkBtn(152,22,30,12,"RESET",RED_BTN,6),mkBtn(184,22,30,12,"LEAVE",RED_BTN,6),mkBtn(216,22,42,12,"NOCLIP",RED_BTN,6)
local fogBtn=mkBtn(198,37,60,31,"NO FOG: TẮT",RED_BTN,7)

local sl=Instance.new("ScrollingFrame",m)
sl.Size,sl.Position,sl.BackgroundColor3,sl.ScrollBarThickness,sl.BorderSizePixel,sl.ClipsDescendants,sl.ZIndex=UDim2.new(0,102,0,66),UDim2.new(0,6,0,36),Color3.fromRGB(30,35,45),2,0,true,3
Instance.new("UICorner",sl).CornerRadius=UDim.new(0,3)
local slLayout=Instance.new("UIListLayout",sl)
slLayout.Padding,slLayout.SortOrder=UDim.new(0,2),Enum.SortOrder.LayoutOrder

local function mkBox(x,y,w,h,txt,col)
	local b=Instance.new("TextBox",m)
	b.Size,b.Position,b.BackgroundColor3,b.TextColor3,b.Font,b.TextSize,b.Text,b.BorderSizePixel,b.ZIndex=UDim2.new(0,w,0,h),UDim2.new(0,x,0,y),Color3.fromRGB(40,45,55),col or Color3.new(1,1,1),Enum.Font.GothamBold,7,tostring(txt),0,4
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,3)
	return b
end

local sB,jB,dB=mkBox(136,37,28,14,sp),mkBox(136,54,28,14,jp),mkBox(54,105,204,14,d)
local sBtn,jBtn=mkBtn(166,37,30,14,"SET",BLUE_BTN,7),mkBtn(166,54,30,14,"SET",BLUE_BTN,7)
local hpBox,recBox=mkBox(28,184,26,13,lowHpThreshold,Color3.fromRGB(100,200,255)),mkBox(78,184,26,13,recoverHpThreshold,Color3.fromRGB(100,200,255))
local highDistBox,orbitSpdBox=mkBox(130,184,34,13,autoHighHeight,Color3.fromRGB(100,200,255)),mkBox(194,184,64,13,orbitSpeed,Color3.fromRGB(255,205,110))
local voidStudBox,voidTimeBox=mkBox(34,226,30,13,voidStud,Color3.fromRGB(100,200,255)),mkBox(92,226,30,13,voidDuration,Color3.fromRGB(255,205,110))
local bOrbit=mkBtn(176,200,82,22,"XOAY VÒNG: TẮT",RED_BTN,7)
local bAutoHigh,bForceHigh=mkBtn(6,200,82,22,"NÉ ÍT MÁU: TẮT",RED_BTN,7),mkBtn(91,200,82,22,"TP CAO: TẮT",RED_BTN,7)
local bVoidTp=mkBtn(126,225,132,15,"VOID TP: TẮT",RED_BTN,7)

local customDistBox=mkBox(42,244,36,13,customTpDist,Color3.fromRGB(100,200,255))
local bTpOut=mkBtn(80,244,36,13,"TP RA",BLUE_BTN,6)
local flySpdBox=mkBox(140,244,32,13,flySpeed,Color3.fromRGB(255,205,110))
local bFly=mkBtn(175,244,46,13,"BAY: TẮT",RED_BTN,6)
local bTpBack=mkBtn(223,244,35,13,"VỀ",Color3.fromRGB(70,80,100),6)

sBtn.MouseButton1Click:Connect(function()local v=tonumber(sB.Text)if v and v>0 then sp=v end end)
jBtn.MouseButton1Click:Connect(function()local v=tonumber(jB.Text)if v and v>0 then jp=v end end)
dB.FocusLost:Connect(function()local v=tonumber(dB.Text)if v and v>0 then d=v else dB.Text=tostring(d)end end)
hpBox.FocusLost:Connect(function()local v=tonumber(hpBox.Text)if v and v>=1 and v<=100 then lowHpThreshold=math.floor(v)if recoverHpThreshold<lowHpThreshold then recoverHpThreshold=math.min(100,lowHpThreshold+10)recBox.Text=tostring(recoverHpThreshold)end end hpBox.Text=tostring(lowHpThreshold)end)
recBox.FocusLost:Connect(function()local v=tonumber(recBox.Text)if v and v>=1 and v<=100 then recoverHpThreshold=math.max(lowHpThreshold,math.floor(v))end recBox.Text=tostring(recoverHpThreshold)end)
highDistBox.FocusLost:Connect(function()local v=tonumber(highDistBox.Text)if v and v>0 then autoHighHeight=v else highDistBox.Text=tostring(autoHighHeight)end end)
orbitSpdBox.FocusLost:Connect(function()local v=tonumber(orbitSpdBox.Text)if v and v>0 then orbitSpeed=v else orbitSpdBox.Text=tostring(orbitSpeed)end end)
voidStudBox.FocusLost:Connect(function()local v=tonumber(voidStudBox.Text)if v and v>=50 and v<=15000 then voidStud=v else voidStudBox.Text=tostring(voidStud)end end)
voidTimeBox.FocusLost:Connect(function()local v=tonumber(voidTimeBox.Text)if v and v>=0.5 and v<=120 then voidDuration=v else voidTimeBox.Text=tostring(voidDuration)end end)
customDistBox.FocusLost:Connect(function()local v=tonumber(customDistBox.Text)if v and v>=50 and v<=50000 then customTpDist=v else customDistBox.Text=tostring(customTpDist)end end)
flySpdBox.FocusLost:Connect(function()local v=tonumber(flySpdBox.Text)if v and v>0 then flySpeed=v else flySpdBox.Text=tostring(flySpeed)end end)

local f=Instance.new("Frame",m)
f.Size,f.Position,f.BackgroundTransparency,f.ClipsDescendants,f.Active,f.ZIndex=UDim2.new(1,-12,0,58),UDim2.new(0,6,0,122),1,true,true,3
local gl=Instance.new("UIGridLayout",f)
gl.CellSize,gl.CellPadding,gl.SortOrder=UDim2.new(0,80,0,26),UDim2.new(0,5,0,4),Enum.SortOrder.LayoutOrder

local function nb(txt,order)
	local b=Instance.new("TextButton",f)
	b.LayoutOrder,b.BackgroundColor3,b.TextColor3,b.Font,b.TextSize,b.TextWrapped,b.TextTruncate,b.BorderSizePixel,b.ZIndex=order,RED_BTN,Color3.new(1,1,1),Enum.Font.GothamBold,7,true,Enum.TextTruncate.AtEnd,0,4
	b.Text=txt
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,3)
	return b
end

local lBtn,sBtn2,rBtn,hBtn,eBtn,nBtn2,bpBtn=nb("LOOP: TẮT",1),nb("SOI: TẮT",2),nb("RND: TẮT",3),nb("HP: TẮT",4),nb("ESP: TẮT",5),nb("NÉ: TẮT",6),nb("THẾ\nSAU LƯNG",7)

local function applyNoFog()
	if not fogCache then
		fogCache={FogEnd=Lgt.FogEnd,FogStart=Lgt.FogStart,FogColor=Lgt.FogColor,Atmos={}}
		for _,v in ipairs(Lgt:GetChildren())do
			if v:IsA("Atmosphere")then table.insert(fogCache.Atmos,{obj=v,density=v.Density,haze=v.Haze,glare=v.Glare})end
		end
	end
	Lgt.FogStart,Lgt.FogEnd=1e9,1e9
	for _,v in ipairs(Lgt:GetChildren())do if v:IsA("Atmosphere")then v.Density,v.Haze,v.Glare=0,0,0 end end
end
local function restoreFog()
	if fogCache then
		Lgt.FogStart,Lgt.FogEnd,Lgt.FogColor=fogCache.FogStart or 0,fogCache.FogEnd or 100000,fogCache.FogColor or Color3.new(1,1,1)
		for _,item in ipairs(fogCache.Atmos or{})do if item.obj and item.obj.Parent then item.obj.Density,item.obj.Haze,item.obj.Glare=item.density,item.haze,item.glare end end
		fogCache=nil
	end
end
local function applyNoclipStep()
	local ch=LP.Character
	if not ch then return end
	for _,v in ipairs(ch:GetDescendants())do
		if v:IsA("BasePart")then
			if noclipCache[v]==nil then noclipCache[v]=v.CanCollide end
			v.CanCollide=false
		end
	end
end
local function restoreCollision()
	for part,wasCollide in pairs(noclipCache)do if part and part.Parent and part:IsA("BasePart")then pcall(function()part.CanCollide=wasCollide end)end end
	noclipCache={}
end
local function stopVoidTp(returnToOrigin)
	isVoidTp=false
	bVoidTp.Text,bVoidTp.BackgroundColor3="VOID TP: TẮT",RED_BTN
	local ch=LP.Character
	local mr=ch and ch:FindFirstChild("HumanoidRootPart")
	if mr then mr.Anchored=false mr.AssemblyLinearVelocity=Vector3.zero end
	if returnToOrigin and voidOriginCFrame and mr then pcall(function()mr.CFrame=voidOriginCFrame end)end
	voidOriginCFrame,voidAnchorPos=nil,nil
end
local function startVoidTp()
	local ch=LP.Character
	local mr=ch and ch:FindFirstChild("HumanoidRootPart")
	if not mr then return end
	voidOriginCFrame=mr.CFrame
	local targetPos=mr.Position+Vector3.new(0,voidStud,0)
	voidAnchorPos=targetPos
	voidEndClock=os.clock()+voidDuration
	isVoidTp=true
	bVoidTp.BackgroundColor3=GREEN_BTN
	bVoidTp.Text=string.format("VOID: %.1fs",voidDuration)
	pcall(function()mr.Anchored=true mr.CFrame=CFrame.new(targetPos) mr.AssemblyLinearVelocity=Vector3.zero end)
end

local function tpOutCustom()
	local ch=LP.Character
	local mr=ch and ch:FindFirstChild("HumanoidRootPart")
	if not mr then return end
	if not voidOriginCFrame then voidOriginCFrame=mr.CFrame end
	local dist=tonumber(customDistBox.Text) or customTpDist
	customTpDist=dist
	local look=Cam and Cam.CFrame.LookVector or Vector3.new(0,0,-1)
	local flat=Vector3.new(look.X,0,look.Z)
	if flat.Magnitude<0.05 then flat=Vector3.new(0,0,-1) else flat=flat.Unit end
	local dest=mr.Position+flat*dist+Vector3.new(0,120,0)
	pcall(function()
		mr.Anchored=false
		mr.AssemblyLinearVelocity=Vector3.zero
		mr.CFrame=CFrame.new(dest,dest+flat)
	end)
end

local function tpBackCustom()
	local ch=LP.Character
	local mr=ch and ch:FindFirstChild("HumanoidRootPart")
	if not mr or not voidOriginCFrame then return end
	pcall(function()
		mr.Anchored=false
		mr.AssemblyLinearVelocity=Vector3.zero
		mr.CFrame=voidOriginCFrame
	end)
end

local function setFlyState(state)
	isFly=state
	bFly.Text,bFly.BackgroundColor3=isFly and"BAY: BẬT"or"BAY: TẮT",isFly and GREEN_BTN or RED_BTN
	local ch=LP.Character
	local mr=ch and ch:FindFirstChild("HumanoidRootPart")
	local hum=ch and ch:FindFirstChildOfClass("Humanoid")
	if mr then
		mr.Anchored=isFly
		mr.AssemblyLinearVelocity=Vector3.zero
	end
	if hum then hum.PlatformStand=isFly end
end

rstBtn.MouseButton1Click:Connect(function()pcall(function()if LP.Character then LP.Character:BreakJoints()end end)end)
levBtn.MouseButton1Click:Connect(function()pcall(function()LP:Kick("Rời server")end)end)
nBtn.MouseButton1Click:Connect(function()isN=not isN nBtn.BackgroundColor3=isN and GREEN_BTN or RED_BTN if isN then applyNoclipStep()else restoreCollision()end end)
fogBtn.MouseButton1Click:Connect(function()isFog=not isFog fogBtn.Text,fogBtn.BackgroundColor3=isFog and"NO FOG: BẬT"or"NO FOG: TẮT",isFog and GREEN_BTN or RED_BTN if isFog then applyNoFog()else restoreFog()end end)
bTpOut.MouseButton1Click:Connect(function()tpOutCustom()end)
bTpBack.MouseButton1Click:Connect(function()tpBackCustom()end)
bFly.MouseButton1Click:Connect(function()setFlyState(not isFly)end)

local function ul()
	for _,v in ipairs(sl:GetChildren())do if v:IsA("TextButton")then v:Destroy()end end
	local plrs=P:GetPlayers()
	table.sort(plrs,function(a,b)return a.Name:lower()<b.Name:lower()end)
	for i,p in ipairs(plrs)do
		if p~=LP then
			local b=Instance.new("TextButton",sl)
			b.Size,b.LayoutOrder,b.BackgroundColor3,b.TextColor3,b.Font,b.TextSize,b.Text,b.TextXAlignment,b.TextTruncate,b.BorderSizePixel,b.ZIndex=UDim2.new(1,-4,0,18),i,(tP==p)and Color3.fromRGB(0,120,215)or Color3.fromRGB(45,50,65),Color3.new(1,1,1),Enum.Font.Gotham,7,p.DisplayName.." (@"..p.Name..")",Enum.TextXAlignment.Left,Enum.TextTruncate.AtEnd,0,4
			Instance.new("UICorner",b).CornerRadius=UDim.new(0,2)
			b.MouseButton1Click:Connect(function()tP=(tP==p)and nil or p ul()end)
		end
	end
	task.wait()
	sl.CanvasSize=UDim2.new(0,0,0,slLayout.AbsoluteContentSize.Y+4)
end
P.PlayerAdded:Connect(ul) P.PlayerRemoving:Connect(function(p)if tP==p then tP=nil end ul()end) ul()

local function st(btn,v,onT,offT)btn.Text,btn.BackgroundColor3=v and onT or offT,v and GREEN_BTN or RED_BTN end
lBtn.MouseButton1Click:Connect(function()isL=not isL if isL then isR,isH=false,false st(rBtn,false,"RND: BẬT","RND: TẮT")st(hBtn,false,"HP: BẬT","HP: TẮT")end st(lBtn,isL,"LOOP: BẬT","LOOP: TẮT")end)
sBtn2.MouseButton1Click:Connect(function()isS=not isS st(sBtn2,isS,"SOI: BẬT","SOI: TẮT")if not isS and LP.Character then local h=LP.Character:FindFirstChild("Humanoid")if h then Cam.CameraSubject=h end end end)
rBtn.MouseButton1Click:Connect(function()isR=not isR if isR then isL,isH=false,false st(lBtn,false,"LOOP: BẬT","LOOP: TẮT")st(hBtn,false,"HP: BẬT","HP: TẮT")end st(rBtn,isR,"RND: BẬT","RND: TẮT")end)
hBtn.MouseButton1Click:Connect(function()isH=not isH if isH then isL,isR=false,false st(lBtn,false,"LOOP: BẬT","LOOP: TẮT")st(rBtn,false,"RND: BẬT","RND: TẮT")end st(hBtn,isH,"HP: BẬT","HP: TẮT")end)
bOrbit.MouseButton1Click:Connect(function()isOrbit=not isOrbit st(bOrbit,isOrbit,"XOAY VÒNG: BẬT","XOAY VÒNG: TẮT")end)
bAutoHigh.MouseButton1Click:Connect(function()isAutoHigh=not isAutoHigh if not isAutoHigh then isEvadingHigh=false end st(bAutoHigh,isAutoHigh,"NÉ ÍT MÁU: BẬT","NÉ ÍT MÁU: TẮT")end)
bForceHigh.MouseButton1Click:Connect(function()isForceHigh=not isForceHigh st(bForceHigh,isForceHigh,"TP CAO: TẮT","TP CAO: TẮT")end)
bVoidTp.MouseButton1Click:Connect(function()if isVoidTp then stopVoidTp(true)else startVoidTp()end end)
eBtn.MouseButton1Click:Connect(function()isE=not isE st(eBtn,isE,"ESP: BẬT","ESP: TẮT")if not isE then for _,dt in pairs(e0)do pcall(function()dt.h:Destroy()end)pcall(function()dt.b:Destroy()end)end e0={}end end)
nBtn2.MouseButton1Click:Connect(function()isN=not isN nBtn.BackgroundColor3=isN and GREEN_BTN or RED_BTN if isN then applyNoclipStep()else restoreCollision()end st(nBtn2,isN,"NÉ: BẬT","NÉ: TẮT")end)
bpBtn.MouseButton1Click:Connect(function()poseIndex=(poseIndex%#poseList)+1 bpBtn.Text="THẾ\n"..string.upper(poseList[poseIndex])end)

task.spawn(function()
	while task.wait(0.1)do
		if isE then
			pcall(function()
				local mh=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
				for _,p in ipairs(P:GetPlayers())do
					if p~=LP and p.Character then
						local th,hd=p.Character:FindFirstChild("HumanoidRootPart"),p.Character:FindFirstChild("Head")
						if th and hd and th.Position.Y>-20 then
							if not e0[p]then
								local h=Instance.new("Highlight",g)
								h.Adornee,h.DepthMode,h.FillColor,h.FillTransparency,h.OutlineColor,h.OutlineTransparency=p.Character,Enum.HighlightDepthMode.AlwaysOnTop,Color3.new(1,1,1),0.7,Color3.new(1,1,1),0.2
								local b=Instance.new("BillboardGui",g)
								b.Adornee,b.AlwaysOnTop,b.Size,b.StudsOffset=hd,true,UDim2.new(0,96,0,24),Vector3.new(0,2,0)
								local tl=Instance.new("TextLabel",b)
								tl.Size,tl.BackgroundTransparency,tl.TextColor3,tl.TextStrokeTransparency,tl.Text,tl.Font,tl.TextScaled,tl.TextXAlignment=UDim2.new(1,0,1,0),1,Color3.new(1,1,1),0,p.DisplayName,Enum.Font.GothamBold,true,Enum.TextXAlignment.Left
								e0[p]={h=h,b=b,t=tl}
							end
							e0[p].t.Text=p.DisplayName
							if mh then local sc=math.clamp((mh.Position-th.Position).Magnitude/80,0.65,1.0)e0[p].b.Size=UDim2.new(0,96*sc,0,24*sc)end
						end
					end
				end
				for p,dt in pairs(e0)do
					if not p.Character or not p.Character:FindFirstChild("HumanoidRootPart")or not p.Character:FindFirstChildOfClass("Humanoid")or p.Character:FindFirstChildOfClass("Humanoid").Health<=0 then
						pcall(function()dt.h:Destroy()end)pcall(function()dt.b:Destroy()end)e0[p]=nil
					end
				end
			end)
		end
	end
end)

local function getHP(p)
	local ok,hp=pcall(function()if p and p.Character then local hum,h=p.Character:FindFirstChildOfClass("Humanoid"),p.Character:FindFirstChild("HumanoidRootPart")if hum and h and hum.Health>0 and h.Position.Y>-20 then return hum.Health end end return math.huge end)
	return ok and hp or math.huge
end

local function getLoopCFrame(tr,dist,poseName,useOrbit,ang)
	if useOrbit then
		local yOff=(poseName=="Trên cao")and math.max(3,dist*0.7)or((poseName=="Phía dưới")and -math.max(3,dist*0.7)or 0)
		return CFrame.lookAt(tr.Position+Vector3.new(math.cos(ang)*dist,yOff,math.sin(ang)*dist),tr.Position)
	end
	if poseName=="Trên cao"then return CFrame.lookAt(tr.Position+Vector3.new(0,dist,0),tr.Position)
	elseif poseName=="Phía dưới"then return CFrame.lookAt(tr.Position+Vector3.new(0,-dist,0),tr.Position)
	else return tr.CFrame*CFrame.new(0,0,dist)end
end

local function getTargetRootForEvade(myRoot)
	if tP and tP.Character then local tr,th=tP.Character:FindFirstChild("HumanoidRootPart"),tP.Character:FindFirstChildOfClass("Humanoid")if tr and th and th.Health>0 and tr.Position.Y>-20 then return tr end end
	if not myRoot then return nil end
	local bestR,bestD=nil,math.huge
	for _,p in ipairs(P:GetPlayers())do if p~=LP and p.Character then local r,h=p.Character:FindFirstChild("HumanoidRootPart"),p.Character:FindFirstChildOfClass("Humanoid")if r and h and h.Health>0 and r.Position.Y>-20 then local dist=(r.Position-myRoot.Position).Magnitude if dist<bestD then bestD,bestR=dist,r end end end end
	return bestR
end

RS.Heartbeat:Connect(function(dt)
	pcall(function()
		local mc=LP.Character local mh,mr=mc and mc:FindFirstChildOfClass("Humanoid"),mc and mc:FindFirstChild("HumanoidRootPart")
		if mh then mh.WalkSpeed,mh.UseJumpPower,mh.JumpPower=sp,true,jp end
		if isVoidTp and mr and mh and mh.Health>0 then
			local rem=voidEndClock-os.clock()
			if rem<=0 then stopVoidTp(true)return end
			bVoidTp.Text=string.format("VOID: %.1fs",rem)
			if voidAnchorPos then
				mr.Anchored,mr.CFrame,mr.AssemblyLinearVelocity=true,CFrame.new(voidAnchorPos),Vector3.zero
				return
			end
		end
		if isFly and mr and mh and mh.Health>0 then
			local step=math.max(1,tonumber(flySpdBox.Text) or flySpeed)*(dt or 0.016)
			local moveDir=mh.MoveDirection
			local fwd=Cam and Cam.CFrame.LookVector or Vector3.new(0,0,-1)
			local right=Cam and Cam.CFrame.RightVector or Vector3.new(1,0,0)
			local delta=Vector3.zero
			if moveDir.Magnitude>0.05 then
				local forwardAmt=moveDir:Dot(Vector3.new(fwd.X,0,fwd.Z))
				local sideAmt=moveDir:Dot(Vector3.new(right.X,0,right.Z))
				delta=(fwd*forwardAmt+right*sideAmt)
				if delta.Magnitude>0.01 then delta=delta.Unit*step end
			end
			local newPos=mr.Position+delta
			mr.Anchored=true
			mr.AssemblyLinearVelocity=Vector3.zero
			mr.CFrame=CFrame.new(newPos,newPos+fwd)
			return
		end
		if isOrbit then orbitAngle=(orbitAngle+(dt or 0.016)*orbitSpeed)%(math.pi*2)end
		if isR and getHP(tP)==math.huge then
			local av={}for _,p in ipairs(P:GetPlayers())do if p~=LP and getHP(p)<math.huge then table.insert(av,p)end end
			if #av>0 then tP=av[math.random(1,#av)]ul()end
		elseif isH then
			local lHP,lPlr=getHP(tP),nil
			for _,p in ipairs(P:GetPlayers())do if p~=LP then local hp=getHP(p)if hp<lHP then lHP,lPlr=hp,p end end
			if lPlr then tP=lPlr ul()end
		end
		if isS and tP and tP.Character then local th=tP.Ch
