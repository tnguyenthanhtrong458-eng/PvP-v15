local P,LP,UIS,RS,Lgt=game:GetService("Players"),game:GetService("Players").LocalPlayer,game:GetService("UserInputService"),game:GetService("RunService"),game:GetService("Lighting")
local PG,Cam=LP:WaitForChild("PlayerGui"),workspace.CurrentCamera
if PG:FindFirstChild("LoopV12")then pcall(function()PG.LoopV12:Destroy()end)end

local isL,isS,isR,isH,isE,isN,isFog,isAutoHigh,isForceHigh,isEvadingHigh,isOrbit,isVoidTp=false,false,false,false,false,false,false,false,false,false,false,false
local lowHpThreshold,recoverHpThreshold,autoHighHeight,d,sp,jp,orbitSpeed,orbitAngle=30,32,35,3,16,50,7,0
local voidStud,voidDuration,voidAnchorPos,voidOriginCFrame,voidEndClock=1000,4,nil,nil,0
local tP,eO,noclipCache,fogCache=nil,{},{},nil
local poseList,poseIndex={"Sau lưng","Trên cao","Phía dưới"},1
local RED_BTN,GREEN_BTN=Color3.fromRGB(150,50,50),Color3.fromRGB(45,150,70)

local g=Instance.new("ScreenGui",PG)
g.Name,g.ResetOnSpawn,g.IgnoreGuiInset="LoopV12",false,true

local m=Instance.new("Frame",g)
m.Size,m.Position,m.BackgroundColor3,m.BorderSizePixel,m.ClipsDescendants,m.Active,m.ZIndex=UDim2.new(0,256,0,248),UDim2.new(0.5,-128,0.5,-124),Color3.fromRGB(20,22,28),0,true,true,2
Instance.new("UICorner",m).CornerRadius=UDim.new(0,3)

local tb=Instance.new("Frame",m)
tb.Size,tb.BackgroundColor3,tb.BorderSizePixel,tb.Active,tb.ZIndex=UDim2.new(1,0,0,20),Color3.fromRGB(30,35,45),0,true,3
Instance.new("UICorner",tb).CornerRadius=UDim.new(0,3)

local t=Instance.new("TextLabel",tb)
t.Size,t.Position,t.BackgroundTransparency,t.Text,t.TextColor3,t.Font,t.TextSize,t.TextXAlignment,t.ZIndex=UDim2.new(1,-8,1,0),UDim2.new(0,8,0,0),1,"LOOP & SPECTATE V15",Color3.fromRGB(100,200,255),Enum.Font.GothamBold,8,Enum.TextXAlignment.Left,4

local function mkLbl(txt,x,y,w,h,sz)
	local l=Instance.new("TextLabel",m)
	l.Size,l.Position,l.BackgroundTransparency,l.Text,l.TextColor3,l.Font,l.TextSize,l.TextXAlignment,l.Active,l.ZIndex=UDim2.new(0,w,0,h),UDim2.new(0,x,0,y),1,txt,Color3.new(1,1,1),Enum.Font.GothamBold,sz or 7,Enum.TextXAlignment.Left,true,3
	return l
end

local l1,l2=mkLbl("PLAYER",6,22,102,12,7),mkLbl("CHỈ SỐ",112,22,38,12,7)
local sl1,jl1,dl=mkLbl("Spd:",112,37,24,14,7),mkLbl("Jmp:",112,54,24,14,7),mkLbl("Kc Loop:",6,105,46,14,7)
mkLbl("Né:",6,184,22,13,7) mkLbl("Hồi:",56,184,22,13,7) mkLbl("Cao:",106,184,24,13,7) mkLbl("Xoay:",166,184,28,13,7)
mkLbl("Stud:",6,226,28,13,7) mkLbl("Giây:",66,226,26,13,7)

local function mkBtn(x,y,w,h,txt,bg,sz)
	local b=Instance.new("TextButton",m)
	b.Size,b.Position,b.BackgroundColor3,b.TextColor3,b.Font,b.TextSize,b.Text,b.BorderSizePixel,b.ZIndex=UDim2.new(0,w,0,h),UDim2.new(0,x,0,y),bg or RED_BTN,Color3.new(1,1,1),Enum.Font.GothamBold,sz or 7,txt,0,4
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,3)
	return b
end

local rstBtn,levBtn,nBtn=mkBtn(152,22,30,12,"RESET",RED_BTN,6),mkBtn(184,22,30,12,"LEAVE",RED_BTN,6),mkBtn(216,22,34,12,"NOCLIP",RED_BTN,6)
local fogBtn=mkBtn(198,37,52,31,"NO FOG:\nTẮT",RED_BTN,7)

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

local sB,jB,dB=mkBox(136,37,28,14,sp),mkBox(136,54,28,14,jp),mkBox(54,105,196,14,d)
local sBtn,jBtn=mkBtn(166,37,30,14,"SET",Color3.fromRGB(45,85,135),7),mkBtn(166,54,30,14,"SET",Color3.fromRGB(45,85,135),7)
local hpBox,recBox=mkBox(28,184,26,13,lowHpThreshold,Color3.fromRGB(100,200,255)),mkBox(78,184,26,13,recoverHpThreshold,Color3.fromRGB(115,225,155))
local highDistBox,orbitSpdBox=mkBox(130,184,34,13,autoHighHeight,Color3.fromRGB(100,200,255)),mkBox(194,184,56,13,orbitSpeed,Color3.fromRGB(255,205,110))
local voidStudBox,voidTimeBox=mkBox(34,226,30,13,voidStud,Color3.fromRGB(100,200,255)),mkBox(92,226,30,13,voidDuration,Color3.fromRGB(255,205,110))
local bOrbit=mkBtn(170,200,80,22,"XOAY VÒNG: TẮT",RED_BTN,7)
local bAutoHigh,bForceHigh=mkBtn(6,200,80,22,"NÉ ÍT MÁU: TẮT",RED_BTN,7),mkBtn(88,200,80,22,"TP CAO: TẮT",RED_BTN,7)
local bVoidTp=mkBtn(126,225,124,15,"VOID TP: TẮT",RED_BTN,7)

sBtn.MouseButton1Click:Connect(function()local v=tonumber(sB.Text)if v and v>0 then sp=v end end)
jBtn.MouseButton1Click:Connect(function()local v=tonumber(jB.Text)if v and v>0 then jp=v end end)
dB.FocusLost:Connect(function()local v=tonumber(dB.Text)if v and v>0 then d=v else dB.Text=tostring(d)end end)
hpBox.FocusLost:Connect(function()local v=tonumber(hpBox.Text)if v and v>=1 and v<=100 then lowHpThreshold=math.floor(v) if recoverHpThreshold<lowHpThreshold then recoverHpThreshold=math.min(100,lowHpThreshold+10) recBox.Text=tostring(recoverHpThreshold)end end hpBox.Text=tostring(lowHpThreshold)end)
recBox.FocusLost:Connect(function()local v=tonumber(recBox.Text)if v and v>=1 and v<=100 then recoverHpThreshold=math.max(lowHpThreshold,math.floor(v))end recBox.Text=tostring(recoverHpThreshold)end)
highDistBox.FocusLost:Connect(function()local v=tonumber(highDistBox.Text)if v and v>0 then autoHighHeight=v else highDistBox.Text=tostring(autoHighHeight)end end)
orbitSpdBox.FocusLost:Connect(function()local v=tonumber(orbitSpdBox.Text)if v and v>0 then orbitSpeed=v else orbitSpdBox.Text=tostring(orbitSpeed)end end)
voidStudBox.FocusLost:Connect(function()local v=tonumber(voidStudBox.Text)if v and v>=50 and v<=15000 then voidStud=v else voidStudBox.Text=tostring(voidStud)end end)
voidTimeBox.FocusLost:Connect(function()local v=tonumber(voidTimeBox.Text)if v and v>=0.5 and v<=120 then voidDuration=v else voidTimeBox.Text=tostring(voidDuration)end end)

local f=Instance.new("Frame",m)
f.Size,f.Position,f.BackgroundTransparency,f.ClipsDescendants,f.Active,f.ZIndex=UDim2.new(1,-12,0,58),UDim2.new(0,6,0,122),1,true,true,3
local gl=Instance.new("UIGridLayout",f)
gl.CellSize,gl.CellPadding,gl.SortOrder=UDim2.new(0,78,0,26),UDim2.new(0,5,0,4),Enum.SortOrder.LayoutOrder

local function nb(txt,order)
	local b=Instance.new("TextButton",f)
	b.LayoutOrder,b.BackgroundColor3,b.TextColor3,b.Font,b.TextSize,b.TextWrapped,b.TextTruncate,b.BorderSizePixel,b.ZIndex,b.Text=order or 1,RED_BTN,Color3.new(1,1,1),Enum.Font.GothamBold,7,true,Enum.TextTruncate.AtEnd,0,4,txt
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,3)
	return b
end

local bL,bS,bR=nb("LOOP PLAYER: TẮT",1),nb("SPECTATE: TẮT",2),nb("RANDOM: TẮT",3)
local bH,bE,bP=nb("ÍT MÁU: TẮT",4),nb("ESP: TẮT",5),nb("TƯ THẾ:\nSAU LƯNG",6)

local tg=Instance.new("TextButton",g)
tg.Size,tg.Position,tg.BackgroundColor3,tg.TextColor3,tg.Font,tg.TextSize,tg.Text,tg.BorderSizePixel,tg.Active,tg.ZIndex=UDim2.new(0,62,0,22),UDim2.new(0.02,0,0.14,0),Color3.fromRGB(35,40,50),Color3.new(1,1,1),Enum.Font.GothamBold,8,"Ẩn Menu",0,true,10
Instance.new("UICorner",tg).CornerRadius=UDim.new(0,3)
tg.MouseButton1Click:Connect(function()m.Visible=not m.Visible tg.Text=m.Visible and "Ẩn Menu" or "Hiện Menu"end)

local function clampPos(obj,pos)
	local vp=Cam and Cam.ViewportSize or Vector2.new(1280,720)
	local sz=obj.AbsoluteSize
	return UDim2.new(0,math.clamp(pos.X.Scale*vp.X+pos.X.Offset,0,math.max(0,vp.X-sz.X)),0,math.clamp(pos.Y.Scale*vp.Y+pos.Y.Offset,0,math.max(0,vp.Y-sz.Y)))
end

local function bindDrag(obj,hnd)
	local dr,di,ds,sp2
	hnd.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr,ds,sp2=true,i.Position,obj.Position end end)
	hnd.InputChanged:Connect(function(i)if dr and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then di=i end end)
	UIS.InputChanged:Connect(function(i)if dr and i==di then local dl=i.Position-ds obj.Position=clampPos(obj,UDim2.new(sp2.X.Scale,sp2.X.Offset+dl.X,sp2.Y.Scale,sp2.Y.Offset+dl.Y))end end)
	UIS.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=false end end)
end
for _,h in ipairs({m,tb,f,l1,l2,sl1,jl1,dl})do bindDrag(m,h)end bindDrag(tg,tg)

local function setFogState(en)
	pcall(function()
		if en then
			if not fogCache then
				fogCache={FogEnd=Lgt.FogEnd,FogStart=Lgt.FogStart,Brightness=Lgt.Brightness,GlobalShadows=Lgt.GlobalShadows,Atmosphere={}}
				for _,at in ipairs(Lgt:GetChildren())do if at:IsA("Atmosphere")then table.insert(fogCache.Atmosphere,{inst=at,Density=at.Density,Haze=at.Haze})end end
			end
			Lgt.FogEnd,Lgt.FogStart,Lgt.Brightness,Lgt.GlobalShadows=100000,99999,math.max(Lgt.Brightness,2),false
			for _,at in ipairs(Lgt:GetChildren())do if at:IsA("Atmosphere")then at.Density,at.Haze=0,0 end end
		elseif fogCache then
			Lgt.FogEnd,Lgt.FogStart,Lgt.Brightness,Lgt.GlobalShadows=fogCache.FogEnd,fogCache.FogStart,fogCache.Brightness,fogCache.GlobalShadows
			for _,it in ipairs(fogCache.Atmosphere or {})do if it.inst and it.inst.Parent then it.inst.Density,it.inst.Haze=it.Density,it.Haze end end
		end
	end)
end
fogBtn.MouseButton1Click:Connect(function()isFog=not isFog fogBtn.Text,fogBtn.BackgroundColor3=isFog and "NO FOG:\nBẬT" or "NO FOG:\nTẮT",isFog and GREEN_BTN or RED_BTN setFogState(isFog)end)

local function ul()
	for _,c in ipairs(sl:GetChildren())do if c:IsA("TextButton")then c:Destroy()end end
	local idx=0
	for _,p in ipairs(P:GetPlayers())do
		if p~=LP then
			idx+=1
			local b=Instance.new("TextButton",sl)
			b.LayoutOrder,b.Size,b.BackgroundColor3,b.TextColor3,b.Font,b.TextSize,b.TextTruncate,b.BorderSizePixel,b.ZIndex,b.Text=idx,UDim2.new(1,-4,0,17),(tP==p)and Color3.fromRGB(60,90,170)or Color3.fromRGB(45,50,60),Color3.new(1,1,1),Enum.Font.Gotham,7,Enum.TextTruncate.AtEnd,0,4,p.DisplayName.." (@"..p.Name..")"
			Instance.new("UICorner",b).CornerRadius=UDim.new(0,3)
			b.MouseButton1Click:Connect(function()tP=p ul()end)
		end
	end
	sl.CanvasSize=UDim2.new(0,0,0,math.max(0,idx*19))
end
ul()
task.spawn(function()while task.wait(3)do pcall(ul)end end)

local function restoreCollision()
	pcall(function()
		local c=LP.Character if not c then return end
		for _,pt in ipairs(c:GetDescendants())do if pt:IsA("BasePart")then if noclipCache[pt]~=nil then pt.CanCollide=noclipCache[pt] elseif pt.Name~="HumanoidRootPart"then pt.CanCollide=true end end end
		table.clear(noclipCache)
	end)
end

local function applyNoclipStep()
	if not isN then return end
	pcall(function()
		local c=LP.Character if not c then return end
		for _,pt in ipairs(c:GetDescendants())do if pt:IsA("BasePart")then if noclipCache[pt]==nil then noclipCache[pt]=pt.CanCollide end pt.CanCollide=false end end
	end)
end
RS.Stepped:Connect(function()if isN then applyNoclipStep()end end)

local function stopVoidTp(ret)
	isVoidTp=false
	pcall(function()local mr=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")if mr then mr.Anchored=false if ret and voidOriginCFrame then mr.CFrame=voidOriginCFrame mr.AssemblyLinearVelocity=Vector3.zero end end end)
	bVoidTp.Text,bVoidTp.BackgroundColor3="VOID TP: TẮT",RED_BTN
	voidAnchorPos,voidOriginCFrame=nil,nil
end

local function startVoidTp()
	local mr=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")if not mr then return end
	voidOriginCFrame=mr.CFrame
	local fd=Vector3.new(mr.CFrame.LookVector.X,0,mr.CFrame.LookVector.Z)
	if fd.Magnitude<0.05 then fd=Vector3.new(0,0,-1)else fd=fd.Unit end
	voidAnchorPos=mr.Position+fd*voidStud+Vector3.new(0,25,0)
	voidEndClock=os.clock()+voidDuration
	isVoidTp=true
	bVoidTp.Text,bVoidTp.BackgroundColor3="VOID TP: BẬT",GREEN_BTN
	mr.Anchored,mr.AssemblyLinearVelocity,mr.AssemblyAngularVelocity=true,Vector3.zero,Vector3.zero
	mr.CFrame=CFrame.lookAt(voidAnchorPos,voidAnchorPos+fd)
end

local fired=false
bVoidTp.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then fired=true if isVoidTp then stopVoidTp(true)else startVoidTp()end end end)
bVoidTp.MouseButton1Click:Connect(function()if fired then fired=false return end if isVoidTp then stopVoidTp(true)else startVoidTp()end end)

rstBtn.MouseButton1Click:Connect(function()pcall(function()local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")if h then h.Health=0 end end)end)
levBtn.MouseButton1Click:Connect(function()pcall(function()game:Shutdown()end)end)

local function rs()bL.Text,bL.BackgroundColor3="LOOP PLAYER: TẮT",RED_BTN bR.Text,bR.BackgroundColor3="RANDOM: TẮT",RED_BTN bH.Text,bH.BackgroundColor3="ÍT MÁU: TẮT",RED_BTN end
bL.MouseButton1Click:Connect(function()isL,isR,isH=not isL,false,false rs()if isL then bL.Text,bL.BackgroundColor3="LOOP PLAYER: BẬT",GREEN_BTN end end)
bR.MouseButton1Click:Connect(function()isR,isL,isH=not isR,false,false rs()if isR then bR.Text,bR.BackgroundColor3,tP="RANDOM: BẬT",GREEN_BTN,nil end end)
bH.MouseButton1Click:Connect(function()isH,isL,isR=not isH,false,false rs()if isH then bH.Text,bH.BackgroundColor3,tP="ÍT MÁU: BẬT",GREEN_BTN,nil end end)
bAutoHigh.MouseButton1Click:Connect(function()isAutoHigh=not isAutoHigh if not isAutoHigh then isEvadingHigh=false end bAutoHigh.Text=isAutoHigh and "NÉ ÍT MÁU: BẬT" or "NÉ ÍT MÁU: TẮT" bAutoHigh.BackgroundColor3=isAutoHigh and GREEN_BTN or RED_BTN end)
bForceHigh.MouseButton1Click:Connect(function()isForceHigh=not isForceHigh bForceHigh.Text=isForceHigh and "TP CAO: BẬT" or "TP CAO: TẮT" bForceHigh.BackgroundColor3=isForceHigh and GREEN_BTN or RED_BTN end)
bOrbit.MouseButton1Click:Connect(function()isOrbit=not isOrbit bOrbit.Text=isOrbit and "XOAY VÒNG: BẬT" or "XOAY VÒNG: TẮT" bOrbit.BackgroundColor3=isOrbit and GREEN_BTN or RED_BTN end)
bS.MouseButton1Click:Connect(function()isS=not isS bS.Text,bS.BackgroundColor3=isS and "SPECTATE: BẬT" or "SPECTATE: TẮT",isS and GREEN_BTN or RED_BTN if not isS then pcall(function()local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")if h then Cam.CameraSubject=h end end)end end)
bE.MouseButton1Click:Connect(function()isE=not isE bE.Text,bE.BackgroundColor3=isE and "ESP: BẬT" or "ESP: TẮT",isE and GREEN_BTN or RED_BTN if not isE then for p,dt in pairs(eO)do pcall(function()if dt.h then dt.h:Destroy()end if dt.b then dt.b:Destroy()end end)eO[p]=nil end end end)
nBtn.MouseButton1Click:Connect(function()isN=not isN nBtn.BackgroundColor3=isN and GREEN_BTN or RED_BTN if isN then applyNoclipStep()else restoreCollision()end end)
bP.MouseButton1Click:Connect(function()poseIndex=(poseIndex%#poseList)+1 bP.Text="TƯ THẾ:\n"..string.upper(poseList[poseIndex])end)

task.spawn(function()
	while task.wait(0.1)do
		if isE then
			pcall(function()
				local mh=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
				for _,p in ipairs(P:GetPlayers())do
					if p~=LP and p.Character then
						local th,hd=p.Character:FindFirstChild("HumanoidRootPart"),p.Character:FindFirstChild("Head")
						if th then hd=hd or th
							if not eO[p]then
								local h=Instance.new("Highlight",g) h.Adornee,h.DepthMode,h.FillColor,h.FillTransparency,h.OutlineColor,h.OutlineTransparency=p.Character,Enum.HighlightDepthMode.AlwaysOnTop,Color3.new(1,1,1),0.7,Color3.new(1,1,1),0.2
								local b=Instance.new("BillboardGui",g) b.Adornee,b.AlwaysOnTop,b.Size,b.StudsOffset=hd,true,UDim2.new(0,96,0,24),Vector3.new(0,2,0)
								local tx=Instance.new("TextLabel",b) tx.Size,tx.BackgroundTransparency,tx.TextColor3,tx.TextStrokeTransparency,tx.Font,tx.TextScaled,tx.Text=UDim2.new(1,0,1,0),1,Color3.new(1,1,1),0,Enum.Font.GothamBold,true,p.DisplayName
								eO[p]={h=h,b=b,t=tx}
							end
							eO[p].t.Text=p.DisplayName
							if mh then local sc=math.clamp((mh.Position-th.Position).Magnitude/80,0.65,1.0) eO[p].b.Size=UDim2.new(0,96*sc,0,24*sc)end
						end
					end
				end
				for p,dt in pairs(eO)do if not p.Character or not p.Character:FindFirstChild("HumanoidRootPart")or not p.Character:FindFirstChildOfClass("Humanoid")or p.Character:FindFirstChildOfClass("Humanoid").Health<=0 then pcall(function()dt.h:Destroy()dt.b:Destroy()end)eO[p]=nil end end
			end)
		end
	end
end)

local function getHP(p)
	local ok,hp=pcall(function()if p and p.Character then local hum,h=p.Character:FindFirstChildOfClass("Humanoid"),p.Character:FindFirstChild("HumanoidRootPart")if hum and hum.Health>0 and h and h.Position.Y>-20 then return hum.Health end end return math.huge end)
	return ok and hp or math.huge
end

local function getLoopCFrame(tr,dist,poseName,useOrbit,ang)
	if useOrbit then
		local yOff=(poseName=="Trên cao")and math.max(3,dist*0.7)or((poseName=="Phía dưới")and -math.max(3,dist*0.7)or 0)
		return CFrame.lookAt(tr.Position+Vector3.new(math.cos(ang)*dist,yOff,math.sin(ang)*dist),tr.Position)
	end
	if poseName=="Trên cao"then return CFrame.lookAt(tr.Position+Vector3.new(0,dist,0),tr.Position)
	elseif poseName=="Phía dưới"then return CFrame.lookAt(tr.Position-Vector3.new(0,dist,0),tr.Position)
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
			if voidAnchorPos then mr.Anchored,mr.CFrame,mr.AssemblyLinearVelocity=true,CFrame.new(voidAnchorPos),Vector3.zero end
			return
		end
		if isOrbit then orbitAngle=(orbitAngle+(dt or 0.016)*orbitSpeed)%(math.pi*2)end
		if isR and getHP(tP)==math.huge then
			local av={}for _,p in ipairs(P:GetPlayers())do if p~=LP and getHP(p)~=math.huge then table.insert(av,p)end end
			if #av>0 then tP=av[math.random(1,#av)]ul()end
		elseif isH then
			local lHP,lPlr=getHP(tP),nil
			for _,p in ipairs(P:GetPlayers())do if p~=LP then local hp=getHP(p)if hp<lHP then lHP,lPlr=hp,p end end end
			if lPlr then tP=lPlr ul()end
		end
		if isS and tP and tP.Character then local th=tP.Character:FindFirstChildOfClass("Humanoid")if th and th.Health>0 then Cam.CameraSubject=th end end
		if isForceHigh and mr and mh and mh.Health>0 then local tr=getTargetRootForEvade(mr)if tr then mr.CFrame,mr.AssemblyLinearVelocity=CFrame.lookAt(tr.Position+Vector3.new(0,autoHighHeight,0),tr.Position),Vector3.zero end return end
		if isAutoHigh and mr and mh and mh.Health>0 then
			local thHp,recHp=(lowHpThreshold/100)*math.max(100,mh.MaxHealth),(recoverHpThreshold/100)*math.max(100,mh.MaxHealth)
			if mh.Health<=thHp then isEvadingHigh=true elseif isEvadingHigh and mh.Health>=recHp then isEvadingHigh=false end
			if isEvadingHigh then local tr=getTargetRootForEvade(mr)if tr then mr.CFrame,mr.AssemblyLinearVelocity=CFrame.lookAt(tr.Position+Vector3.new(0,autoHighHeight,0),tr.Position),Vector3.zero end return end
		else isEvadingHigh=false end
		if(isL or isR or isH)and tP and tP.Character then
			
