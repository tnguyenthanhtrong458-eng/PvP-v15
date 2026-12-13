local P,LP=game:GetService("Players"),game:GetService("Players").LocalPlayer
local UIS,RS,Lgt=game:GetService("UserInputService"),game:GetService("RunService"),game:GetService("Lighting")
local PG,Cam=LP:WaitForChild("PlayerGui"),workspace.CurrentCamera
if PG:FindFirstChild("LoopV12")then PG.LoopV12:Destroy()end

local T,F=true,false
local RED,GREEN=Color3.fromRGB(150,50,50),Color3.fromRGB(45,150,70)
local S={L=F,S=F,R=F,H=F,E=F,N=F,Fog=F,AH=F,FH=F,Ev=F,O=F,V=F}
local hpT,hpR,ahH,d,sp,jp,oS,oA=30,32,35,3,16,50,7,0
local vS,vD,vPos,vCF,vC=1000,4,nil,nil,0
local tP,esp,nc,fc=nil,{},{},nil
local poses,pI={"Sau","Trên","Dưới"},1

local function New(c,p,par)
    local i=Instance.new(c)
    for k,v in pairs(p) do i[k]=v end
    i.Parent=par
    return i
end

local gui=New("ScreenGui",{Name="LoopV12",ResetOnSpawn=F,IgnoreGuiInset=T,Parent=PG})
local M=New("Frame",{Size=UDim2.new(0,240,0,260),Position=UDim2.new(.5,-120,.5,-130),BackgroundColor3=Color3.fromRGB(20,22,28),BorderSizePixel=0,Active=T,Parent=gui})
New("UICorner",{CornerRadius=UDim.new(0,4)},M)

local TB=New("Frame",{Size=UDim2.new(1,0,0,20),BackgroundColor3=Color3.fromRGB(30,35,45),BorderSizePixel=0,Active=T,Parent=M})
New("UICorner",{CornerRadius=UDim.new(0,4)},TB)
New("TextLabel",{Size=UDim2.new(1,-8,1,0),Position=UDim2.new(0,8,0,0),BackgroundTransparency=1,Text="LOOP V15",TextColor3=Color3.fromRGB(100,200,255),Font=Enum.Font.GothamBold,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left,Parent=TB})

local function Drag(o,h)
    local dr,st,ps
    h.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr,st,ps=T,i.Position,o.Position end end)
    UIS.InputChanged:Connect(function(i)if dr and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local x=i.Position-st o.Position=UDim2.new(ps.X.Scale,ps.X.Offset+x.X,ps.Y.Scale,ps.Y.Offset+x.Y)end end)
    UIS.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=F end end)
end
Drag(M,TB)

local function Btn(t,x,y,w,h,bg)
    local b=New("TextButton",{Size=UDim2.new(0,w,0,h),Position=UDim2.new(0,x,0,y),BackgroundColor3=bg or RED,TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=7,Text=t,BorderSizePixel=0,Parent=M})
    New("UICorner",{CornerRadius=UDim.new(0,3)},b)
    return b
end
local function Box(t,x,y,w,h)
    local b=New("TextBox",{Size=UDim2.new(0,w,0,h),Position=UDim2.new(0,x,0,y),BackgroundColor3=Color3.fromRGB(40,45,55),TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=7,Text=tostring(t),BorderSizePixel=0,Parent=M})
    New("UICorner",{CornerRadius=UDim.new(0,3)},b)
    return b
end
local function Lbl(t,x,y,w)
    return New("TextLabel",{Size=UDim2.new(0,w,0,10),Position=UDim2.new(0,x,0,y),BackgroundTransparency=1,Text=t,TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=6,TextXAlignment=Enum.TextXAlignment.Left,Parent=M})
end

local bRst,bLev,bNoc,bFog=Btn("RESET",6,24,50,18),Btn("LEAVE",60,24,50,18),Btn("NOCLIP",114,24,60,18),Btn("NO FOG",178,24,56,18)

local SL=New("ScrollingFrame",{Size=UDim2.new(0,100,0,66),Position=UDim2.new(0,6,0,46),BackgroundColor3=Color3.fromRGB(30,35,45),BorderSizePixel=0,ScrollBarThickness=2,Parent=M})
New("UICorner",{CornerRadius=UDim.new(0,3)},SL)
New("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder},SL)

Lbl("Spd:",112,46,20) Lbl("Jmp:",112,64,20) Lbl("Kc:",112,82,20)
local bSpd,bJmp,bDst=Box(sp,134,46,26,14),Box(jp,134,64,26,14),Box(d,134,82,26,14)
local btnSpd,btnJmp=Btn("SET",164,46,26,14,Color3.fromRGB(45,85,135)),Btn("SET",164,64,26,14,Color3.fromRGB(45,85,135))

Lbl("Né:",6,118,14) Lbl("Hồi:",56,118,16) Lbl("Cao:",108,118,18) Lbl("Xoay:",164,118,20)
local bxHpT,bxHpR,bxAh,bxOS=Box(hpT,20,118,30,14),Box(hpR,72,118,30,14),Box(ahH,126,118,30,14),Box(oS,186,118,48,14)

local bAH,bFH,bO=Btn("NÉ ÍT MÁU: TẮT",6,136,70,20),Btn("TP CAO: TẮT",78,136,70,20),Btn("XOAY: TẮT",150,136,84,20)

local grp=New("Frame",{Size=UDim2.new(1,-12,0,60),Position=UDim2.new(0,6,0,160),BackgroundTransparency=1,Parent=M})
New("UIGridLayout",{CellSize=UDim2.new(0,70,0,28),CellPadding=UDim2.new(0,6,0,4),SortOrder=Enum.SortOrder.LayoutOrder},grp)

local function GridBtn(t,ord)
    local b=New("TextButton",{LayoutOrder=ord,BackgroundColor3=RED,TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=6,TextWrapped=T,Text=t,BorderSizePixel=0,Parent=grp})
    New("UICorner",{CornerRadius=UDim.new(0,3)},b)
    return b
end
local bLoop,bSpec,bRnd,bLow,bEsp,bPose=GridBtn("LOOP: TẮT",1),GridBtn("SPEC: TẮT",2),GridBtn("RANDOM: TẮT",3),GridBtn("ÍT MÁU: TẮT",4),GridBtn("ESP: TẮT",5),GridBtn("TƯ THẾ: SAU",6)

Lbl("Stud:",6,228,24) Lbl("Giây:",66,228,24)
local bxVS,bxVD=Box(vS,32,228,30,14),Box(vD,90,228,26,14)
local bVoid=Btn("VOID TP: TẮT",120,228,114,14)

local tg=New("TextButton",{Size=UDim2.new(0,64,0,24),Position=UDim2.new(0.02,0,0.15,0),BackgroundColor3=Color3.fromRGB(35,40,50),TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=8,Text="Ẩn Menu",BorderSizePixel=0,Parent=gui})
New("UICorner",{CornerRadius=UDim.new(0,3)},tg)
tg.MouseButton1Click:Connect(function()M.Visible=not M.Visible tg.Text=M.Visible and "Ẩn Menu" or "Hiện Menu"end)
Drag(tg,tg)

local function Upd()
    for _,v in ipairs(SL:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
    local i=0
    for _,p in ipairs(P:GetPlayers()) do
        if p~=LP then
            i=i+1
            local b=New("TextButton",{Size=UDim2.new(1,-4,0,16),BackgroundColor3=tP==p and Color3.fromRGB(60,90,170) or Color3.fromRGB(45,50,60),TextColor3=Color3.new(1,1,1),Font=Enum.Font.Gotham,TextSize=6,Text=p.Name,TextTruncate=Enum.TextTruncate.AtEnd,BorderSizePixel=0,Parent=SL})
            New("UICorner",{CornerRadius=UDim.new(0,3)},b)
            b.MouseButton1Click:Connect(function()tP=p Upd() end)
        end
    end
    SL.CanvasSize=UDim2.new(0,0,0,i*18)
end
Upd()
task.spawn(function()while task.wait(3)do pcall(Upd)end end)

btnSpd.MouseButton1Click:Connect(function()local v=tonumber(bSpd.Text)if v and v>0 then sp=v end end)
btnJmp.MouseButton1Click:Connect(function()local v=tonumber(bJmp.Text)if v and v>0 then jp=v end end)
bDst.FocusLost:Connect(function()local v=tonumber(bDst.Text)if v and v>0 then d=v else bDst.Text=d end end)
bxHpT.FocusLost:Connect(function()local v=tonumber(bxHpT.Text)if v and v>=1 and v<=100 then hpT=v hpR=math.max(hpR,hpT+2)bxHpR.Text=hpR end bxHpT.Text=hpT end)
bxHpR.FocusLost:Connect(function()local v=tonumber(bxHpR.Text)if v and v>=hpT then hpR=v end bxHpR.Text=hpR end)
bxAh.FocusLost:Connect(function()local v=tonumber(bxAh.Text)if v and v>0 then ahH=v else bxAh.Text=ahH end end)
bxOS.FocusLost:Connect(function()local v=tonumber(bxOS.Text)if v and v>0 then oS=v else bxOS.Text=oS end end)
bxVS.FocusLost:Connect(function()local v=tonumber(bxVS.Text)if v and v>=50 then vS=v else bxVS.Text=vS end end)
bxVD.FocusLost:Connect(function()local v=tonumber(bxVD.Text)if v and v>=0.5 then vD=v else bxVD.Text=vD end end)

bRst.MouseButton1Click:Connect(function()pcall(function()local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")if h then h.Health=0 end end)end)
bLev.MouseButton1Click:Connect(function()pcall(function()game:Shutdown()end)end)

bFog.MouseButton1Click:Connect(function()
    S.Fog=not S.Fog bFog.Text,bFog.BackgroundColor3=S.Fog and "NO FOG: BẬT" or "NO FOG",S.Fog and GREEN or RED
    pcall(function()
        if S.Fog then
            if not fc then
                fc={Lgt.FogEnd,Lgt.FogStart,Lgt.Brightness,Lgt.GlobalShadows,{}}
                for _,a in ipairs(Lgt:GetChildren())do if a:IsA("Atmosphere")then table.insert(fc[5],{a,a.Density,a.Haze})end end
            end
            Lgt.FogEnd,Lgt.FogStart,Lgt.Brightness,Lgt.GlobalShadows=1e5,1e5,2,F
            for _,a in ipairs(Lgt:GetChildren())do if a:IsA("Atmosphere")then a.Density,a.Haze=0,0 end end
        elseif fc then
            Lgt.FogEnd,Lgt.FogStart,Lgt.Brightness,Lgt.GlobalShadows=fc[1],fc[2],fc[3],fc[4]
            for _,t in ipairs(fc[5])do if t[1].Parent then t[1].Density,t[1].Haze=t[2],t[3]end end
        end
    end)
end)

bNoc.MouseButton1Click:Connect(function()
    S.N=not S.N bNoc.BackgroundColor3=S.N and GREEN or RED
    pcall(function()
        local c=LP.Character if not c then return end
        if S.N then
            for _,p in ipairs(c:GetDescendants())do if p:IsA("BasePart")then if nc[p]==nil then nc[p]=p.CanCollide end p.CanCollide=F end end
        else
            for _,p in ipairs(c:GetDescendants())do if p:IsA("BasePart")then p.CanCollide=nc[p]~=nil and nc[p] or p.Name~="HumanoidRootPart end end
            table.clear(nc)
        end
    end)
end)
RS.Stepped:Connect(function()if S.N then pcall(function()local c=LP.Character if c then for _,p in ipairs(c:GetDescendants())do if p:IsA("BasePart")then if nc[p]==nil then nc[p]=p.CanCollide end p.CanCollide=F end end end end)end end)

local function StopV()
    S.V=F pcall(function()local mr=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")if mr then mr.Anchored=F if vCF then mr.CFrame=vCF mr.AssemblyLinearVelocity=Vector3.zero end end end)
    bVoid.Text,bVoid.BackgroundColor3="VOID TP: TẮT",RED vPos,vCF=nil,nil
end
bVoid.MouseButton1Click:Connect(function()
    if S.V then StopV() return end
    local mr=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not mr then return end
    vCF=mr.CFrame local fd=mr.CFrame.LookVector fd=Vector3.new(fd.X,0,fd.Z)
    if fd.Magnitude<0.05 then fd=Vector3.new(0,0,-1)else fd=fd.Unit end
    vPos=mr.Position+fd*vS+Vector3.new(0,25,0) vC=os.clock()+vD S.V=T
    bVoid.Text,bVoid.BackgroundColor3="VOID TP: BẬT",GREEN
    mr.Anchored,mr.CFrame,mr.AssemblyLinearVelocity=T,CFrame.lookAt(vPos,vPos+fd),Vector3.zero
end)

local function Rst()
    bLoop.Text,bLoop.BackgroundColor3="LOOP: TẮT",RED
    bRnd.Text,bRnd.BackgroundColor3="RANDOM: TẮT",RED
    bLow.Text,bLow.BackgroundColor3="ÍT MÁU: TẮT",RED
end
bLoop.MouseButton1Click:Connect(function()S.L,S.R,S.H=not S.L,F,F Rst()if S.L then bLoop.Text,bLoop.BackgroundColor3="LOOP: BẬT",GREEN end end)
bRnd.MouseButton1Click:Connect(function()S.R,S.L,S.H=not S.R,F,F Rst()if S.R then bRnd.Text,bRnd.BackgroundColor3,tP="RANDOM: BẬT",GREEN,nil end end)
bLow.MouseButton1Click:Connect(function()S.H,S.L,S.R=not S.H,F,F Rst()if S.H then bLow.Text,bLow.BackgroundColor3,tP="ÍT MÁU: BẬT",GREEN,nil end end)
bAH.MouseButton1Click:Connect(function()S.AH=not S.AH if not S.AH then S.Ev=F end bAH.Text=S.AH and "NÉ ÍT MÁU: BẬT" or "NÉ ÍT MÁU: TẮT" bAH.BackgroundColor3=S.AH and GREEN or RED end)
bFH.MouseButton1Click:Connect(function()S.FH=not S.FH bFH.Text=S.FH and "TP CAO: BẬT" or "TP CAO: TẮT" bFH.BackgroundColor3=S.FH and GREEN or RED end)
bO.MouseButton1Click:Connect(function()S.O=not S.O bO.Text=S.O and "XOAY: BẬT" or "XOAY: TẮT" bO.BackgroundColor3=S.O and GREEN or RED end)
bSpec.MouseButton1Click:Connect(function()S.S=not S.S bSpec.Text,bSpec.BackgroundColor3=S.S and "SPEC: BẬT" or "SPEC: TẮT",S.S and GREEN or RED if not S.S then pcall(function()local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")if h then Cam.CameraSubject=h end end)end end)
bEsp.MouseButton1Click:Connect(function()S.E=not S.E bEsp.Text,bEsp.BackgroundColor3=S.E and "ESP: BẬT" or "ESP: TẮT",S.E and GREEN or RED if not S.E then for p,t in pairs(esp)do pcall(function()t[1]:Destroy()t[2]:Destroy()end)esp[p]=nil end end end)
bPose.MouseButton1Click:Connect(function()pI=(pI%#poses)+1 bPose.Text="TƯ THẾ:\n"..string.upper(poses[pI])end)

task.spawn(function()
    while task.wait(0.1)do
        if S.E then
            pcall(function()
                local mh=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                for _,p in ipairs(P:GetPlayers())do
                    if p~=LP and p.Character then
                        local th=p.Character:FindFirstChild("HumanoidRootPart")
                        if th then
                            if not esp[p]then
                                local h=New("Highlight",{Adornee=p.Character,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillColor=Color3.new(1,1,1),FillTransparency=0.7,OutlineColor=Color3.new(1,1,1),OutlineTransparency=0.2,Parent=gui})
                                local b=New("BillboardGui",{Adornee=p.Character:FindFirstChild("Head")or th,AlwaysOnTop=T,Size=UDim2.new(0,96,0,24),StudsOffset=Vector3.new(0,2,0),Parent=gui})
                                local tx=New("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextScaled=T,Text=p.Name,Parent=b})
                                esp[p]={h,b,tx}
                            end
                        end
                    end
                end
                for p,t in pairs(esp)do if not p.Character or not p.Character:FindFirstChild("HumanoidRootPart")then pcall(function()t[1]:Destroy()t[2]:Destroy()end)esp[p]=nil end end
            end)
        end
    end
end)

local function HP(p)
    if p and p.Character then local h,hr=p.Character:FindFirstChildOfClass("Humanoid"),p.Character:FindFirstChild("HumanoidRootPart") if h and h.Health>0 and hr and hr.Position.Y>-20 then return h.Health end end
    return 9999
end
local function Tgt(mR)
    if tP and tP.Character then local tr,th=tP.Character:FindFirstChild("HumanoidRootPart"),tP.Character:FindFirstChildOfClass("Humanoid") if tr and th and th.Health>0 and tr.Position.Y>-20 then return tr end end
    if not mR then return end
    local bR,bD=nil,9999
    for _,p in ipairs(P:GetPlayers())do if p~=LP and p.Character then local r,h=p.Character:FindFirstChild("HumanoidRootPart"),p.Character:FindFirstChildOfClass("Humanoid") if r and h and h.Health>0 and r.Position.Y>-20 then local x=(r.Position-mR.Position).Magnitude if x<bD then bD,bR=x,r end end end end
    return bR
end
local function LCF(tr,dist,pose,orb,ang)
    if orb then local y=(pose=="Trên"and math.max(3,dist*.7))or(pose=="Dưới"and -math.max(3,dist*.7))or 0 return CFrame.lookAt(tr.Position+Vector3.new(math.cos(ang)*dist,y,math.sin(ang)*dist),tr.Position) end
    if pose=="Trên"then return CFrame.lookAt(tr.Position+Vector3.new(0,dist,0),tr.Position)elseif pose=="Dưới"then return CFrame.lookAt(tr.Position-Vector3.new(0,dist,0),tr.Position)else return tr.CFrame*CFrame.new(0,0,dist)end
end

RS.Heartbeat:Connect(function(dt)
    pcall(function()
        local mc=LP.Character local mh,mr=mc and mc:FindFirstChildOfClass("Humanoid"),mc and mc:FindFirstChild("HumanoidRootPart")
        if mh then mh.WalkSpeed,mh.UseJumpPower,mh.JumpPower=sp,T,jp end
        if S.V and mr and mh and mh.Health>0 then local rem=vC-os.clock() if rem<=0 then StopV() return end bVoid.Text=string.format("VOID: %.1fs",rem) if vPos then mr.Anchored,mr.CFrame,mr.AssemblyLinearVelocity=T,CFrame.new(vPos),Vector3.zero end return end
        if S.O then oA=(oA+dt*oS)%(math.pi*2)end
        if S.R and HP(tP)==9999 then local av={}for _,p in ipairs(P:GetPlayers())do if p~=LP and HP(p)~=9999 then table.insert(av,p)end end if #av>0 then tP=av[math.random(1,#av)]Upd()end
        elseif S.H then local lH,lP=HP(tP),nil for _,p in ipairs(P:GetPlayers())do if p~=LP then local h=HP(p)if h<lH then lH,lP=h,p end end end if lP then tP=lP Upd()end end
        if S.S and tP and tP.Character then local th=tP.Character:FindFirstChildOfClass("Humanoid")if th and th.Health>0 then Cam.CameraSubject=th end end
        if S.FH and mr and mh and mh.Health>0 then local tr=Tgt(mr)if tr then mr.CFrame,mr.AssemblyLinearVelocity=CFrame.lookAt(tr.Position+Vector3.new(0,ahH,0),tr.Position),Vector3.zero end return end
        if S.AH and mr and mh and mh.Health>0 then
            local th,rec=(hpT/100)*math.max(100,mh.MaxHealth),(hpR/100)*math.max(100,mh.MaxHealth)
            if mh.Health<=th then S.Ev=T elseif S.Ev and mh.Health>=rec then S.Ev=F end
            if S.Ev then local tr=Tgt(mr)if tr then mr.CFrame,mr.AssemblyLinearVelocity=CFrame.lookAt(tr.Position+Vector3.new(0,ahH,0),tr.Position),Vector3.zero end return end
        else S.Ev=F end
        if(S.L or S.R or S.H)and tP and tP.Character then
            local tr,th=tP.Character:FindFirstChild("HumanoidRootPart"),tP.Character:FindFirstChildOfClass("Humanoid")
            if tr and th and th.Health>0 and tr.Position.Y>-20 and mr and mh and mh.Health>0 then mr.CFrame=LCF(tr,d,poses[pI],S.O,oA) mr.AssemblyLinearVelocity=Vector3.zero end
        end
    end)
end)
