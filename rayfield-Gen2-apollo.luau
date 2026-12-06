-- Apollo V2 bundle of Rayfield Gen2.
-- Copyright (c) 2026 Corridon Capital.
-- Distributed under Mozilla Public License 2.0.
-- Full license text: RAYFIELD-LICENSE.
-- Generated from src; rebuild with make apollo-bundle.
local a local aa,ab,ac,ad,ae,af,ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h={function()local b,c,d=a(1)local e return(function(
...)local f,g,h,i,j,k=d(c.utility.variables),d(c.utility.image),d(c.utility.locale),d(c.utility.constants),d(c.utility.
heartbeat),d(c.types)export type Theme=k.Theme export type Translator=k.Translator export type Translations=k.
Translations export type WindowConfiguration=k.WindowConfiguration export type WindowProps=k.WindowProps export type
TabProps=k.TabProps export type TagProps=k.TagProps export type SectionProps=k.SectionProps export type GroupProps=k.
GroupProps export type ButtonProps=k.ButtonProps export type ToggleProps=k.ToggleProps export type SliderProps=k.
SliderProps export type DropdownProps=k.DropdownProps export type InputProps=k.InputProps export type KeybindProps=k.
KeybindProps export type ColorPickerProps=k.ColorPickerProps export type StatProps=k.StatProps export type ProgressProps
=k.ProgressProps export type ConsoleProps=k.ConsoleProps export type TextProps=k.TextProps export type DividerProps=k.
DividerProps export type NotifyProps=k.NotifyProps export type ToastProps=k.ToastProps export type PopupBox=k.PopupBox
export type PopupOption=k.PopupOption export type PopupProps=k.PopupProps export type Moveable=k.Moveable export type
Lockable=k.Lockable export type Window=k.Window export type Tab=k.Tab export type Group=k.Group export type Button=k.
Button export type Toggle=k.Toggle export type Slider=k.Slider export type Dropdown=k.Dropdown export type Input=k.Input
export type Keybind=k.Keybind export type ColorPicker=k.ColorPicker export type Stat=k.Stat export type Progress=k.
Progress export type Console=k.Console export type Section=k.Section export type TabSection=k.TabSection export type
Text=k.Text export type Divider=k.Divider export type Tag=k.Tag export type Popup=k.Popup export type Rayfield=k.
Rayfield type WindowModule={new:(k.WindowProps)->k.Window}local l={}::Rayfield(l::any).ApolloV2=d(c.apollo)local 
function m()local n=Instance.new'ScreenGui'n.Name=f.httpService:GenerateGUID(false)n.ClipToDeviceSafeArea=false n.
DisplayOrder=i.displayOrder.banner n.IgnoreGuiInset=true n.ResetOnSpawn=false n.Enabled=true n.SafeAreaCompatibility=
Enum.SafeAreaCompatibility.None n.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets n.ZIndexBehavior=Enum.ZIndexBehavior.
Sibling n.Parent=f.guiContainer local o=Instance.new'ImageLabel'o.Name='Banner'o.AnchorPoint=Vector2.new(0.5,0.5)o.
BackgroundColor3=Color3.fromRGB(255,255,255)o.BackgroundTransparency=1 o.BorderColor3=Color3.fromRGB(0,0,0)o.
BorderSizePixel=0 g.assign(o,'Image',i.icons.banner)o.Position=UDim2.fromScale(0.5,0.5)o.Size=UDim2.fromOffset(262,60)o.
Parent=n return n end function l.CreateWindow(n,o:k.WindowProps):k.Window local p:k.Window?,q:(()->())?if f.secureMode
then g.preload(function(r)if r<=0 then return end local function s()if not p or p.unloaded then return end p:Notify{
title=h.resolve'Secure mode',content=if r==1 then h.resolve"An asset couldn't be cached and won't appear."else h.resolve
"Some assets couldn't be cached and won't appear."}end if p then s()else q=s end end)end local r,s,t=m(),pcall(function(
)return(d(c.components.window)::WindowModule).new(o)end)if not s then r:Destroy()error(t,0)end local u=t::k.Window p=u
local v=if typeof(o)=='table'then o.heartbeat or(o::any).Heartbeat else nil if v~=nil then j.start(v,function()local w=(
u::any).screenGui return not u.unloaded and(w==nil or w.Parent~=nil)end)end if q then task.spawn(q)q=nil end if f.
secureMode then task.spawn(function()local w,x=f.fontManager:loadFont(i.fontAsset,Enum.FontWeight.Medium),f.fontManager:
loadFont(i.fontAsset,Enum.FontWeight.SemiBold)if not u.unloaded and w and x and w~=f.fallbackFont and x~=f.fallbackFont
then u:ChangeTheme{Font=w,TitleFont=x}end end)end task.spawn(function()task.wait(0.5)r:Destroy()task.wait(0.5)if not u.
unloaded then u:Show()end end)return u end return l end)()end,function()local b,c,d=a(2)local e return(function(...)
local f={}f.__index=f local function g(h,...)if type(h)~='table'then return nil end for i=1,select('#',...)do local j=h[
select(i,...)]if j~=nil then return j end end return nil end local function h(i,j)if type(i)=='table'then return i,g(i,
'Id','Flag')end return j or{},g(i and{Id=i},'Id')end local function i(j,k)local l,m={name=g(j,'name','Name','Text')or
tostring(k or'Option'),description=g(j,'description','Description','Tooltip'),icon=g(j,'icon','Icon'),forgetState=g(j,
'forgetState','ForgetState')},g(j,'flag','Flag','Id')or k if m~=nil then l.flag=tostring(m)end return l end local 
function j(k)if type(k)~='table'then return k end if type(k.Set)=='function'and type(k.SetValue)~='function'then
function k.SetValue(l,m,n)return l:Set(m,n)end end if type(k.Lock)=='function'and type(k.SetDisabled)~='function'then
function k.SetDisabled(l,m)if m then l:Lock'Disabled'else l:Unlock()end return l end end return k end local function k(l
,m,n)local o,p=l['Create'..m]if type(o)=='function'then p=o(l,n)elseif type(l._add)=='function'then p=l:_add(string.
lower(m),n)else error('Rayfield Gen2 does not expose Create'..m..' on this container',2)end return j(p)end local 
function l(m,n,o,p,q)local r,s=h(o,p)local t=i(r,s)for u,v in pairs(q(r,s)or{})do t[u]=v end return k(m,n,t)end local 
function m(n)if n._apolloV2Decorated then return n end n._apolloV2Decorated=true function n.AddGroupbox(o,p)local q=
type(p)=='table'and g(p,'name','Name','Text')or p o:CreateSection{name=tostring(q or'Options')}return o end local 
function o(p,q)local r,s=type(q)=='table'and g(q,'name','Name','Text')or q,p._apolloGroupboxRow if not s then s=p:
CreateGroup{direction='row'}p._apolloGroupboxRow=s end local t=m(s:CreateGroup{direction='column'})t:CreateSection{name=
tostring(r or'Options')}return t end function n.AddLeftGroupbox(p,q)return o(p,q)end function n.AddRightGroupbox(p,q)
return o(p,q)end function n.AddLabel(p,q,r)local s=type(q)=='table'and table.clone(q)or table.clone(r or{})if type(q)~=
'table'then s.text=tostring(q or'')end s.text=s.text or s.Text or''s.name=s.name or s.Name return k(p,'Text',s)end n.
AddText=n.AddLabel function n.AddDivider(p,q)if type(q)=='string'then q={text=q}end q=q or{}return k(p,'Divider',{text=
g(q,'text','Text'),spacing=q.Spacing,line=q.Line})end function n.AddButton(p,q,r)return l(p,'Button',q,r,function(s)
return{callback=g(s,'callback','Callback','Func')}end)end function n.AddToggle(p,q,r)return l(p,'Toggle',q,r,function(s)
return{value=g(s,'value','Value','Default')==true,callback=g(s,'callback','Callback','Func')}end)end n.AddCheckbox=n.
AddToggle function n.AddSlider(p,q,r)return l(p,'Slider',q,r,function(s)return{range={g(s,'Min','min')or 0,g(s,'Max',
'max')or 100},increment=g(s,'increment','Increment','Step')or 1,value=g(s,'value','Value','Default')or g(s,'Min','min')
or 0,suffix=g(s,'suffix','Suffix'),callback=g(s,'callback','Callback','Func')}end)end local function p(q,r,s,t,u)local v
=l(q,r,s,t,function(v)local w=g(v,'value','Value','Default')return{options=g(v,'options','Options','Values')or{},value=w
,multiSelect=u or g(v,'multiSelect','MultiSelect','Multi')==true,placeholder=g(v,'placeholder','Placeholder','Text'),
callback=g(v,'callback','Callback','Func')}end)return v end function n.AddDropdown(q,r,s)return p(q,'Dropdown',r,s,false
)end function n.AddSearchDropdown(q,r,s)return p(q,'Dropdown',r,s,false)end function n.AddMultiDropdown(q,r,s)return p(q
,'Dropdown',r,s,true)end function n.AddDisabledDropdown(q,r,s)local t=p(q,'Dropdown',r,s,false)if t and t.Lock then t:
Lock'Disabled'end return t end function n.AddInput(q,r,s)return l(q,'Input',r,s,function(t)return{value=tostring(g(t,
'value','Value','Default')or''),placeholder=g(t,'placeholder','Placeholder'),numeric=g(t,'numeric','Numeric'),
clearOnFocus=g(t,'clearOnFocus','ClearOnFocus'),callback=g(t,'callback','Callback','Func')}end)end function n.
AddKeyPicker(q,r,s)return l(q,'Keybind',r,s,function(t)return{value=g(t,'value','Value','Default'),hold=g(t,'hold',
'Hold'),callback=g(t,'callback','Callback','OnKey')}end)end function n.AddColorPicker(q,r,s)return l(q,'ColorPicker',r,s
,function(t)return{color=g(t,'color','Color','Default'),alpha=g(t,'alpha','Alpha','Transparency'),callback=g(t,
'callback','Callback','Func')}end)end n.AddColorPickerAlpha=n.AddColorPicker function n.AddTabbox(q,r)local s,t=type(r)
=='table'and g(r,'Side','side')or nil,q:CreateGroup{direction='row'}local u={Tabs={},Row=t,Side=s}function u.AddTab(v,w)
local x=m(v.Row:CreateGroup{direction='column'})x:CreateSection{name=tostring(w or'Options')}table.insert(v.Tabs,x)
return x end return u end function n.AddSubTab(q,r,s,t)local u=q._apolloWindow if not u then error(
'AddSubTab requires a tab created by an Apollo V2 window',2)end if not q._apolloSubtabHeader then q._apolloSubtabSection
=u:CreateSection{name=tostring(q.name or'Subtabs')}q._apolloSubtabSection._apolloParentTabName=q.name q.
_apolloSubtabHeader=true end local v=u:AddTab{name=tostring(r or'Subtab'),icon=s}v._apolloSubTabParent=q.name v.
_apolloDescription=t if type(u._apolloFilterTabNames)=='function'and u.tabSearchInput.Text~=''then u.
_apolloFilterTabNames(u.tabSearchInput.Text)end return v end return n end local function n(o)if o.tabSearchInput or not
o.sidebar or not o.tabList or type(o.Create)~='function'then return false end local p=o.layout or{}local q,r,s=p.
rowInset or 15,p.railPadding or 12,36 local t=r+s+8 o.tabSearch=o:Create('Frame',{Name='ApolloTabSearch',Position=UDim2.
new(0,q,0,r),Size=UDim2.new(1,-q*2,0,s),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,
BorderSizePixel=0,ZIndex=2,Parent=o.sidebar})o:Create('UICorner',{CornerRadius=UDim.new(0,11),Parent=o.tabSearch})o:
Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=0.9,Thickness=1,Parent=o.tabSearch})o:Create(
'TextLabel',{Name='SearchGlyph',Text='\u{2315}',TextSize=20,Position=UDim2.fromOffset(8,0),Size=UDim2.fromOffset(24,s),
BackgroundTransparency=1,ZIndex=3,Parent=o.tabSearch},{TextColor3='ContentColor',FontFace='Font'})o.tabSearchInput=o:
Create('TextBox',{Name='SearchInput',Text='',PlaceholderText='Search',Position=UDim2.fromOffset(34,0),Size=UDim2.new(1,-
66,1,0),BackgroundTransparency=1,ClearTextOnFocus=false,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=3,
Parent=o.tabSearch},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})o.tabSearchClear=o:
Create('TextButton',{Name='ClearSearch',Text='\u{d7}',TextSize=18,Position=UDim2.new(1,-30,0,0),Size=UDim2.fromOffset(28
,s),BackgroundTransparency=1,Visible=false,ZIndex=4,Parent=o.tabSearch},{TextColor3='ContentColor',FontFace='Font'})
local u=o.tabSearch:FindFirstChild'SearchGlyph'o.tabSearchEmpty=o:Create('TextLabel',{Name='NoMatchingTabs',Text=
'No matching tabs',Position=UDim2.new(0,q,0,t+24),Size=UDim2.new(1,-q*2,0,22),BackgroundTransparency=1,TextSize=13,
TextXAlignment=Enum.TextXAlignment.Center,Visible=false,ZIndex=2,Parent=o.sidebar},{TextColor3='ContentColor',FontFace=
'Font'})local v=o.tabList:FindFirstChildOfClass'UIPadding'local w=v and v.PaddingTop.Offset or 0 if v then v.PaddingTop=
UDim.new(0,w+t)end o._apolloReflowTabSearch=function(x)local y=x or(o.size and o.size.X.Offset)or(p.railWidth or 219)
local z=y<(p.railCollapseBelow or 589)if z then o.tabSearch.Position=UDim2.new(0,math.max(0,(y-40)/2),0,r)o.tabSearch.
Size=UDim2.fromOffset(40,s)o.tabSearchInput.Visible=false o.tabSearchClear.Visible=false u.Position=UDim2.new(0.5,-12,0,
0)else o.tabSearch.Position=UDim2.new(0,q,0,r)o.tabSearch.Size=UDim2.new(1,-q*2,0,s)o.tabSearchInput.Visible=true o.
tabSearchClear.Visible=o.tabSearchInput.Text~=''u.Position=UDim2.fromOffset(8,0)end end o._apolloReflowTabSearch()o.
_apolloFilterTabNames=function(x)x=string.lower(x or'')local y,z=0,{}for A,B in o.tabs do if B.neglectSelector or not B.
topbarItem then continue end local C,D,E=string.lower(tostring(B.name or'')),string.lower(tostring(B._apolloSubTabParent
or'')),string.lower(tostring(B._apolloDescription or''))local F=x==''or(D~=''and string.find(D,x,1,true)~=nil)or string.
find(C,x,1,true)~=nil or string.find(E,x,1,true)~=nil B.topbarItem.Visible=F and not o.hidden and not o.minimised if F
and D~=''then z[D]=true end if F then y+=1 end end for A,B in o.tabSections do if B.main then local C=string.lower(
tostring(B._apolloParentTabName or B.name or''))local D=x==''or string.find(C,x,1,true)~=nil or z[C]B.main.Visible=D and
not o.hidden and not o.minimised end end o.tabSearchEmpty.Visible=x~=''and y==0 end o:Connect(o.tabSearchInput:
GetPropertyChangedSignal'Text',function()local x=o.tabSearchInput.Text o.tabSearchClear.Visible=x~=''o.
_apolloFilterTabNames(x)end)o:Connect(o.tabSearchClear.MouseButton1Click,function()o.tabSearchInput.Text=''o.
tabSearchInput:CaptureFocus()end)return true end local o={WindowColor=ColorSequence.new(Color3.fromRGB(10,10,12),Color3.
fromRGB(35,12,16)),ElementGradient=ColorSequence.new(Color3.fromRGB(19,20,23),Color3.fromRGB(25,26,29)),ElementStroke=
Color3.fromRGB(45,45,50),TabBackground=ColorSequence.new(Color3.fromRGB(42,25,28),Color3.fromRGB(25,20,22)),TabStroke=
ColorSequence.new(Color3.fromRGB(95,48,54),Color3.fromRGB(52,38,41)),SliderProgress=ColorSequence.new(Color3.fromRGB(238
,62,72),Color3.fromRGB(190,42,54)),AccentColor=Color3.fromRGB(235,64,72),AccentStroke=Color3.fromRGB(255,106,112),
DropdownHighlight=Color3.fromRGB(235,64,72)}f.Themes={Default='Default',Crimson=o}function f.new(p)if p==nil and typeof(
c)=='Instance'then local q,r=pcall(function()local q=c.Parent local r=if q and q:IsA'ModuleScript'then q else q and q:
FindFirstChild'init'return r and d(r)or nil end)if q then p=r end end if type(p)~='table'or type(p.CreateWindow)~=
'function'then error('ApolloV2.new expects the Rayfield Gen2 library table',2)end return setmetatable({Rayfield=p,
Windows={}},f)end function f.CreateWindow(p,q)if type(q)=='string'then q={Name=q}end q=q or{}local r=q.theme or q.Theme
or'Default'if type(r)=='string'then r=f.Themes[r]or r end local s=typeof(q.Size)=='UDim2'and q.Size or nil s=s or(
typeof(q.size)=='UDim2'and q.size or nil)local t,u=tonumber(q.Width or q.width)or(s and s.X.Offset)or 620,tonumber(q.
Height or q.height)or(s and s.Y.Offset)or 480 local v=p.Rayfield:CreateWindow{name=q.name or q.Name or'Oblivion',
subtitle=q.subtitle or q.Subtitle or'Apollo V2',theme=r,icon=q.icon or q.Icon or'moon-star',showName=q.showName or q.
ShowName or'Oblivion',showIcon=q.showIcon or q.ShowIcon or'moon-star',profile=q.profile or q.Profile or'Apollo V2',
sidebarLayout=true,sidebarActions=q.sidebarActions or q.SidebarActions,size=UDim2.fromOffset(t,u),configuration=q.
configuration or q.Configuration}if type(v.SetSize)=='function'then v:SetSize(t,u)end local w=v.CreateTab function v.
CreateTab(x,y,z)if type(y)~='table'then y={name=tostring(y),icon=z}end local A=w(x,y)A._apolloWindow=x A.
_apolloDescription=g(y,'description','Description')if type(x._apolloFilterTabNames)=='function'and x.tabSearchInput.Text
~=''then x._apolloFilterTabNames(x.tabSearchInput.Text)end return m(A)end function v.AddTab(x,y,z)if type(y)=='table'
then return x:CreateTab(y)end return x:CreateTab{name=tostring(y or'Tab'),icon=z}end function v.AddSection(x,y,z)local A
=type(y)=='table'and y or{name=tostring(y or'Section'),icon=z}return x:CreateSection(A)end function v.Toggle(x,y)if y==
nil then y=x.hidden end if y then x:Show()else x:Hide()end return y end v._apolloDialogs={}function v.AddDialog(x,y,z)if
type(y)=='table'and z==nil then z=y y=g(z,'Id','Name','Title')end if type(z)~='table'then z={Title=tostring(z or'Dialog'
)}end local A=tostring(y or g(z,'Id','Name','Title')or'Dialog')local B=x._apolloDialogs[A]if B then B:Destroy()end local
C=workspace.CurrentCamera local D=C and C.ViewportSize or Vector2.new(1280,720)local E,F,G,H=math.min(420,math.max(280,D
.X-32)),x.theme and x.theme.AccentColor or Color3.fromRGB(235,64,72),Color3.fromRGB(14,15,18),x:Create('Frame',{Name=
'ApolloDialog_'..A,Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.42,Visible=
false,ZIndex=50,Parent=x.screenGui})local I,J=x:Create('TextButton',{Text='',AutoButtonColor=false,Size=UDim2.fromScale(
1,1),BackgroundTransparency=1,ZIndex=50,Parent=H}),x:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.
fromScale(0.5,0.5),Size=UDim2.fromOffset(E,196),BackgroundColor3=G,BorderSizePixel=0,ZIndex=51,Parent=H})x:Create(
'UICorner',{CornerRadius=UDim.new(0,14),Parent=J})x:Create('UIStroke',{Color=Color3.fromRGB(55,58,64),Transparency=0.3,
Thickness=1,Parent=J})local K,L=x:Create('TextLabel',{Text=tostring(g(z,'Title','Name')or A),TextSize=17,Font=Enum.Font.
BuilderSansBold,TextColor3=Color3.fromRGB(241,242,245),Position=UDim2.fromOffset(18,17),Size=UDim2.new(1,-36,0,25),
BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=52,Parent=J}),x:Create('TextLabel',{Text=
tostring(g(z,'Content','Description','Message')or''),TextSize=13,Font=Enum.Font.BuilderSans,TextColor3=Color3.fromRGB(
158,161,168),Position=UDim2.fromOffset(18,52),Size=UDim2.new(1,-36,0,72),BackgroundTransparency=1,TextWrapped=true,
TextYAlignment=Enum.TextYAlignment.Top,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=52,Parent=J})local function M(N,O,
P,Q)local R=x:Create('TextButton',{Name=N,Text=O,TextSize=12,Font=Enum.Font.BuilderSansBold,TextColor3=Color3.fromRGB(
245,246,248),Position=UDim2.new(P,0,1,-54),Size=UDim2.new(0.46,-6,0,38),BackgroundColor3=Q,BorderSizePixel=0,
AutoButtonColor=true,ZIndex=52,Parent=J})x:Create('UICorner',{CornerRadius=UDim.new(0,9),Parent=R})return R end local N,
O,P,Q=M('Cancel',tostring(z.CancelText or'Close'),0.04,Color3.fromRGB(31,33,37)),M('Confirm',tostring(z.ConfirmText or
'Okay'),0.52,F),{Id=A,Instance=H,FooterButtons={},Connections={}},x local function R(S,T)table.insert(P.Connections,x:
Connect(S,T))end local function S(T,U)if type(T)~='function'then return end local V,W=pcall(T,P,U)if not V then warn(
'Apollo V2 dialog callback failed: '..tostring(W))end end local function T()local U={}for V,W in pairs(P.FooterButtons)
do table.insert(U,{Id=V,Button=W})end table.sort(U,function(V,W)return V.Button.LayoutOrder<W.Button.LayoutOrder end)
local V=#U>0 J.Size=UDim2.fromOffset(E,V and 250 or 196)N.Position=UDim2.new(0.04,0,1,V and-82 or-54)O.Position=UDim2.
new(0.52,0,1,V and-82 or-54)local W=18 for X,Y in ipairs(U)do local Z=Y.Button Z.AnchorPoint=Vector2.new(1,1)Z.Position=
UDim2.new(1,-W,1,-10)W+=Z.Size.X.Offset+8 end end function P.Show(U)if H.Parent then H.Visible=true end return U end
function P.Hide(U)H.Visible=false return U end function P.Dismiss(U,V)U:Hide()S(z.OnDismiss,V)return U end function P.
SetTitle(U,V)K.Text=tostring(V or'')return U end function P.SetDescription(U,V)L.Text=tostring(V or'')return U end
function P.SetButtonDisabled(U,V,W)local X=if V=='Cancel'then N elseif V=='Confirm'then O else U.FooterButtons[V]if X
then X.Active=not W X.AutoButtonColor=not W X.TextTransparency=if W then 0.5 else 0 end return U end function P.
AddFooterButton(U,V,W)W=W or{}local X=M(tostring(V),tostring(W.Text or V),0.52,W.Color or Color3.fromRGB(31,33,37))X.
Size=UDim2.fromOffset(W.Width or 100,34)local Y=0 for Z in pairs(U.FooterButtons)do Y+=1 end X.LayoutOrder=W.Order or(Y+
1)U.FooterButtons[V]=X T()R(X.Activated,function()S(W.Func or W.Callback,V)if W.Dismiss~=false then U:Dismiss(V)end end)
return X end function P.RemoveFooterButton(U,V)local W=U.FooterButtons[V]if W then U.FooterButtons[V]=nil Q:
DestroySubtree(W)T()end return U end function P.SetButtonOrder(U,V,W)local X=U.FooterButtons[V]if X then X.LayoutOrder=W
T()end return U end function P.Destroy(U)for V,W in U.Connections do if W.Connected then Q:Disconnect(W)end end table.
clear(U.Connections)Q:DestroySubtree(H)if Q._apolloDialogs[A]==U then Q._apolloDialogs[A]=nil end end R(I.Activated,
function()if z.OutsideClickDismiss~=false then P:Dismiss'Outside'end end)R(N.Activated,function()S(z.OnCancel,'Cancel')
if z.AutoDismiss~=false then P:Dismiss'Cancel'end end)R(O.Activated,function()S(z.OnConfirm,'Confirm')if z.AutoDismiss~=
false then P:Dismiss'Confirm'end end)local U=game:GetService'UserInputService'R(U.InputBegan,function(V,W)if H.Visible
and not W and V.KeyCode==Enum.KeyCode.Escape and z.EscapeDismiss~=false then P:Dismiss'Escape'end end)for V,W in ipairs(
z.FooterButtons or{})do local X=W.Id or W.Name or W.Text or'Action'P:AddFooterButton(X,W)end x._apolloDialogs[A]=P
return P end v.CreateDialog=v.AddDialog v.AddDialogue=v.AddDialog function v.SetChatResponder(x,y)assert(y==nil or type(
y)=='function','SetChatResponder expects a function')x._apolloChatResponder=y return x end function v.
SetChatConfigProvider(x,y)assert(y==nil or type(y)=='table','SetChatConfigProvider expects a provider table')x.
_apolloChatConfigProvider=y return x end local x=q.ChatResponder or q.chatResponder if x~=nil then v:SetChatResponder(x)
end local y=q.ChatConfigProvider or q.chatConfigProvider if y~=nil then v:SetChatConfigProvider(y)end v.Destroy=v.Unload
v.SetTheme=v.ChangeTheme v._apolloV2=true local z=n(v)if z then local A=v._applyRailWidth if type(A)=='function'then
function v._applyRailWidth(B,...)local C=A(B,...)if B._apolloReflowTabSearch then B._apolloReflowTabSearch()end return C
end end end local A=v.Show function v.Show(B,...)local C=A(B,...)task.delay(0.25,function()if not B.unloaded and B.
_apolloFilterTabNames and B.tabSearchInput then B._apolloFilterTabNames(B.tabSearchInput.Text)end end)return C end
function v.SetWidth(B,C)C=tonumber(C)assert(C,'SetWidth expects a number')local D=B._preferredSize and B._preferredSize.
Y or B.size.Y.Offset if type(B.SetSize)=='function'then B:SetSize(C,D)else B.size=UDim2.fromOffset(C,D)B.main.Size=B.
size if type(B._applyRailWidth)=='function'then B:_applyRailWidth()end end return B end table.insert(p.Windows,v)return
v end return f end)()end,[4]=function()local b,c,d=a(4)local e return(function(...)local f={}f.__index=f f.__type=
'Action'local g=c.Parent.Parent.utility local h,i,j=d(g.variables),d(g.log),d(g.HapticEngine)function f.new(k,l)l=if
typeof(l)=='table'then l else{}local m=setmetatable({window=assert(k,'Missing argument #1 (Window expected)'),name=l.
name or l.Name or'Action',icon=assert(l.icon or l.Icon,'Missing argument (Icon expected)'),callback=assert(l.callback or
l.Callback,'Missing argument (Function expected)'),linkedTab=l.linkedTab or l.LinkedTab},f)m.action=m.window:Create(
'Frame',{Name=m.name,BorderSizePixel=0,LayoutOrder=-(l.order or 0),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1
,Parent=m.window.actionContainer})m.iconLabel=m.window:Create('ImageLabel',{Image=m.icon,Size=UDim2.fromOffset(20,20),
BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1,
ImageTransparency=1,Parent=m.action},{ImageColor3='ActionColor'})m.interact=m.window:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Position=UDim2.fromScale(0.5,0.5),AnchorPoint=
Vector2.new(0.5,0.5),TextTransparency=1,Parent=m.action})local function n()if not m.window:_settled()then return end if
m.linkedTab and m.window.selectedTab==m.linkedTab then return end if m.isLit and m:isLit()then return end h.tweenService
:Create(m.iconLabel,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=0.6}):Play()
end m.window:Connect(m.interact.MouseButton1Click,function()j.click()task.spawn(function()local o,p=pcall(m.callback)if
not o then i.warn(`Rayfield encountered an error, with the callback for a {m.__type} component named '{m.name}':`)i.
print(p)end n()end)end)m.window:Connect(m.interact.MouseEnter,function()if not m.window:_interactive()then return end h.
tweenService:Create(m.iconLabel,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=
0.2}):Play()end)m.window:Connect(m.interact.MouseLeave,n)return m end return f end)()end,[5]=function()local b,c,d=a(5)
local e return(function(...)local f={}f.__index=f f.__type='Button'local g=c.Parent.Parent.utility local h,i,j,k,l,m=d(g
.variables),d(g.functions),d(g.moveable),d(g.lockable),d(g.locale),d(g.HapticEngine)function f.new(n,o)o=if typeof(o)==
'table'then o else{}local p=setmetatable({tab=assert(n,'Missing argument #1 (Tab expected)'),window=n.window,name=o.name
or o.Name or'Button',icon=o.icon or o.Icon,description=o.description or o.Description,compact=n.compact or false,
callback=o.callback or o.Callback or function()end},f)if p.compact then p:_buildCompact()else p:_buildFull()end if p.
description and not p.compact then p.descriptor=d(c.Parent.descriptor).new(p.tab,{description=p.description})end return
p end function f._runCallback(n)n.window:_siaUsed(n,'press')n.window:_runGuarded(n,n.callback)end function f._buildFull(
n)n.main=n.window:Create('Frame',{Size=UDim2.new(1,-20,0,43),BorderSizePixel=0,Name=n.name,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,Parent=n.tab.tabPage},{BackgroundTransparency='ElementTransparency'})n.
stroke=n.window:StyleElementBody(n.main)n.hoverOverlay=n.window:CreateHoverOverlay(n.main)n.container=n.window:Create(
'Frame',{BorderSizePixel=0,Parent=n.main,Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.
new(0,0.5),BackgroundTransparency=1})n.containerLayout=n.window:Create('UIListLayout',{Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,Parent=n.container})if n.icon then n.iconLabel=n.window:Create('ImageLabel',{Image=n.icon,Size=
UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=n.container},{ImageColor3=
'ContentColor'})end n.title=n.window:Create('TextLabel',{Text=l.t(n.name),Size=UDim2.fromOffset(250,16),BorderSizePixel=
0,BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=n.container},{TextColor3='ContentColor',FontFace='Font'})n.
interact=n.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Position=
UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),TextTransparency=1,Parent=n.main})n.window:_wireElementHover(n
)n.window:ConnectFor(n,n.interact.MouseButton1Click,function()m.click()h.tweenService:Create(n.stroke,TweenInfo.new(0.25
,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()h.tweenService:Create(n.main,TweenInfo.new(0.6
,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-26,0,43)}):Play()n:_runCallback()task.wait(
0.11)h.tweenService:Create(n.main,TweenInfo.new(0.25,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.
new(1,-20,0,43)}):Play()h.tweenService:Create(n.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.
Out),{Transparency=n.window.theme.ElementStrokeTransparency}):Play()end)end function f._buildCompact(n)local o=n.window
n.main,n.stroke,n.interact=o:_buildCompactRow(n.tab,n.name)n.hoverOverlay=n.interact o:Create('UIPadding',{PaddingLeft=
UDim.new(0,16),PaddingRight=UDim.new(0,16),Parent=n.interact})o:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=
UDim.new(0,6),Parent=n.interact})if n.icon then n.iconLabel=o:Create('ImageLabel',{Image=n.icon,Size=UDim2.fromOffset(16
,16),BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ImageTransparency=1,Parent=n.interact},{ImageColor3=
'ContentColor'})end n.title=o:Create('TextLabel',{Text=l.t(n.name),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.
AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,TextTransparency=1,Parent=n.interact},{TextColor3='ContentColor',
FontFace='Font'})o:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=n.title})n.window:_wireElementHover(n)n.
window:ConnectFor(n,n.interact.MouseButton1Click,function()m.click()h.tweenService:Create(n.stroke,TweenInfo.new(0.25,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()n:_runCallback()task.wait(0.11)h.tweenService:
Create(n.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=n.window.theme.
ElementStrokeTransparency}):Play()end)end function f._setShown(n,o,p)if o then n.window:_revealCommon(n,p)else n.window:
_hideCommon(n,p)end end function f._minWidth(n)local o=32 if n.icon then o+=22 end o+=i.textWidth(n.window.theme.Font,16
,l.resolve(n.name))return o end j(f)k(f)return f end)()end,[6]=function()local b,c,d=a(6)local e return(function(...)
local f=c.Parent.Parent.utility local g,h,i,j,k,l,m=d(f.variables),d(f.filesystem),d(f.constants),d(f.locale),d(f.
HapticEngine),{},5 function l.buildCollapsedFace(n)local o=n.showIconOnly n.collapsedIcon=n:Create('ImageLabel',{Name=
'CollapsedIcon',AnchorPoint=if o then Vector2.new(0.5,0.5)else Vector2.new(0,0.5),Position=if o then UDim2.fromScale(0.5
,0.5)else UDim2.new(0,16,0.5,0),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Image=n.showIcon,ZIndex=i.zIndex.
restoreContent,ImageTransparency=1,Parent=n.main},{ImageColor3='TitlingColor'})n:Create('UICorner',{Parent=n.
collapsedIcon},{CornerRadius='PillCornerRadius'})local p=n:Create('Frame',{Name='CollapsedText',Visible=not o,
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,50,0.5,0),Size=UDim2.new(1,-60,0,32),BackgroundTransparency=1,ZIndex
=i.zIndex.restoreContent,Parent=n.main})n:Create('UIListLayout',{Padding=UDim.new(0,1),VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=p})n.collapsedTitle=n:Create('TextLabel',{Name=
'Title',Text=n.showName,Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,FontFace=g.brandFont(Enum.FontWeight.Medium),
RichText=true,TextSize=16,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=i.zIndex.
restoreContent,TextTransparency=1,Parent=p},{TextColor3='TitlingColor'})n.collapsedSubtitle=n:Create('TextLabel',{Name=
'Subtitle',Text=j.t'Tap to show',Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,FontFace=g.brandFont(Enum.FontWeight.
Medium),TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=2,ZIndex=i.zIndex.restoreContent,
TextTransparency=1,Parent=p},{TextColor3='TitlingColor'})n.collapsedInteract=n:Create('TextButton',{Name=
'CollapsedInteract',BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,Visible=false,ZIndex=i
.zIndex.restoreInteract,Parent=n.main})l.bindCollapsedDrag(n)end function l.bindCollapsedDrag(n)local o,p,q,r,s=g.
userInputService,false,false,Vector2.zero,Vector2.zero local function t()if n.screenGui and n.screenGui.IgnoreGuiInset
then return g.guiService:GetGuiInset()end return Vector2.zero end n:Connect(n.collapsedInteract.InputBegan,function(u,v)
if v or not n.hidden or n.animating then return end local w=u.UserInputType.Name if w~='MouseButton1'and w~='Touch'then
return end p,q=true,false s=o:GetMouseLocation()r=n.main.AbsolutePosition+n.main.AbsoluteSize*n.main.AnchorPoint-s end)n
:Connect(o.InputEnded,function(u)local v=u.UserInputType.Name if v~='MouseButton1'and v~='Touch'then return end if not p
then return end p=false if q then n._collapsedPosition=n.main.Position return end k.click()n:ToggleHide()end)n:Connect(o
.WindowFocusReleased,function()p=false end)n:Connect(g.runService.RenderStepped,function()if not p then return end if
not n.hidden or n.animating then p=false return end local u=o:GetMouseLocation()if not q and(u-s).Magnitude<m then
return end q=true local v=u+r+t()n.main.Position=UDim2.fromOffset(v.X,v.Y)end)end function l.isNewUser()local n=g.
localPlayer if not n then return false end if typeof(h.isfile)~='function'or typeof(h.writefile)~='function'then return
true end local o,p,q=g.fileSystemManager:getPath'lastuser.txt',tostring(n.UserId),true pcall(function()if h.isfile(o)
then q=h.readfile(o)~=p end end)pcall(function()h.writefile(o,p)end)return q end function l.setCollapsedShown(n,o,p)
local q={[n.collapsedIcon]={ImageTransparency=if o then 0 else 1}}if not n.showIconOnly then q[n.collapsedTitle]={
TextTransparency=if o then 0 else 1}q[n.collapsedSubtitle]={TextTransparency=if o then 0.5 else 1}end for r,s in q do if
p then g.tweenService:Create(r,p,s):Play()else for t,u in s do r[t]=u end end end end return l end)()end,[7]=function()
local b,c,d=a(7)local e return(function(...)local f={}f.__index=f f.__type='ColorPicker'local g=c.Parent.Parent.utility
local h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,y,z=d(g.variables),d(g.functions),d(g.moveable),d(g.lockable),d(g.constants),d(g
.locale),d(g.HapticEngine),ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),ColorSequenceKeypoint.
new(0.17,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.new(0.33,Color3.fromRGB(0,255,0)),ColorSequenceKeypoint.new(
0.5,Color3.fromRGB(0,255,255)),ColorSequenceKeypoint.new(0.67,Color3.fromRGB(0,0,255)),ColorSequenceKeypoint.new(0.83,
Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,0,0))},41,52,Vector2.new(150,120),184,10,214,
10,240,62,8,400 local A,B,C,D,E,F,G,H={wide={height=190,previewPos=UDim2.new(1,-20,0,q+39),previewSize=UDim2.new(1,-(w+
20),0,78),hexPos=UDim2.new(0,w,0,q+90),hexSize=UDim2.new(1,-(w+20+x+y),0,30),alphaFieldPos=UDim2.new(1,-(20+x),0,q+90),
alphaFieldSize=UDim2.new(0,x,0,30)},narrow={height=296,previewPos=UDim2.new(1,-20,0,q+r.Y+40),previewSize=UDim2.new(1,-
40,0,56),hexPos=UDim2.new(0,20,0,q+r.Y+78),hexSize=UDim2.new(1,-(40+x+y),0,30),alphaFieldPos=UDim2.new(1,-(20+x),0,q+r.Y
+78),alphaFieldSize=UDim2.new(0,x,0,30)}},UDim2.new(1,-16,0,p/2),UDim2.fromOffset(40,22),TweenInfo.new(0.5,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.12,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)local function I(J)return math.
clamp(J,0,1)end local function J(K)return math.clamp(math.round(K),0,255)end local K={black=Color3.fromRGB(0,0,0),white=
Color3.fromRGB(255,255,255),red=Color3.fromRGB(255,0,0),green=Color3.fromRGB(0,255,0),blue=Color3.fromRGB(0,0,255),
yellow=Color3.fromRGB(255,255,0),cyan=Color3.fromRGB(0,255,255),magenta=Color3.fromRGB(255,0,255),orange=Color3.fromRGB(
255,165,0),purple=Color3.fromRGB(128,0,128),pink=Color3.fromRGB(255,105,180),brown=Color3.fromRGB(139,69,19),gray=Color3
.fromRGB(128,128,128),grey=Color3.fromRGB(128,128,128)}local function L(M,N,O)if N<=0 then return Color3.new(O,O,O)end
local function P(Q,R,S)S=S%1 if S<0.16666666666666666 then return Q+(R-Q)*6*S elseif S<0.5 then return R elseif S<
0.6666666666666666 then return Q+(R-Q)*(0.6666666666666666-S)*6 end return Q end local Q=if O<0.5 then O*(1+N)else O+N-O
*N local R=2*O-Q return Color3.new(P(R,Q,M+0.3333333333333333),P(R,Q,M),P(R,Q,M-0.3333333333333333))end local function M
(N)local O={}for P in N:gmatch'[%d%.]+'do table.insert(O,tonumber(P))end return O end local function N(O)if typeof(O)~=
'string'then return nil end local P=(O:lower():match'^%s*(.-)%s*$')or''if P==''then return nil end if K[P]then return K[
P]end local Q,R=P:match'^(%a+)',M(P)if(Q=='hsv'or Q=='hsb')and#R>=3 then local S,T,U=(R[1]%360)/360,if R[2]>1 then R[2]/
100 else R[2],if R[3]>1 then R[3]/100 else R[3]return Color3.fromHSV(S,I(T),I(U))end if Q=='hsl'and#R>=3 then local S,T,
U=(R[1]%360)/360,if R[2]>1 then R[2]/100 else R[2],if R[3]>1 then R[3]/100 else R[3]return L(S,I(T),I(U))end if(Q=='rgb'
or Q=='rgba')and#R>=3 then return Color3.fromRGB(J(R[1]),J(R[2]),J(R[3]))end local S=P:match'^#?(%x%x%x%x%x%x)$'or P:
match'^#?(%x%x%x)$'or P:match'^0x(%x%x%x%x%x%x)$'if S then local T,U=pcall(Color3.fromHex,S)if T then return U end end
if#R>=3 and not Q then if R[1]<=1 and R[2]<=1 and R[3]<=1 then return Color3.new(I(R[1]),I(R[2]),I(R[3]))end return
Color3.fromRGB(J(R[1]),J(R[2]),J(R[3]))end return nil end local function O(P,Q)if typeof(P)=='Color3'then return P end
if typeof(P)=='string'then return N(P)or Q end return Q end function f.new(P,Q)Q=if typeof(Q)=='table'then Q else{}local
R=setmetatable({tab=assert(P,'Missing argument #1 (Tab expected)'),window=P.window,name=Q.name or Q.Name or
'Color Picker',icon=Q.icon or Q.Icon,description=Q.description or Q.Description,forgetState=Q.forgetState or Q.
ForgetState or P.forgetState,callback=Q.callback or Q.Callback or function()end,_isOpen=false},f)R.value=O(Q.color or Q.
Color or Q.value or Q.Value or Q.default,Color3.fromRGB(255,255,255))R.hue,R.sat,R.val=R.value:ToHSV()local S=Q.alpha or
Q.Alpha R.alpha=if type(S)=='number'then I(S)else 1 R.flag=Q.flag or Q.Flag or(not R.forgetState and i.
deriveFlagFromName(R.name)or nil)R.window:_registerControl(R)R.main=R.window:Create('Frame',{Size=UDim2.new(1,-20,0,p),
BorderSizePixel=0,Name=R.name,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=R.tab.tabPage
},{BackgroundTransparency='ElementTransparency'})R.stroke=R.window:StyleElementBody(R.main)R.hoverOverlay=R.window:
CreateHoverOverlay(R.main)R:_buildHeader()R:_buildPicker()R.window:ConnectFor(R,R.interact.MouseButton1Click,function()n
.click()if R._isOpen then R:_close()else R:_open()end end)R.window:ConnectFor(R,R.main.MouseEnter,function()if R._isOpen
or not R.window:_interactive()then return end local T=R.window.theme h.tweenService:Create(R.stroke,E,{Transparency=T.
ElementStrokeHoverTransparency,Color=T.ElementStrokeHover}):Play()h.tweenService:Create(R.title,E,{TextColor3=T.
ElementTextHoverColor}):Play()h.tweenService:Create(R.hoverOverlay,E,{BackgroundTransparency=0.97}):Play()end)R.window:
ConnectFor(R,R.main.MouseLeave,function()local T=R.window.theme h.tweenService:Create(R.stroke,E,{Transparency=T.
ElementStrokeTransparency,Color=T.ElementStroke}):Play()h.tweenService:Create(R.title,E,{TextColor3=T.ContentColor}):
Play()h.tweenService:Create(R.hoverOverlay,E,{BackgroundTransparency=1}):Play()end)if R.description then R.descriptor=d(
c.Parent.descriptor).new(R.tab,{description=R.description})end R:_applyPickerVisibility(false,false)R:
_setControlsVisible(false)R.window:ConnectFor(R,R.main:GetPropertyChangedSignal'AbsoluteSize',function()if R.window.
animating or(R.window.hidden and R.window.hasShownOnce)then return end R:_applyLayout()end)R:_applyLayout()R:_render
'instant'return R end function f._buildHeader(P)P.container=P.window:Create('Frame',{Size=UDim2.new(0,170,0,16),Position
=UDim2.new(0,20,0,p/2),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=P.main}
)P.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=
Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=P.container})if P.icon then P.iconLabel=P.
window:Create('ImageLabel',{Image=P.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=
5,ImageTransparency=1,Parent=P.container},{ImageColor3='ContentColor'})end P.title=P.window:Create('TextLabel',{Text=m.
t(P.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=P.container},{
TextColor3='ContentColor',FontFace='Font'})P.preview=P.window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=B,
Size=C,BackgroundColor3=P.value,BorderSizePixel=0,ZIndex=3,BackgroundTransparency=1,Parent=P.main})P.window:Create(
'UICorner',{CornerRadius=UDim.new(0,8),Parent=P.preview})P.previewShadow=P.window:CreateGlow(P.preview,P.value,20,1)P.
invisibleGroup=P.window:Create('Frame',{Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.
new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=P.preview})P.window:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Center,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=P.invisibleGroup})P.
invisibleIcon=P.window:Create('ImageLabel',{Image=l.icons.colorpicker,Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,ImageTransparency=1,Parent=P.invisibleGroup},{ImageColor3=
'ContentColor'})P.invisibleText=P.window:Create('TextLabel',{Text=m.t'Invisible',Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=P.invisibleGroup},{TextColor3='ContentColor',FontFace='Font'})P.interact=P.window:Create(
'TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,p),Position=UDim2.fromScale(0,0),BorderSizePixel=0,Text='',
TextTransparency=1,AutoButtonColor=false,ZIndex=10,Parent=P.main})end function f._buildMap(P)P.map=P.window:Create(
'Frame',{Position=UDim2.fromOffset(20,q),Size=UDim2.fromOffset(r.X,r.Y),BackgroundColor3=Color3.fromHSV(P.hue,1,1),
BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=P.main})P.window:Create('UICorner',{CornerRadius=UDim.new(0,8
),Parent=P.map})P.mapStroke=P.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=P.map})P
.satOverlay=P.window:Create('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=3,BackgroundTransparency=1,Parent=P.map})P.window:Create('UICorner',{CornerRadius=UDim.new(0,8)
,Parent=P.satOverlay})P.window:Create('UIGradient',{Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1)},Parent=P.satOverlay})P.valOverlay=P.window:Create('Frame',{Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,ZIndex=4,BackgroundTransparency=1,Parent=P.map})P.window:
Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=P.valOverlay})P.window:Create('UIGradient',{Rotation=90,
Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)},Parent=P.valOverlay})
end function f._buildPicker(P)P:_buildMap()P.satCursor=P.window:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=
UDim2.fromOffset(12,12),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=6,BackgroundTransparency=1
,Parent=P.map})P.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=P.satCursor})P.satCursorStroke=P.window:
Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Thickness=2,Transparency=1,Parent=P.satCursor})P.mapInteract=P.
window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,
AutoButtonColor=false,ZIndex=7,Parent=P.map})P.hueBar=P.window:Create('Frame',{Position=UDim2.fromOffset(s,q),Size=UDim2
.fromOffset(t,r.Y),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,
Parent=P.main})P.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=P.hueBar})P.window:Create('UIGradient',{
Color=o,Rotation=90,Parent=P.hueBar})P.hueHandle=P.window:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=
UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(t+8,8),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=
4,BackgroundTransparency=1,Parent=P.hueBar})P.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=P.hueHandle})P
.hueHandleStroke=P.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Thickness=2,Transparency=1,Parent=P.
hueHandle})P.hueInteract=P.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,16,1,8),Position=UDim2.
fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=6,Parent=P.
hueBar})P.alphaBar=P.window:Create('Frame',{Position=UDim2.fromOffset(u,q),Size=UDim2.fromOffset(v,r.Y),BackgroundColor3
=P.value,BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=P.main})P.window:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=P.alphaBar})P.alphaGradient=P.window:Create('UIGradient',{Rotation=90,Transparency=NumberSequence.
new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)},Parent=P.alphaBar})P.alphaHandle=P.window:Create(
'Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(v+8,8),BackgroundColor3=
Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=4,BackgroundTransparency=1,Parent=P.alphaBar})P.window:Create(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=P.alphaHandle})P.alphaHandleStroke=P.window:Create('UIStroke',{Color=
Color3.fromRGB(255,255,255),Thickness=2,Transparency=1,Parent=P.alphaHandle})P.alphaInteract=P.window:Create(
'TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,16,1,8),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.
new(0.5,0.5),Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=6,Parent=P.alphaBar})P.hexBox=P.window:Create(
'Frame',{Position=UDim2.new(0,w,0,q+90),Size=UDim2.new(1,-(w+20),0,30),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=P.main})P.window:Create('UICorner',{CornerRadius=UDim.new(0,8
),Parent=P.hexBox})P.hexBoxStroke=P.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=P.
hexBox})P.hexInput=P.window:Create('TextBox',{Text='#'..P.value:ToHex():upper(),PlaceholderText=m.t'Smart Input',Size=
UDim2.new(1,-14,1,0),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,
BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,ZIndex=3,TextTransparency
=1,Parent=P.hexBox},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})P.alphaBox=P.window
:Create('Frame',{Position=UDim2.new(0,w,0,q+90),Size=UDim2.fromOffset(x,30),BackgroundColor3=Color3.fromRGB(255,255,255)
,BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=P.main})P.window:Create('UICorner',{CornerRadius=UDim.new(0,
8),Parent=P.alphaBox})P.alphaBoxStroke=P.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,
Parent=P.alphaBox})P.alphaInput=P.window:Create('TextBox',{Text=tostring(math.round(P.alpha*100))..'%',PlaceholderText=
'100%',Size=UDim2.new(1,-10,1,0),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,
ZIndex=3,TextTransparency=1,Parent=P.alphaBox},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3=
'PlaceholderColor'})P.window:ConnectFor(P,P.mapInteract.InputBegan,function(Q)if Q.UserInputType==Enum.UserInputType.
MouseButton1 or Q.UserInputType==Enum.UserInputType.Touch then P:_beginDrag('sat',Q.UserInputType==Enum.UserInputType.
MouseButton1)end end)P.window:ConnectFor(P,P.hueInteract.InputBegan,function(Q)if Q.UserInputType==Enum.UserInputType.
MouseButton1 or Q.UserInputType==Enum.UserInputType.Touch then P:_beginDrag('hue',Q.UserInputType==Enum.UserInputType.
MouseButton1)end end)P.window:ConnectFor(P,P.alphaInteract.InputBegan,function(Q)if Q.UserInputType==Enum.UserInputType.
MouseButton1 or Q.UserInputType==Enum.UserInputType.Touch then P:_beginDrag('alpha',Q.UserInputType==Enum.UserInputType.
MouseButton1)end end)P.window:ConnectFor(P,h.userInputService.InputEnded,function(Q)if(Q.UserInputType==Enum.
UserInputType.MouseButton1 or Q.UserInputType==Enum.UserInputType.Touch)and P._drag then P:_endDrag()end end)P.window:
ConnectFor(P,P.hexInput.FocusLost,function()local Q=N(P.hexInput.Text)if Q then P:Set(Q)else P.hexInput.Text='#'..P.
value:ToHex():upper()end end)P.window:ConnectFor(P,P.alphaInput.FocusLost,function()local Q=tonumber((P.alphaInput.Text:
gsub('[^%d%.]','')))if Q then P:SetAlpha(I(Q/100))else P.alphaInput.Text=tostring(math.round(P.alpha*100))..'%'end end)
end function f._beginDrag(P,Q,R)if not P._isOpen then return end P._drag=Q P._dragIsMouse=R P:_setHeld(Q)P:_pump()if P.
_dragConnection then P._dragConnection:Disconnect()P._dragConnection=nil end P._dragConnection=h.runService.
RenderStepped:Connect(function()local S=P._dragIsMouse and not h.userInputService:IsMouseButtonPressed(Enum.
UserInputType.MouseButton1)if P.window.unloaded or not P._drag or S then if S then P:_endDrag()return end if P.
_dragConnection then P._dragConnection:Disconnect()P._dragConnection=nil end return end P:_pump()end)end function f.
_endDrag(P)P._drag=nil P:_setHeld(nil)if P._dragConnection then P._dragConnection:Disconnect()P._dragConnection=nil end
P.window:_siaUsed(P,'set')P.window:_persist(P)end function f._setHeld(P,Q)local R,S,T=if Q=='sat'then UDim2.fromOffset(
16,16)else UDim2.fromOffset(12,12),if Q=='hue'then UDim2.fromOffset(t+12,10)else UDim2.fromOffset(t+8,8),if Q=='alpha'
then UDim2.fromOffset(v+12,10)else UDim2.fromOffset(v+8,8)h.tweenService:Create(P.satCursor,H,{Size=R}):Play()h.
tweenService:Create(P.hueHandle,H,{Size=S}):Play()h.tweenService:Create(P.alphaHandle,H,{Size=T}):Play()end function f.
_mouseLocation(P)local Q,R=h.userInputService:GetMouseLocation(),P.window.screenGui if R and R.IgnoreGuiInset then
return Q-h.guiService:GetGuiInset()end return Q end function f._pump(P)local Q,R,S,T=P.hue,P.sat,P.val,P.alpha if P.
_drag=='sat'then local U=P.map.AbsoluteSize if U.X<=0 or U.Y<=0 then return end local V=P:_mouseLocation()P.sat=I((V.X-P
.map.AbsolutePosition.X)/U.X)P.val=1-I((V.Y-P.map.AbsolutePosition.Y)/U.Y)elseif P._drag=='hue'then local U=P.hueBar.
AbsoluteSize.Y if U<=0 then return end local V=P:_mouseLocation()P.hue=I((V.Y-P.hueBar.AbsolutePosition.Y)/U)elseif P.
_drag=='alpha'then local U=P.alphaBar.AbsoluteSize.Y if U<=0 then return end local V=P:_mouseLocation()P.alpha=1-I((V.Y-
P.alphaBar.AbsolutePosition.Y)/U)else return end if P.hue==Q and P.sat==R and P.val==S and P.alpha==T then return end P.
value=Color3.fromHSV(P.hue,P.sat,P.val)P:_render'drag'P:_fireCallback()end function f._render(P,Q)local R,S,T,U,V,W=
Color3.fromHSV(P.hue,1,1),UDim2.new(P.sat,0,1-P.val,0),UDim2.new(0.5,0,P.hue,0),UDim2.new(0.5,0,1-P.alpha,0),1-P.alpha,1
-0.4*P.alpha if Q=='instant'then P.map.BackgroundColor3=R P.satCursor.Position,P.satCursor.BackgroundColor3=S,P.value P.
hueHandle.Position,P.hueHandle.BackgroundColor3=T,R P.alphaBar.BackgroundColor3=P.value P.alphaHandle.Position,P.
alphaHandle.BackgroundColor3=U,P.value P.preview.BackgroundColor3=P.value P.previewShadow.Color=P.value if not P.window.
hidden then P.preview.BackgroundTransparency=V P.previewShadow.Transparency=W end else local X=if Q=='drag'then G else F
h.tweenService:Create(P.map,X,{BackgroundColor3=R}):Play()h.tweenService:Create(P.satCursor,X,{Position=S,
BackgroundColor3=P.value}):Play()h.tweenService:Create(P.hueHandle,X,{Position=T,BackgroundColor3=R}):Play()h.
tweenService:Create(P.alphaHandle,X,{Position=U,BackgroundColor3=P.value}):Play()h.tweenService:Create(P.alphaBar,F,{
BackgroundColor3=P.value}):Play()local Y,Z={BackgroundColor3=P.value},{Color=P.value}if not P.window.hidden then Y.
BackgroundTransparency=V Z.Transparency=W end h.tweenService:Create(P.preview,F,Y):Play()h.tweenService:Create(P.
previewShadow,F,Z):Play()end if not P.hexInput:IsFocused()then P.hexInput.Text='#'..P.value:ToHex():upper()end if not P.
alphaInput:IsFocused()then P.alphaInput.Text=tostring(math.round(P.alpha*100))..'%'end P:_renderInvisible(Q~='instant')
end function f._renderInvisible(P,Q)local R=0 if P._isOpen and not P.window.hidden then R=I((0.12-P.alpha)/0.12)end
local S=1-R if Q then h.tweenService:Create(P.invisibleIcon,E,{ImageTransparency=S}):Play()h.tweenService:Create(P.
invisibleText,E,{TextTransparency=S}):Play()else P.invisibleIcon.ImageTransparency=S P.invisibleText.TextTransparency=S
end end function f._fireCallback(P)P.window:_runGuarded(P,P.callback,P.value,P.alpha)end function f._open(P)if P._isOpen
then return end P._isOpen=true P:_setControlsVisible(true)if P._outsideClickConn then P.window:Disconnect(P.
_outsideClickConn)end P._outsideClickConn=P.window:Connect(h.userInputService.InputBegan,function(Q)if Q.UserInputType~=
Enum.UserInputType.MouseButton1 and Q.UserInputType~=Enum.UserInputType.Touch then return end local R,S,T=Q.Position,P.
main.AbsolutePosition,P.main.AbsoluteSize if R.X<S.X or R.X>S.X+T.X or R.Y<S.Y or R.Y>S.Y+T.Y then P:_close()end end)h.
tweenService:Create(P.main,D,{Size=UDim2.new(1,-20,0,P._openHeight)}):Play()h.tweenService:Create(P.preview,D,{Position=
P._previewOpenPos,Size=P._previewOpenSize}):Play()P:_applyPickerVisibility(true,true)P:_renderInvisible(true)end
function f._close(P)if not P._isOpen then return end P._isOpen=false if P._outsideClickConn then P.window:Disconnect(P.
_outsideClickConn)P._outsideClickConn=nil end if P._drag then P:_endDrag()end if P.hexInput:IsFocused()then P.hexInput:
ReleaseFocus()end if P.alphaInput:IsFocused()then P.alphaInput:ReleaseFocus()end P:_applyPickerVisibility(false,true)P:
_renderInvisible(true)h.tweenService:Create(P.preview,D,{Position=B,Size=C}):Play()h.tweenService:Create(P.main,D,{Size=
UDim2.new(1,-20,0,p)}):Play()task.delay(E.Time,function()if not P._isOpen then P:_setControlsVisible(false)end end)end
function f._applyPickerVisibility(P,Q,R)local S={[P.map]={BackgroundTransparency=if Q then 0 else 1},[P.satOverlay]={
BackgroundTransparency=if Q then 0 else 1},[P.valOverlay]={BackgroundTransparency=if Q then 0 else 1},[P.mapStroke]={
Transparency=if Q then 0.9 else 1},[P.satCursor]={BackgroundTransparency=if Q then 0 else 1},[P.satCursorStroke]={
Transparency=if Q then 0 else 1},[P.hueBar]={BackgroundTransparency=if Q then 0 else 1},[P.hueHandle]={
BackgroundTransparency=if Q then 0 else 1},[P.hueHandleStroke]={Transparency=if Q then 0 else 1},[P.alphaBar]={
BackgroundTransparency=if Q then 0 else 1},[P.alphaHandle]={BackgroundTransparency=if Q then 0 else 1},[P.
alphaHandleStroke]={Transparency=if Q then 0 else 1},[P.hexBox]={BackgroundTransparency=if Q then 0.9 else 1},[P.
hexBoxStroke]={Transparency=if Q then 0.85 else 1},[P.hexInput]={TextTransparency=if Q then 0.4 else 1},[P.alphaBox]={
BackgroundTransparency=if Q then 0.9 else 1},[P.alphaBoxStroke]={Transparency=if Q then 0.85 else 1},[P.alphaInput]={
TextTransparency=if Q then 0.4 else 1}}for T,U in S do if R then h.tweenService:Create(T,E,U):Play()else for V,W in U do
T[V]=W end end end end function f._setControlsVisible(P,Q)for R,S in{P.map,P.hueBar,P.alphaBar,P.hexBox,P.alphaBox}do S.
Visible=Q end end function f._applyLayout(P)local Q=P.main.AbsoluteSize.X local R=if Q>0 and Q<z then'narrow'else'wide'
if R==P._layoutMode then return end P._layoutMode=R local S=A[R]P._openHeight=S.height P._previewOpenPos=S.previewPos P.
_previewOpenSize=S.previewSize P.hexBox.Position=S.hexPos P.hexBox.Size=S.hexSize P.alphaBox.Position=S.alphaFieldPos P.
alphaBox.Size=S.alphaFieldSize if P._isOpen then h.tweenService:Create(P.main,D,{Size=UDim2.new(1,-20,0,P._openHeight)})
:Play()h.tweenService:Create(P.preview,D,{Position=P._previewOpenPos,Size=P._previewOpenSize}):Play()end end function f.
Set(P,Q,R)P.value=O(Q,P.value)P.hue,P.sat,P.val=P.value:ToHSV()P:_render(if P._isOpen then'animate'else'instant')if not
R then P:_fireCallback()P.window:_persist(P)end end function f.SetAlpha(P,Q,R)P.alpha=I(if type(Q)=='number'then Q else
P.alpha)P:_render(if P._isOpen then'animate'else'instant')if not R then P:_fireCallback()P.window:_persist(P)end end
function f._serialize(P)return P.value:ToHex()..string.format('%02x',math.clamp(math.round((P.alpha or 1)*255),0,255))
end function f._deserialize(P,Q)local R,S=(tostring(Q))if#R>=8 then S=(tonumber(R:sub(7,8),16)or 255)/255 R=R:sub(1,6)
end local T,U=pcall(Color3.fromHex,R)if not T then return end if S then P:SetAlpha(S,true)end P:Set(U)end function f.
_setShown(P,Q,R)local S=P.window if Q then S:_revealCommon(P,R)S:_reveal(P.preview,{BackgroundTransparency=1-P.alpha},R)
S:_reveal(P.previewShadow,{Transparency=1-0.4*P.alpha},R)else S:_hideCommon(P,R)S:_reveal(P.preview,{
BackgroundTransparency=1},R)S:_reveal(P.previewShadow,{Transparency=1},R)if P._isOpen then P:_close()end end end j(f)k(f
)return f end)()end,[8]=function()local b,c,d=a(8)local e return(function(...)local f={}f.__index=f f.__type='Console'
local g=c.Parent.Parent.utility local h,i,j,k,l,m,n,o,p,q,r=d(g.moveable),d(g.locale),120,48,24,17,12,12,1.25,200,Font.
fromEnum(Enum.Font.Code)function f.new(s,t)t=if typeof(t)=='table'then t else{}local u=setmetatable({tab=assert(s,
'Missing argument #1 (Tab expected)'),window=s.window,name=t.name or t.Name,description=t.description or t.Description,
height=math.max(tonumber(t.height or t.Height)or j,k),follow=t.follow or t.Follow or false,maxLines=math.max(tonumber(t.
maxLines or t.MaxLines)or q,1),lines={},lineLabels={},head=1,nextOrder=1,textDirty=true},f)u:_build()u:_setLines(t.text
or t.Text or'')if u.description then u.descriptor=d(c.Parent.descriptor).new(u.tab,{description=u.description})end
return u end function f.Get(s):string if s.textDirty then s.text=table.concat(s.lines,'\n')s.textDirty=false end return
s.text end function f._setLines(s,t)t=if type(t)=='string'then t else tostring(t)table.clear(s.lines)if t~=''then for u
in string.gmatch(t..'\n','([^\n]*)\n')do table.insert(s.lines,u)end end s:_trim()s:_flush()end function f._trim(s)local
t=#s.lines-s.maxLines if t<=0 then return end table.move(s.lines,t+1,#s.lines,1)for u=#s.lines,#s.lines-t+1,-1 do s.
lines[u]=nil end end function f._makeLabel(s)return s.window:Create('TextLabel',{Size=UDim2.new(1,0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,FontFace=r,TextSize=o,TextXAlignment=Enum.TextXAlignment
.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,LineHeight=p,RichText=false,TextTransparency=s.
_textTransparency or 1,Parent=s.scroll},{TextColor3='ContentColor'})end local function s(t:string):string return if t==
''then' 'else t end function f._flush(t)t.textDirty=true for u,v in t.lines do local w=t.lineLabels[u]if not w then w=t:
_makeLabel()t.lineLabels[u]=w end w.LayoutOrder=u w.Text=s(v)w.Visible=true end for u=#t.lines+1,#t.lineLabels do t.
lineLabels[u].Visible=false end t.head=1 t.nextOrder=#t.lines+1 t:_follow()end function f._pushLine(t,u:string)t.
textDirty=true if#t.lines<t.maxLines then table.insert(t.lines,u)local v=#t.lines local w=t.lineLabels[v]if not w then w
=t:_makeLabel()t.lineLabels[v]=w end w.LayoutOrder=t.nextOrder w.Text=s(u)w.Visible=true t.nextOrder+=1 return end table
.move(t.lines,2,#t.lines,1)t.lines[#t.lines]=u local v=t.lineLabels[t.head]v.LayoutOrder=t.nextOrder v.Text=s(u)v.
Visible=true t.nextOrder+=1 t.head=(t.head%#t.lineLabels)+1 end function f._build(t)local u=if t.name then l else 0 t.
main=t.window:Create('Frame',{Size=UDim2.new(1,-20,0,t.height+u+m*2),BorderSizePixel=0,Name=t.name or'Console',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=t.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})t.stroke=t.window:StyleElementBody(t.main)if t.name then t.container=t.window:Create('Frame',{
Size=UDim2.new(1,-m*2,0,16),Position=UDim2.new(0,m,0,m),BackgroundTransparency=1,BorderSizePixel=0,Parent=t.main})t.
title=t.window:Create('TextLabel',{Text=i.t(t.name),Size=UDim2.fromScale(1,1),BorderSizePixel=0,BackgroundTransparency=1
,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,Parent=t.container},{TextColor3='ContentColor',
FontFace='Font'})end t.panel=t.window:Create('Frame',{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-m),Size
=UDim2.new(1,-m*2,0,t.height),BorderSizePixel=0,ClipsDescendants=true,BackgroundTransparency=1,Parent=t.main},{
BackgroundColor3='StatBackground'})t.window:Create('UICorner',{Parent=t.panel},{CornerRadius='ElementCornerRadius'})t.
panelStroke=t.window:Create('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1,Parent=t.panel},{
Color='SurfaceStroke'})t.scroll=t.window:Create('ScrollingFrame',{Size=UDim2.new(1,-n*2,1,-n*2),Position=UDim2.
fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,AutomaticCanvasSize=Enum.
AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Parent=t
.panel})t.scrollLayout=t.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,HorizontalAlignment=
Enum.HorizontalAlignment.Left,VerticalAlignment=Enum.VerticalAlignment.Top,SortOrder=Enum.SortOrder.LayoutOrder,Parent=t
.scroll})t:_watchCanvas()end function f._pin(t)local u=t.scroll if not u or not u.Parent then return end u.
CanvasPosition=Vector2.new(0,u.AbsoluteCanvasSize.Y)end function f._follow(t)if not t.follow then return end t:_pin()
task.defer(function()t:_pin()end)end function f._watchCanvas(t)t.window:ConnectFor(t,t.scrollLayout:
GetPropertyChangedSignal'AbsoluteContentSize',function()if t.follow then t:_pin()end end)end function f.Set(t,u)t:
_setLines(u)end function f.Append(t,u)u=if type(u)=='string'then u else tostring(u)for v in string.gmatch(u..'\n',
'([^\n]*)\n')do t:_pushLine(v)end t:_follow()end function f.Clear(t)table.clear(t.lines)t:_flush()end function f.Copy(t)
:boolean local u=(getgenv and getgenv().setclipboard)or setclipboard if typeof(u)~='function'then return false end
return(pcall(u,t:Get()))end function f.SetHeight(t,u)t.height=math.max(tonumber(u)or j,k)local v=if t.name then l else 0
t.panel.Size=UDim2.new(1,-m*2,0,t.height)t.main.Size=UDim2.new(1,-20,0,t.height+v+m*2)end function f._setShown(t,u,v)
local w=t.window w:_reveal(t.main,{BackgroundTransparency=if u then w.theme.ElementTransparency or 0 else 1},v)w:
_reveal(t.stroke,{Transparency=if u then w.theme.ElementStrokeTransparency else 1},v)w:_reveal(t.panel,{
BackgroundTransparency=if u then 0 else 1},v)w:_reveal(t.panelStroke,{Transparency=if u then 0.9 else 1},v)t.
_textTransparency=if u then 0.15 else 1 for x,y in t.lineLabels do w:_reveal(y,{TextTransparency=t._textTransparency},v)
end if t.title then w:_reveal(t.title,{TextTransparency=if u then 0 else 1},v)end if t.descriptor then w:_reveal(t.
descriptor.titleLabel,{TextTransparency=if u then 0.7 else 1},v)end end function f.Remove(t)if t.descriptor then t.
descriptor:Remove()end t.main:Destroy()end h(f)return f end)()end,[9]=function()local b,c,d=a(9)local e return(function(
...)local f={}f.__index=f f.__type='Descriptor'local g=d(c.Parent.Parent.utility.locale)function f.new(h,i)i=if typeof(i
)=='table'then i else{}local j=setmetatable({tab=assert(h,'Missing argument #1 (Tab expected)'),window=h.window,
description=i.description or i.Description or''},f)j.main=j.window:Create('Frame',{AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,Size=UDim2.new(1,-30,0,0),Parent=j.tab.tabPage})j.window:Create('UIListLayout',{SortOrder=Enum.
SortOrder.LayoutOrder,Parent=j.main})j.titleLabel=j.window:Create('TextLabel',{AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,RichText=true,Size=UDim2.new(1,-90,0,0),Text=g.t(j.description),TextSize=12,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,Parent=j.main},{TextColor3='ContentColor',FontFace='Font'})j.
window:Create('Frame',{BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,Size=UDim2.fromOffset(0,15),Parent=j.
main})return j end return f end)()end,[10]=function()local b,c,d=a(10)local e return(function(...)local f={}f.__index=f
f.__type='Divider'local g,h,i,j,k,l,m,n,o=d(c.Parent.Parent.utility.moveable),d(c.Parent.Parent.utility.locale),1,12,10,
14,12,0.88,0.55 function f.new(p,q)q=if typeof(q)=='table'then q else{}local r,s,t=q.spacing or q.Spacing,q.text or q.
Text,p.window.layout.elementSectionInset or 40 local u=setmetatable({tab=assert(p,'Missing argument #1 (Tab expected)'),
window=p.window,text=if s~=nil then tostring(s)else'',spacing=if type(r)=='number'then math.max(r,0)else j,line=q.line~=
false and q.Line~=false},f)u.main=u.window:Create('Frame',{Size=UDim2.new(1,-t,0,0),BorderSizePixel=0,Name='Divider',
BackgroundTransparency=1,Parent=u.tab.tabPage})u.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,Padding=UDim.new(0,k),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,Parent=u.main})if u.line then u.left=u:_buildHalf(1)end if u.text~=
''then u:_buildLabel()end u:_applyHeight()return u end function f._buildHalf(p,q)local r=p.window:Create('Frame',{Size=
UDim2.new(0,0,0,i),BorderSizePixel=0,LayoutOrder=q,BackgroundTransparency=1,Parent=p.main},{BackgroundColor3=
'ContentColor'})p.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent=r})return r end function f.
_buildLabel(p)p.title=p.window:Create('TextLabel',{Text=h.t(p.text),Size=UDim2.fromOffset(0,l),AutomaticSize=Enum.
AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=m,TextXAlignment=Enum.TextXAlignment.Center,
LayoutOrder=2,TextTransparency=1,Parent=p.main},{TextColor3='ContentColor',FontFace='Font'})if p.line then p.right=p:
_buildHalf(3)end end function f._applyHeight(p)local q,r=if p.text~=''then l elseif p.line then i else 0,p.window.layout
.elementSectionInset or 40 p.main.Size=UDim2.new(1,-r,0,p.spacing*2+q)end function f.Set(p,q)p.text=if q~=nil then
tostring(q)else''if p.text~=''and not p.title then p:_buildLabel()if not p.window.hidden then p:_setShown(true,true)end
end if p.title then p.window:_bindLocale(p.title,'Text',p.text)local r=p.text~=''p.title.Visible=r if p.right then p.
right.Visible=r end end p:_applyHeight()end function f._setShown(p,q,r)local s,t=p.window,if q then n else 1 s:_reveal(p
.left,{BackgroundTransparency=t},r)s:_reveal(p.right,{BackgroundTransparency=t},r)s:_reveal(p.title,{TextTransparency=if
q then o else 1},r)end g(f)return f end)()end,[11]=function()local b,c,d=a(11)local e return(function(...)local f={}f.
__index=f f.__type='Drag'local g=c.Parent.Parent.utility local h,i=d(g.variables),d(g.constants)function f.new(j,k)k=if
typeof(k)=='table'then k else{}local l=setmetatable({window=assert(j,'Missing argument #1 (Window expected)')},f)l.drag=
l.window:Create('Frame',{BackgroundTransparency=1,Size=UDim2.fromOffset(150,20),AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,l.window.size.Y.Offset/2+15),ZIndex=i.zIndex.drag,Visible=false,Parent=l.window.screenGui})
l.dragCosmetic=l.window:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.3),ZIndex=i.zIndex.drag,BackgroundTransparency=1,Size=UDim2.fromOffset(0,4),Parent=l.drag
})l.window:Create('UICorner',{CornerRadius=UDim.new(0,20),Parent=l.dragCosmetic})l.window:CreateGlow(l.dragCosmetic,
Color3.fromRGB(255,255,255),10,0.5)l.dragInteract=l.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.
fromScale(1,1),TextTransparency=1,ZIndex=i.zIndex.drag,Parent=l.drag})local m,n,o,p=false,Vector2.zero,l.window.
screenGui if o and o.IgnoreGuiInset then n=h.guiService:GetGuiInset()end local function q()local r,s,t=h.
userInputService and h.userInputService:GetMouseLocation()or Vector2.new(0,0),p or Vector2.new(0,0),n or Vector2.new(0,0
)return r+s+t end local function r()local s=q()local t,u=s.X,s.Y if l.window.settings and l.window.settings.keepOnScreen
then local v,w,x=l.window.main.AbsoluteSize,l.window.screenGui.AbsoluteSize,8 local y,z=v.X/2,v.Y/2 t=math.clamp(t,y+x,
math.max(y+x,w.X-y-x))u=math.clamp(u,z+x,math.max(z+x,w.Y-z-x))end local v,w=UDim2.fromOffset(t,u),UDim2.fromOffset(t,u+
(l.window.main.Size.Y.Offset/2+15))return v,w end l.window:Connect(l.drag.MouseEnter,function()if not m and not l.window
.hidden then h.tweenService:Create(l.dragCosmetic,TweenInfo.new(0.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
BackgroundTransparency=0.5,Size=UDim2.new(0,120,0,4)}):Play()end end)l.window:Connect(l.drag.MouseLeave,function()if not
m and not l.window.hidden then h.tweenService:Create(l.dragCosmetic,TweenInfo.new(0.25,Enum.EasingStyle.Back,Enum.
EasingDirection.Out),{BackgroundTransparency=0.7,Size=UDim2.new(0,100,0,4)}):Play()end end)local function s()if not m
then return end m=false if not l.window:_interactive()then return end h.tweenService:Create(l.dragCosmetic,TweenInfo.
new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,100,0,4),BackgroundTransparency=0.7}):Play()
local t,u,v=TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),r()h.tweenService:Create(l.window.main,t,
{Position=u}):Play()h.tweenService:Create(l.drag,t,{Position=v}):Play()end l.window:Connect(l.dragInteract.InputBegan,
function(t,u)if u then return end local v=t.UserInputType.Name if v=='MouseButton1'or v=='Touch'then if not l.window:
_interactive()then return end m=true if o and o.IgnoreGuiInset then n=h.guiService:GetGuiInset()end p=l.window.main.
AbsolutePosition+l.window.main.AbsoluteSize*l.window.main.AnchorPoint-h.userInputService:GetMouseLocation()if not l.
window.hidden then h.tweenService:Create(l.dragCosmetic,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.
Out),{Size=UDim2.new(0,110,0,4),BackgroundTransparency=0}):Play()end end end)l.window:Connect(h.userInputService.
InputEnded,function(t)local u=t.UserInputType.Name if u=='MouseButton1'or u=='Touch'then s()end end)l.window:Connect(h.
userInputService.WindowFocusReleased,s)local t,u=1e-7,1e-60 l.window:Connect(h.runService.RenderStepped,function(v)if
not m then return end if not l.window:_interactive()then s()return end local w,x=r()l.window.main.Position=l.window.main
.Position:Lerp(w,1-t^v)l.drag.Position=l.drag.Position:Lerp(x,1-u^v)end)return l end return f end)()end,[12]=function()
local b,c,d=a(12)local e return(function(...)local f={}f.__index=f f.__type='Dropdown'local g=c.Parent.Parent.utility
local h,i,j,k,l,m,n,o=d(g.variables),d(g.functions),d(g.image),d(g.constants),d(g.locale),d(g.HapticEngine),d(g.
windowSizing),d(g.lockable)local p,q,r,s,t,u,v,w,x,y,z,A,B,C,D=k.icons.chevron,k.icons.check,k.icons.dot,k.icons.search,
UDim.new(0,12),UDim.new(0,7),30,38,38,5,2,41,6,7,6 local E,F,G,H,I,J,K=C+D,4,22,TweenInfo.new(0.2,Enum.EasingStyle.Quint
,Enum.EasingDirection.Out),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),0.4,TweenInfo.new(0.35,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)local function L(M)local N,O={},{}for P,Q in M do if typeof(Q)==
'string'and not N[Q]then N[Q]=true table.insert(O,Q)end end return O end local function M(N,O)if N==nil then return{}end
if typeof(N)=='string'then return{N}end if typeof(N)=='table'then local P=L(N)if not O and#P>1 then return{P[1]}end
return P end return{}end local function N(O,P)local Q={}for R,S in O do if table.find(P,S)then table.insert(Q,S)end end
return Q end local function O(P,Q)if#P~=#Q then return false end for R,S in P do if not table.find(Q,S)then return false
end end return true end function f.new(P,Q)Q=if typeof(Q)=='table'then Q else{}local R,S=Q.options or Q.Options or{},Q.
multiSelect or Q.MultiSelect or Q.MultipleOptions or false local T=setmetatable({tab=assert(P,
'Missing argument #1 (Tab expected)'),window=P.window,name=Q.name or Q.Name or'Dropdown',icon=Q.icon or Q.Icon,
description=Q.description or Q.Description,forgetState=Q.forgetState or Q.ForgetState or P.forgetState,flag=Q.flag or Q.
Flag or(not(Q.forgetState or Q.ForgetState or P.forgetState)and i.deriveFlagFromName(Q.name or Q.Name or'Dropdown')or
nil),callback=Q.callback or Q.Callback or function()end,options=L(R),multiSelect=S,placeholderText=l.resolve(Q.
placeholder or Q.Placeholder or'None'),value=M(Q.value or Q.Value or Q.currentOption or Q.CurrentOption,S),_isOpen=false
,_optionFrames={}},f)T._desiredValue=T.value T.value=N(T.value,T.options)T.window:_registerControl(T)T.main=T.window:
Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=T.name,BackgroundTransparency=1,Parent=T.tab.tabPage})
T.top=T.window:Create('Frame',{Size=UDim2.new(1,0,0,41),Position=UDim2.fromScale(0,0),BorderSizePixel=0,BackgroundColor3
=Color3.fromRGB(255,255,255),BackgroundTransparency=1,ZIndex=1,Parent=T.main},{BackgroundTransparency=
'ElementTransparency'})T.stroke=T.window:StyleElementBody(T.top)T.hoverOverlay=T.window:CreateHoverOverlay(T.top)T.
flashTarget=T.top T.container=T.window:Create('Frame',{BorderSizePixel=0,Parent=T.top,Size=UDim2.new(0,170,0,16),
Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,ZIndex=5})T.containerLayout=T.
window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,Parent=T.container})if T.icon then T.
iconLabel=T.window:Create('ImageLabel',{Image=T.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,ZIndex=5,Parent=T.container},{ImageColor3='ContentColor'})end T.title=T.
window:Create('TextLabel',{Text=l.t(T.name),Size=UDim2.fromOffset(150,16),BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,ZIndex=5,Parent=T.container},{TextColor3='ContentColor',FontFace='Font'})T.selectedLabel=T.window:
Create('TextLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-41,0.5,0),Size=UDim2.fromOffset(168,15),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=15,TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true,
TextTransparency=1,ZIndex=5,Parent=T.top},{TextColor3='ContentColor',FontFace='Font'})T.chevron=T.window:Create(
'ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-18,0.5,0),Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,Image='rbxassetid://'..tostring(p),Rotation=180,ImageTransparency=1,ZIndex=5,
Parent=T.top},{ImageColor3='ContentColor'})T.interact=T.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.
new(1,0,0,41),Position=UDim2.fromScale(0,0),BorderSizePixel=0,Text='',TextTransparency=1,ZIndex=10,AutoButtonColor=false
,Parent=T.main})T.panel=T.window:Create('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,0,1,0),Size=UDim2.
new(1,0,1,-(A+B)),BorderSizePixel=0,ClipsDescendants=true,BackgroundColor3=Color3.fromRGB(255,255,255),ZIndex=1,
BackgroundTransparency=1,Parent=T.main})T.panelStroke=T.window:StyleElementPanel(T.panel)T.window:Create('UIListLayout',
{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=T.panel})T.window:
Create('UIPadding',{PaddingTop=UDim.new(0,C),PaddingBottom=UDim.new(0,D),Parent=T.panel})T:_buildSearch()T:
_buildActions()T.list=T.window:Create('ScrollingFrame',{Active=true,Size=UDim2.new(1,0,0,0),BorderSizePixel=0,
BackgroundTransparency=1,ClipsDescendants=true,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),
ScrollBarImageColor3=Color3.fromRGB(240,240,240),ScrollBarThickness=3,ScrollBarImageTransparency=1,ScrollingDirection=
Enum.ScrollingDirection.Y,LayoutOrder=3,ZIndex=1,Parent=T.panel})T.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.
Fill,Parent=T.list})T.window:ConnectFor(T,T.list:GetPropertyChangedSignal'CanvasPosition',function()T:_syncScrollHint()
end)T.window:ConnectFor(T,T.list:GetPropertyChangedSignal'AbsoluteCanvasSize',function()T:_syncScrollHint()end)T.window:
ConnectFor(T,T.list:GetPropertyChangedSignal'AbsoluteWindowSize',function()T:_syncScrollHint()end)T.listLayout=T.window:
Create('UIListLayout',{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.
HorizontalAlignment.Center,Parent=T.list})T.window:Create('UIPadding',{PaddingTop=UDim.new(0,z),PaddingBottom=UDim.new(0
,z),Parent=T.list})T.emptyLabel=T.window:Create('TextLabel',{Name='Empty',Size=UDim2.new(1,-12,0,x),
BackgroundTransparency=1,Text=l.t'No matches',TextSize=14,TextTransparency=0.55,Visible=false,LayoutOrder=1,Parent=T.
list},{TextColor3='ContentColor',FontFace='Font'})local function U(V)return table.find(T.value,V)~=nil end local 
function V(W,X)local Y=U(W.name)local Z,_,aa,ab=if T._isOpen then(Y and 0.9 or 0.95)else 1,if T._isOpen then(Y and 0 or
0.3)else 1,if T._isOpen then(Y and 0 or 0.7)else 1,if T._isOpen then(Y and 0.85 or 0.93)else 1 j.assign(W.checkIcon,
'Image',if Y then q else r)if X then local ac=TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)h.
tweenService:Create(W.frame,ac,{BackgroundTransparency=Z}):Play()h.tweenService:Create(W.title,ac,{TextTransparency=_}):
Play()h.tweenService:Create(W.checkIcon,ac,{ImageTransparency=aa}):Play()h.tweenService:Create(W.stroke,ac,{Transparency
=ab}):Play()else W.frame.BackgroundTransparency=Z W.title.TextTransparency=_ W.checkIcon.ImageTransparency=aa W.stroke.
Transparency=ab end end local function aa()if T.multiSelect then local ab=#T.value if ab==0 then T.selectedLabel.Text=T.
placeholderText elseif ab==1 then T.selectedLabel.Text=T.value[1]else T.selectedLabel.Text=l.resolve'Various'end else T.
selectedLabel.Text=T.value[1]or T.placeholderText end end T._renderOptionState=V T._updateSelectedLabel=aa local 
function ab(ac)local W=T.window:Create('Frame',{Size=UDim2.new(1,-12,0,x),BorderSizePixel=0,LayoutOrder=#T._optionFrames
+1,BackgroundTransparency=1,Parent=T.list},{BackgroundColor3='DropdownHighlight'})local X,Y,Z,_=T.window:Create(
'UICorner',{CornerRadius=u,Parent=W}),T.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,
Parent=W}),T.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,
ZIndex=50,Parent=W}),T.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0),Size=UDim2.
fromOffset(170,16),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=5,Parent=W})T.window:Create('UIListLayout',{Padding
=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=
Enum.SortOrder.LayoutOrder,Parent=_})local ad,ae=T.window:Create('ImageLabel',{Image='rbxassetid://'..tostring(q),Size=
UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,ZIndex=5,Parent=_},{ImageColor3=
'ContentColor'}),T.window:Create('TextLabel',{Text=ac,Size=UDim2.fromOffset(170,16),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,ZIndex=5,Parent=_},{TextColor3='ContentColor',FontFace='Font'})local af={name=ac,frame=W,interact=Z,
title=ae,checkIcon=ad,container=_,stroke=Y,corner=X,connections={}}table.insert(af.connections,T.window:ConnectFor(T,W.
MouseEnter,function()if not T._isOpen or not T.window:_interactive()then return end if U(af.name)then return end h.
tweenService:Create(W,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=0.9}):
Play()h.tweenService:Create(ae,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{TextTransparency=0.15
}):Play()end))table.insert(af.connections,T.window:ConnectFor(T,W.MouseLeave,function()if not T._isOpen then return end
if U(af.name)then return end h.tweenService:Create(W,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
{BackgroundTransparency=0.95}):Play()h.tweenService:Create(ae,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{TextTransparency=0.3}):Play()end))table.insert(af.connections,T.window:ConnectFor(T,Z.
MouseButton1Click,function()if not T._isOpen then return end m.click()local ag=U(af.name)if not T.multiSelect then if ag
then T:_close()return end table.clear(T.value)table.insert(T.value,af.name)else if ag then local ah=table.find(T.value,
af.name)if ah then table.remove(T.value,ah)end else table.insert(T.value,af.name)end end T._desiredValue=table.clone(T.
value)for ah,ai in T._optionFrames do V(ai,true)end aa()local ah=table.find(T.options,ac)T.window:_siaUsed(T,'pick',if
ah and#T.options>1 then(ah-1)/(#T.options-1)else 0)T.window:_runGuarded(T,T.callback,T:_callbackValue())T.window:
_persist(T)if not T.multiSelect then task.wait(0.1)T:_close()end end))return af end T._buildOption=ab for ac,ad in T.
options do local ae=ab(ad)table.insert(T._optionFrames,ae)end aa()T:_updateCorners()T.window:ConnectFor(T,T.interact.
MouseButton1Click,function()m.click()if T._isOpen then T:_close()else T:_open()end end)T.window:ConnectFor(T,T.main.
MouseEnter,function()if T._isOpen or not T.window:_interactive()then return end h.tweenService:Create(T.title,I,{
TextColor3=T.window.theme.ElementTextHoverColor}):Play()h.tweenService:Create(T.hoverOverlay,I,{BackgroundTransparency=
0.97}):Play()h.tweenService:Create(T.stroke,I,{Transparency=T.window.theme.ElementStrokeHoverTransparency,Color=T.window
.theme.ElementStrokeHover}):Play()end)T.window:ConnectFor(T,T.main.MouseLeave,function()h.tweenService:Create(T.title,I,
{TextColor3=T.window.theme.ContentColor}):Play()h.tweenService:Create(T.hoverOverlay,I,{BackgroundTransparency=1}):Play(
)h.tweenService:Create(T.stroke,I,{Transparency=T.window.theme.ElementStrokeTransparency,Color=T.window.theme.
ElementStroke}):Play()end)if T.description then T.descriptor=d(c.Parent.descriptor).new(T.tab,{description=T.description
})end return T end function f._callbackValue(aa)if aa.multiSelect then return table.clone(aa.value)end return aa.value[1
]end function f._buildSearch(aa)aa._searchOpen=false aa.searchbar=aa.window:Create('Frame',{Name='Search',Size=UDim2.
new(1,-12,0,v),BorderSizePixel=0,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,LayoutOrder=1,
ClipsDescendants=false,ZIndex=1,Parent=aa.panel})aa.window:Create('UICorner',{CornerRadius=UDim.new(0,12),Parent=aa.
searchbar})aa.searchStroke=aa.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=aa.
searchbar})aa.searchShadow=aa.window:CreateGlow(aa.searchbar,Color3.fromRGB(255,255,255),20,1)aa.searchToggle=aa.window:
Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,ZIndex=51,Parent=aa.
searchbar})aa.searchInput=aa.window:Create('TextBox',{Text='',PlaceholderText=l.t'Search...',Size=UDim2.new(1,-58,0,16),
Position=UDim2.new(0,44,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,ClearTextOnFocus=false,TextEditable=false,Interactable=false,ZIndex=52,TextTransparency=1,Parent=aa.
searchbar},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})aa.searchIcon=aa.window:
Create('ImageButton',{Image='rbxassetid://'..tostring(s),Size=UDim2.fromOffset(20,20),Position=UDim2.new(0,24,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,AutoButtonColor=false,ZIndex=53,
ImageTransparency=1,Parent=aa.searchbar},{ImageColor3='ContentColor'})aa.window:ConnectFor(aa,aa.searchToggle.
MouseButton1Click,function()if not aa._searchOpen then aa:_expandSearch()end end)aa.window:ConnectFor(aa,aa.searchIcon.
MouseButton1Click,function()if aa._searchOpen then aa:_collapseSearch()else aa:_expandSearch()end end)aa.window:
ConnectFor(aa,aa.searchInput:GetPropertyChangedSignal'Text',function()aa:_applyFilter(aa.searchInput.Text)end)aa.window:
ConnectFor(aa,aa.searchInput.FocusLost,function()if aa.searchInput.Text==''then aa:_collapseSearch()end end)end function
f._expandSearch(aa)if aa._searchOpen then return end aa._searchOpen=true aa.searchInput.TextEditable=true aa.searchInput
.Interactable=true h.tweenService:Create(aa.searchbar,K,{Size=UDim2.new(1,-12,0,w),BackgroundTransparency=0.92}):Play()h
.tweenService:Create(aa.searchStroke,K,{Transparency=0.86}):Play()h.tweenService:Create(aa.searchShadow,K,{Transparency=
0.92}):Play()h.tweenService:Create(aa.searchInput,K,{TextTransparency=0.3}):Play()aa:_resizeToOptions()aa.searchInput:
CaptureFocus()end function f._collapseSearch(aa)if not aa._searchOpen then return end aa._searchOpen=false aa.
searchInput.TextEditable=false aa.searchInput.Interactable=false aa.searchInput:ReleaseFocus()aa.searchInput.Text=''h.
tweenService:Create(aa.searchbar,K,{Size=UDim2.new(1,-12,0,v),BackgroundTransparency=1}):Play()h.tweenService:Create(aa.
searchStroke,K,{Transparency=1}):Play()h.tweenService:Create(aa.searchShadow,K,{Transparency=1}):Play()h.tweenService:
Create(aa.searchInput,K,{TextTransparency=1}):Play()aa:_resizeToOptions()end function f._applyFilter(aa,ab)ab=string.
lower(ab or'')local ac=0 for ad,ae in aa._optionFrames do local af=ab==''or string.find(string.lower(ae.name),ab,1,true)
~=nil ae.frame.Visible=af if af then ac+=1 end end aa.emptyLabel.Visible=ac==0 and ab~=''aa:_updateCorners()aa:
_resizeToOptions()aa:_syncScrollHint()end function f._syncScrollHint(aa)local ab,ac,ad=aa.list.AbsoluteCanvasSize,aa.
list.AbsoluteWindowSize,aa.list.CanvasPosition if not ab or not ac or not ad then return end local ae=aa._isOpen and ac.
Y>0 and ab.Y-(ad.Y+ac.Y)>1 h.tweenService:Create(aa.list,H,{ScrollBarImageTransparency=if ae then J else 1}):Play()end
function f._visibleOptions(aa):{string}local ab={}for ac,ad in aa._optionFrames do if ad.frame.Visible then table.
insert(ab,ad.name)end end return ab end function f._buildActions(aa)if not aa.multiSelect then return end aa.actions=aa.
window:Create('Frame',{Name='Actions',Size=UDim2.new(1,-12,0,G),BackgroundTransparency=1,LayoutOrder=2,Parent=aa.panel})
aa.window:Create('UIListLayout',{Padding=UDim.new(0,12),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=
Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=aa.actions})local function ab(ac:string,ad:
number,ae:()->())local af=aa.window:Create('TextButton',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,G),
BackgroundTransparency=1,Text=l.t(ac),TextSize=13,TextTransparency=0.45,LayoutOrder=ad,Parent=aa.actions},{TextColor3=
'ContentColor',FontFace='Font'})aa.window:ConnectFor(aa,af.MouseEnter,function()h.tweenService:Create(af,H,{
TextTransparency=0.15}):Play()end)aa.window:ConnectFor(aa,af.MouseLeave,function()h.tweenService:Create(af,H,{
TextTransparency=0.45}):Play()end)aa.window:ConnectFor(aa,af.MouseButton1Click,function()ae()aa:_afterBulkChange()end)
return af end ab('Select all',1,function()local ac=aa:_visibleOptions()for ad,ae in ac do if not table.find(aa.value,ae)
then table.insert(aa.value,ae)end end end)ab('Clear',2,function()local ac=aa:_visibleOptions()for ad=#aa.value,1,-1 do
if table.find(ac,aa.value[ad])then table.remove(aa.value,ad)end end end)end function f._afterBulkChange(aa)aa.
_desiredValue=table.clone(aa.value)for ab,ac in aa._optionFrames do aa._renderOptionState(ac,true)end aa:
_updateSelectedLabel()aa:_updateCorners()aa.window:_runGuarded(aa,aa.callback,aa:_callbackValue())aa.window:_persist(aa)
m.click()end function f._resizeToOptions(aa)if not aa._isOpen then return end h.tweenService:Create(aa.main,K,{Size=
UDim2.new(1,-20,0,aa:_openHeight())}):Play()end function f._updateCorners(aa)local ab={}for ac,ad in aa._optionFrames do
if ad.frame.Visible then table.insert(ab,ad)end end for ac,ad in ab do local ae,af=if ac==1 then t else u,if ac==#ab
then t else u ad.corner.TopLeftRadius=ae ad.corner.TopRightRadius=ae ad.corner.BottomLeftRadius=af ad.corner.
BottomRightRadius=af end end local function aa(ab:number):number return ab*x+math.max(0,ab-1)*y+z*2 end local function 
ab(ac:number):number return math.max(math.floor((ac-z*2+y)/(x+y)),1)end function f._pageHeight(ac):number local ad=ac.
window.size return n.pageHeight(ad and ad.Y.Offset,ac.window.layout.mode)end function f._openHeight(ac)local ad=0 for ae
,af in ac._optionFrames do if af.frame.Visible then ad+=1 end end local ae=if ac._searchOpen then w else v local af,ag=A
+B+E+ae+y+(if ac.actions then G+y else 0),ac:_pageHeight()local ah=math.min(math.max(ad,1),F,ab(ag-af))return math.min(
af+aa(ah),ag)end function f._open(ac)if ac._isOpen then return end ac._isOpen=true if ac._outsideClickConn then ac.
window:Disconnect(ac._outsideClickConn)end ac._outsideClickConn=ac.window:Connect(h.userInputService.InputBegan,function
(ad)if ad.UserInputType~=Enum.UserInputType.MouseButton1 and ad.UserInputType~=Enum.UserInputType.Touch then return end
local ae,af,ag=ad.Position,ac.main.AbsolutePosition,ac.main.AbsoluteSize if ae.X<af.X or ae.X>af.X+ag.X or ae.Y<af.Y or
ae.Y>af.Y+ag.Y then ac:_close()end end)h.tweenService:Create(ac.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum
.EasingDirection.Out),{Size=UDim2.new(1,-20,0,ac:_openHeight())}):Play()h.tweenService:Create(ac.chevron,TweenInfo.new(
0.7,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Rotation=0}):Play()h.tweenService:Create(ac.panel,TweenInfo.
new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=ac.window.theme.ElementTransparency or
0}):Play()h.tweenService:Create(ac.panelStroke,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
Transparency=ac.window.theme.ElementStrokeTransparency}):Play()h.tweenService:Create(ac.searchIcon,TweenInfo.new(0.4,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=0.5}):Play()for ad,ae in ac._optionFrames do ac.
_renderOptionState(ae,true)end ac:_syncScrollHint()ac:_bringIntoView()end function f._bringIntoView(ac)local ad=ac.tab
and ac.tab.tabPage if not ad then return end local ae,af,ag,ah=ad.AbsoluteWindowSize,ad.CanvasPosition,ad.
AbsolutePosition,ac.main.AbsolutePosition if not ae or not af or not ag or not ah or ae.Y<=0 then return end local ai=ah
.Y-ag.Y+af.Y local P=ai+ac:_openHeight()local Q=P-(af.Y+ae.Y)if Q<=0 then return end local R=math.min(af.Y+Q+8,ai)h.
tweenService:Create(ad,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{CanvasPosition=Vector2.new(af
.X,R)}):Play()end function f._close(ac)if not ac._isOpen then return end ac._isOpen=false if ac._outsideClickConn then
ac.window:Disconnect(ac._outsideClickConn)ac._outsideClickConn=nil end ac:_collapseSearch()ac:_syncScrollHint()h.
tweenService:Create(ac.chevron,TweenInfo.new(0.7,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Rotation=180}):
Play()h.tweenService:Create(ac.panel,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
BackgroundTransparency=1}):Play()h.tweenService:Create(ac.panelStroke,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Transparency=1}):Play()h.tweenService:Create(ac.searchIcon,TweenInfo.new(0.4,Enum.EasingStyle.
Quint,Enum.EasingDirection.Out),{ImageTransparency=1}):Play()for ad,ae in ac._optionFrames do ac._renderOptionState(ae,
true)end h.tweenService:Create(ac.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=
UDim2.new(1,-20,0,41)}):Play()end function f._destroyOption(ac,ad)if ad.connections then for ae,af in ad.connections do
local ag=table.find(ac.connections,af)if ag then table.remove(ac.connections,ag)end ac.window:Disconnect(af)end ad.
connections=nil end ac.window:DestroySubtree(ad.frame)end function f._deriveSelection(ac)local ad=ac.value ac.value=N(ac
._desiredValue or ac.value,ac.options)return not O(ac.value,ad)end function f._reindexOptions(ac)for ad,ae in ac.
_optionFrames do ae.frame.LayoutOrder=ad end end function f._rebindOption(ac,ad,ae,af)ad.name=ae ad.title.Text=ae ad.
frame.LayoutOrder=af end function f._destroyOptionsFrom(ac,ad)local ae,af={},{}for ag=#ac._optionFrames,ad,-1 do local
ah=ac._optionFrames[ag]table.insert(ae,ah.frame)if ah.connections then table.move(ah.connections,1,#ah.connections,#af+1
,af)ah.connections=nil end ac._optionFrames[ag]=nil end ac.window:DisconnectMany(ac,af)ac.window:DestroySubtrees(ae)end
function f.Refresh(ac,ad)ac.options=L(ad or{})local ae,af,ag=ac:_deriveSelection(),#ac._optionFrames,#ac.options for ah=
1,math.min(af,ag)do ac:_rebindOption(ac._optionFrames[ah],ac.options[ah],ah)end for ah=af+1,ag do local ai=ac.
_buildOption(ac.options[ah])ai.frame.LayoutOrder=ah table.insert(ac._optionFrames,ai)end if ag<af then ac:
_destroyOptionsFrom(ag+1)end for ah,ai in ac._optionFrames do ac._renderOptionState(ai,false)end ac.
_updateSelectedLabel()ac:_applyFilter(if ac._searchOpen then ac.searchInput.Text else'')if ae then ac.window:
_runGuarded(ac,ac.callback,ac:_callbackValue())ac.window:_persist(ac)end end function f.Add(ac,ad)if typeof(ad)~=
'string'or ad==''then return end if table.find(ac.options,ad)then return end table.insert(ac.options,ad)local ae=ac.
_buildOption(ad)table.insert(ac._optionFrames,ae)local af=ac:_deriveSelection()if ac._isOpen then ac._renderOptionState(
ae,true)end ac:_applyFilter(if ac._searchOpen then ac.searchInput.Text else'')if af then ac._updateSelectedLabel()ac.
window:_runGuarded(ac,ac.callback,ac:_callbackValue())ac.window:_persist(ac)end end function f.Remove(ac,ad)local ae=
table.find(ac.options,ad)if not ae then return end table.remove(ac.options,ae)for af,ag in ac._optionFrames do if ag.
name==ad then ac:_destroyOption(ag)table.remove(ac._optionFrames,af)ac:_reindexOptions()break end end if ac.
_desiredValue then local af=table.find(ac._desiredValue,ad)if af then table.remove(ac._desiredValue,af)end end local af=
table.find(ac.value,ad)if af then table.remove(ac.value,af)ac._updateSelectedLabel()ac.window:_runGuarded(ac,ac.callback
,ac:_callbackValue())ac.window:_persist(ac)end ac:_applyFilter(if ac._searchOpen then ac.searchInput.Text else'')end
function f.Set(ac,ad,ae)local af=M(ad,ac.multiSelect)ac._desiredValue=af ac.value=N(af,ac.options)for ag,ah in ac.
_optionFrames do ac._renderOptionState(ah,true)end ac._updateSelectedLabel()if not ae then ac.window:_runGuarded(ac,ac.
callback,ac:_callbackValue())ac.window:_persist(ac)end end function f._setShown(ac,ad,ae)local af=ac.window af:_reveal(
ac.stroke,{Transparency=if ad then af.theme.ElementStrokeTransparency else 1},ae)af:_reveal(ac.title,{TextTransparency=
if ad then 0 else 1},ae)af:_reveal(ac.top,{BackgroundTransparency=if ad then(af.theme.ElementTransparency or 0)else 1},
ae)if ac.iconLabel then af:_reveal(ac.iconLabel,{ImageTransparency=if ad then 0 else 1},ae)end if ac.descriptor then af:
_reveal(ac.descriptor.titleLabel,{TextTransparency=if ad then 0.7 else 1},ae)end af:_reveal(ac.selectedLabel,{
TextTransparency=if ad then 0.5 else 1},ae)af:_reveal(ac.chevron,{ImageTransparency=if ad then 0.5 else 1},ae)if not ad
and ac._isOpen then ac:_close()end end function f.MoveTo(ac,ad)ac.tab:_moveElement(ac,ad)end function f.MoveToTop(ac)ac.
tab:_moveElement(ac,1)end function f.MoveToBottom(ac)ac.tab:_moveElement(ac,#ac.tab.elements)end function f.MoveUp(ac)
local ad=table.find(ac.tab.elements,ac)if ad then ac.tab:_moveElement(ac,ad-1)end end function f.MoveDown(ac)local ad=
table.find(ac.tab.elements,ac)if ad then ac.tab:_moveElement(ac,ad+1)end end o(f)return f end)()end,[13]=function()local
aa,ab,ac=a(13)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Group'local af,ag,ah,ai,b,c=ac(ab.Parent.
Parent.utility.moveable),ac(ab.Parent.Parent.utility.log),ac(ab.Parent.Parent.utility.ordering),ac(ab.Parent.Parent.
utility.pageHeading),8,{button=true,toggle=true,stat=true,slider=true}function ae.new(d,e)e=if typeof(e)=='table'then e
else{}local f=string.lower(e.direction or e.Direction or'row')local g=f=='column'or f=='vertical'local h=not g local i=
if h then Enum.FillDirection.Horizontal else Enum.FillDirection.Vertical local j,k=setmetatable({tab=assert(d,
'Missing argument #1 (Tab expected)'),window=d.window,direction=i,compact=h,forgetState=d.forgetState,elements={}},ae),d
.direction==Enum.FillDirection.Horizontal j.main=j.window:Create('Frame',{Name='Group',BackgroundTransparency=1,
BorderSizePixel=0,AutomaticSize=Enum.AutomaticSize.Y,Size=if h then UDim2.new(1,-20,0,0)else UDim2.new(1,0,0,0),Parent=j
.tab.tabPage})if k then j.main.Size=UDim2.new(0,0,0,0)j.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent
=j.main})end j.tabPage=j.main j.layout=j.window:Create('UIListLayout',{FillDirection=i,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,b),VerticalAlignment=if h then Enum.VerticalAlignment.Center else Enum.VerticalAlignment.
Top,HorizontalAlignment=if h then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Center,Parent=j.main})
return j end function ae._add(d,e,f)if d.compact and not c[e]then ag.warn(`Rayfield: a row only holds compact elements (button/toggle/stat/slider), ignoring '{
e}'. Use a column for it.`)return nil end local g=ac(ab.Parent[e]).new(d,f)ai.collapse(d,g)table.insert(d.elements,g)ah(
g,#d.elements*10)d.window:_restoreLate(g)if d.compact then d:_wrapChild(g)end d:_reflowRow()if not d.window.hidden then
g:_setShown(true,true)end return g end function ae._reflowRow(d)if d.direction~=Enum.FillDirection.Horizontal then
return end local e=#d.elements>0 for f,g in d.elements do if g.__type~='Group'then e=false break end end d.layout.
Padding=if e then UDim.new(0,-10)else UDim.new(0,b)end function ae._wrapChild(d,e)d.layout.Wraps=true d.layout.
HorizontalFlex=Enum.UIFlexAlignment.Fill e._widthManaged=true local f=if e._minWidth then e:_minWidth()else 0 if f>0
then e.main.AutomaticSize=Enum.AutomaticSize.None e.main.Size=UDim2.new(0,f,e.main.Size.Y.Scale,e.main.Size.Y.Offset)end
end function ae.CreateButton(d,e)return d:_add('button',e)end function ae.CreateToggle(d,e)return d:_add('toggle',e)end
function ae.CreateSwitch(d,e)return d:_add('toggle',e)end function ae.CreateStat(d,e)return d:_add('stat',e)end function
ae.CreateSlider(d,e)return d:_add('slider',e)end function ae.CreateDropdown(d,e)return d:_add('dropdown',e)end function
ae.CreateSection(d,e)return d:_add('section',e)end function ae.CreateText(d,e)return d:_add('text',e)end function ae.
CreateDivider(d,e)return d:_add('divider',e)end function ae._addGroup(d,e)e=if typeof(e)=='table'then table.clone(e)else
{}if d.direction==Enum.FillDirection.Horizontal then d.layout.VerticalAlignment=Enum.VerticalAlignment.Top if d.tab.
direction~=Enum.FillDirection.Horizontal then d.main.Size=UDim2.new(1,0,0,0)end end local f=ae.new(d,e)table.insert(d.
elements,f)f.main.LayoutOrder=#d.elements*10 d:_reflowRow()return f end function ae.CreateGroup(d,e)return d:_addGroup(e
)end function ae._moveElement(d,e,f)local g=table.find(d.elements,e)if not g then return end table.remove(d.elements,g)f
=math.clamp(f,1,#d.elements+1)table.insert(d.elements,f,e)for h,i in d.elements do ah(i,h*10)end end function ae.
_setShown(d,e,f)for g,h in d.elements do h:_setShown(e,f)end end function ae._refreshTheme(d)for e,f in d.elements do if
f._refreshTheme then f:_refreshTheme()end end end af(ae)return ae end)()end,[14]=function()local aa,ab,ac=a(14)local ad
return(function(...)local ae={}ae.__index=ae ae.__type='Input'local af=ab.Parent.Parent.utility local ag,ah,ai,b,c,d,e=
ac(af.variables),ac(af.functions),ac(af.moveable),ac(af.lockable),ac(af.locale),ac(af.constants),ac(af.HapticEngine)
local f,g=d.pillResizeInfo,TweenInfo.new(0.15,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)local function h(i)local j
,k=i:match'^([%d%.%-]+)%^([%d%.%-]+)$'if j and k then local l,m=tonumber(j),tonumber(k)if l and m then return l^m end
end return tonumber(i)end function ae.new(i,j)j=if typeof(j)=='table'then j else{}local k=setmetatable({tab=assert(i,
'Missing argument #1 (Tab expected)'),window=i.window,name=j.name or j.Name or'Input',icon=j.icon or j.Icon,description=
j.description or j.Description,forgetState=j.forgetState or j.ForgetState or i.forgetState,placeholder=j.placeholder or
j.Placeholder or'',numeric=j.numeric or j.Numeric or false,clearOnFocus=j.clearOnFocus or j.ClearOnFocus or false,
callback=j.callback or j.Callback or function()end},ae)k.value=tostring(j.value or j.Value or j.currentValue or j.
CurrentValue or'')k.flag=j.flag or j.Flag or(not k.forgetState and ah.deriveFlagFromName(k.name)or nil)k.window:
_registerControl(k)k.main=k.window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=k.name,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=k.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})k.stroke=k.window:StyleElementBody(k.main)k.hoverOverlay=k.window:CreateHoverOverlay(k.main)k.
container=k.window:Create('Frame',{Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,
0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=k.main})k.window:Create('UIListLayout',{Padding=UDim.
new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Parent=k.container}
)if k.icon then k.iconLabel=k.window:Create('ImageLabel',{Image=k.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=k.container},{ImageColor3='ContentColor'})end k.title=k.
window:Create('TextLabel',{Text=c.t(k.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=k.container},{TextColor3='ContentColor',FontFace='Font'})k.box=k.window:Create('Frame',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-7,0,20),Size=UDim2.fromOffset(85,30),BorderSizePixel=0,
BackgroundTransparency=1,Parent=k.main},{BackgroundColor3='FieldBackground'})k.window:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=k.box})k.boxStroke=k.window:Create('UIStroke',{Transparency=1,Parent=k.box},{Color='SurfaceStroke'}
)k.glow=k.window:CreateGlow(k.box,'FieldGlow',20,1)k._glowIdle=1 k.input=k.window:Create('TextBox',{Text=k.value,
PlaceholderText=c.t(k.placeholder),Size=UDim2.new(1,-15,0,15),Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(
0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=
Enum.TextTruncate.AtEnd,ClearTextOnFocus=k.clearOnFocus,TextTransparency=1,Parent=k.box},{TextColor3='ContentColor',
FontFace='Font',PlaceholderColor3='PlaceholderColor'})k.window:ConnectFor(k,k.input:GetPropertyChangedSignal'Text',
function()if k.numeric then local l=(k.input.Text:gsub('[^%d%.%-eE%^]',''))if l~=k.input.Text then k.input.Text=l return
end end k:_sizeBox(true)end)k.window:ConnectFor(k,k.input.Focused,function()ag.tweenService:Create(k.input,g,{
TextTransparency=0}):Play()end)k.window:ConnectFor(k,k.input.FocusLost,function()ag.tweenService:Create(k.input,g,{
TextTransparency=0.6}):Play()if k.clearOnFocus and k.input.Text==''and k.value~=''then k.input.Text=k.value return end
if k.input.Text==k.value then return end k.window:_siaUsed(k,'submit')k:_commit(k.input.Text)end)k.window:
_wireElementHover(k)if k.description then k.descriptor=ac(ab.Parent.descriptor).new(k.tab,{description=k.description})
end k:_sizeBox(false)return k end function ae._sizeBox(i,j)local k=i.input.Text~=''and i.input.Text or i.placeholder
local l=math.clamp(ah.textWidth(i.window.theme.Font,15,k)+30,70,220)if j then ag.tweenService:Create(i.box,f,{Size=UDim2
.fromOffset(l,30)}):Play()else i.box.Size=UDim2.fromOffset(l,30)end end function ae._commit(i,j,k)j=tostring(j)if i.
numeric then local l=h(j)if not l or l~=l or l==math.huge or l==-math.huge then if i.input.Text~=i.value then i.input.
Text=i.value end return end j=tostring(l)end local l=j~=i.value i.value=j if i.input.Text~=j then i.input.Text=j end if
not k then i.window:_runGuarded(i,i.callback,j)i.window:_persist(i)if l and not i.window._loading then e.click()i.window
:_flashResult(i,true)end end end function ae.Set(i,j,k)i:_commit(j,k)end function ae._setShown(i,j,k)local l=i.window if
j then l:_revealCommon(i,k)l:_reveal(i.box,{BackgroundTransparency=l.theme.FieldTransparency},k)l:_reveal(i.boxStroke,{
Transparency=0.85},k)l:_reveal(i.input,{TextTransparency=0.6},k)else l:_hideCommon(i,k)l:_reveal(i.box,{
BackgroundTransparency=1},k)l:_reveal(i.boxStroke,{Transparency=1},k)l:_reveal(i.input,{TextTransparency=1},k)end end
function ae._refreshTheme(i)ag.tweenService:Create(i.box,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.
Out),{BackgroundTransparency=i.window.theme.FieldTransparency}):Play()end ai(ae)b(ae)return ae end)()end,[15]=function()
local aa,ab,ac=a(15)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Keybind'local af=ab.Parent.Parent.
utility local ag,ah,ai,b,c,d,e,f,g=ac(af.variables),ac(af.functions),ac(af.moveable),ac(af.lockable),ac(af.locale),ac(af
.constants),ac(af.HapticEngine),ac(af.enums),ac(af.log)local h,i,j=d.pillResizeInfo,TweenInfo.new(0.25,Enum.EasingStyle.
Quint,Enum.EasingDirection.Out),{[Enum.UserInputType.MouseButton1]='MB1',[Enum.UserInputType.MouseButton2]='MB2',[Enum.
UserInputType.MouseButton3]='MB3'}local function k(l)if typeof(l)~='EnumItem'or l==Enum.KeyCode.Unknown then return
'None'end return j[l]or l.Name end local function l(m)if typeof(m)=='EnumItem'then return m end if type(m)=='string'then
local n,o=pcall(function()return Enum.KeyCode[m]end)if n and o then return o end local p,q=pcall(function()return Enum.
UserInputType[m]end)if p and q and j[q]then return q end end return Enum.KeyCode.Unknown end function ae.new(m,n)n=if
typeof(n)=='table'then n else{}local o=setmetatable({tab=assert(m,'Missing argument #1 (Tab expected)'),window=m.window,
name=n.name or n.Name or'Keybind',icon=n.icon or n.Icon,description=n.description or n.Description,forgetState=n.
forgetState or n.ForgetState or m.forgetState,isMenuToggle=n.isMenuToggle or n.IsMenuToggle or false,callback=n.callback
or n.Callback or function()end,onChanged=n.onChanged or n.OnChanged or function()end,hold=n.hold or n.Hold or false,
holdThreshold=n.holdThreshold or n.HoldThreshold or 0.2,recording=false},ae)o.value=l(n.value or n.Value or n.default or
n.Default)o.flag=n.flag or n.Flag or(not o.forgetState and ah.deriveFlagFromName(o.name)or nil)o.window:
_registerControl(o)o.main=o.window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=o.name,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=o.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})o.stroke=o.window:StyleElementBody(o.main)o.hoverOverlay=o.window:CreateHoverOverlay(o.main)o.
container=o.window:Create('Frame',{Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,
0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=o.main})o.window:Create('UIListLayout',{Padding=UDim.
new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Parent=o.container}
)if o.icon then o.iconLabel=o.window:Create('ImageLabel',{Image=o.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=o.container},{ImageColor3='ContentColor'})end o.title=o.
window:Create('TextLabel',{Text=c.t(o.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=o.container},{TextColor3='ContentColor',FontFace='Font'})o.box=o.window:Create('TextButton',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-7,0,20),Size=UDim2.fromOffset(40,30),AutoButtonColor=false,Text='',
BorderSizePixel=0,BackgroundTransparency=1,Parent=o.main},{BackgroundColor3='FieldBackground'})o.window:Create(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=o.box})o.boxStroke=o.window:Create('UIStroke',{Transparency=1,Parent=o.box
},{Color='SurfaceStroke'})o.glow=o.window:CreateGlow(o.box,'FieldGlow',20,1)o._glowIdle=0.9 o.keyLabel=o.window:Create(
'TextLabel',{Text=k(o.value),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,
TextXAlignment=Enum.TextXAlignment.Center,ZIndex=2,TextTransparency=1,Parent=o.box},{TextColor3='ContentColor',FontFace=
'Font'})o.window:ConnectFor(o,o.box.MouseButton1Click,function()e.click()if o.recording then o:_stopRecording()else o:
_startRecording()end end)o.window:ConnectFor(o,ag.userInputService.InputBegan,function(p,q)if q then return end if o.
recording then o:_capture(p)return end if o.window._recordingKeybind then return end if o:_matches(p)then if o.hold then
o.window:_siaUsed(o,'press')o:_beginHold(p)else o.window:_runGuarded(o,o.callback,o.value)end end end)o.window:
_wireElementHover(o)if o.description then o.descriptor=ac(ab.Parent.descriptor).new(o.tab,{description=o.description})
end o:_sizeBox(false)return o end function ae._sizeBox(m,n)local o=math.clamp(ah.textWidth(m.window.theme.Font,15,m.
keyLabel.Text)+28,40,200)if n then ag.tweenService:Create(m.box,h,{Size=UDim2.fromOffset(o,30)}):Play()else m.box.Size=
UDim2.fromOffset(o,30)end end function ae._startRecording(m)local n=m.window._recordingKeybind if n and n~=m then n:
_stopRecording()end m.recording=true m.window._recordingKeybind=m m.keyLabel.Text=c.resolve'Recording'm:_sizeBox(true)ag
.tweenService:Create(m.glow,i,{Transparency=0.7}):Play()ag.tweenService:Create(m.keyLabel,i,{TextTransparency=0}):Play()
end function ae._stopRecording(m)m.recording=false if m.window._recordingKeybind==m then local n=m.window task.defer(
function()if n._recordingKeybind==m then n._recordingKeybind=nil end end)end m.keyLabel.Text=k(m.value)m:_sizeBox(true)
ag.tweenService:Create(m.glow,i,{Transparency=0.9}):Play()ag.tweenService:Create(m.keyLabel,i,{TextTransparency=0.6}):
Play()end function ae._capture(m,n)local o if n.UserInputType==Enum.UserInputType.Keyboard then if n.KeyCode==Enum.
KeyCode.Escape then m:_stopRecording()return end if n.KeyCode==Enum.KeyCode.Backspace then m:_bind(Enum.KeyCode.Unknown)
return end o=n.KeyCode elseif n.UserInputType==Enum.UserInputType.MouseButton2 or n.UserInputType==Enum.UserInputType.
MouseButton3 then o=n.UserInputType end if not o then return end if m.isMenuToggle then local p=m.window:_keybindUsing(o
,m)if p then m.window:Notify{title=c.resolve'Keybind unavailable',content=string.format(c.resolve
'%s is bound to %s. Kept %s.',k(o),p.name,k(m.value))}m:_stopRecording()m.window:_flashResult(m,false)return end elseif
o==m.window.settings.toggleKeybind then m.window:Notify{title=c.resolve'Keybind unavailable',content=string.format(c.
resolve'%s is the menu toggle key. Kept %s.',k(o),k(m.value))}m:_stopRecording()m.window:_flashResult(m,false)return end
m:_bind(o)end function ae._bind(m,n)m.window:_siaUsed(m,'bind')m.value=n m:_stopRecording()m.window:_runGuarded(m,m.
onChanged,n)m.window:_persist(m)m.window:_flashResult(m,true)end function ae._matches(m,n)local o=m.value if typeof(o)~=
'EnumItem'or o==Enum.KeyCode.Unknown then return false end if o.EnumType==Enum.KeyCode then return n.KeyCode==o elseif o
.EnumType==Enum.UserInputType then return n.UserInputType==o end return false end function ae._beginHold(m,n)if m.
_holding or m._holdPress then return end local o={}m._holdPress=o local p,q=n.KeyCode,n.UserInputType task.delay(m.
holdThreshold,function()if m._holdPress~=o then return end m._holding=true m.window:_runGuarded(m,m.callback,true)end)
local r r=m.window:ConnectFor(m,ag.userInputService.InputEnded,function(s)local t=if p~=Enum.KeyCode.Unknown then s.
KeyCode==p else s.UserInputType==q if not t then return end if m.connections then local u=table.find(m.connections,r)if
u then table.remove(m.connections,u)end end m.window:Disconnect(r)if m._holdPress==o then m._holdPress=nil end if m.
_holding then m._holding=false m.window:_runGuarded(m,m.callback,false)end end)end function ae.Set(m,n,o)local p=l(n)if
p~=Enum.KeyCode.Unknown then if m.isMenuToggle then local q=m.window:_keybindUsing(p,m)if q then g.warn('Rayfield: '..k(
p).." is bound to '"..tostring(q.name).."'; kept "..k(m.value))return end elseif p==m.window.settings.toggleKeybind then
g.warn('Rayfield: '..k(p)..' is the menu toggle key; kept '..k(m.value))return end end m.value=p if m.recording then m:
_stopRecording()else m.keyLabel.Text=k(m.value)m:_sizeBox(true)end if not o then m.window:_runGuarded(m,m.onChanged,m.
value)m.window:_persist(m)end end function ae._serialize(m)return{tostring(m.value.EnumType),m.value.Value}end function
ae._deserialize(m,n)local o=tostring(n[1]):gsub('^Enum%.','')local p,q=pcall(function()return Enum[o]end)if not p or not
q then return end local r=f.itemFromValue(q,n[2])if r then m:Set(r)end end function ae._setShown(m,n,o)local p=m.window
if n then p:_revealCommon(m,o)p:_reveal(m.box,{BackgroundTransparency=p.theme.FieldTransparency},o)p:_reveal(m.boxStroke
,{Transparency=0.85},o)p:_reveal(m.keyLabel,{TextTransparency=0.6},o)p:_reveal(m.glow,{Transparency=0.9},o)else p:
_hideCommon(m,o)p:_reveal(m.box,{BackgroundTransparency=1},o)p:_reveal(m.boxStroke,{Transparency=1},o)p:_reveal(m.
keyLabel,{TextTransparency=1},o)p:_reveal(m.glow,{Transparency=1},o)end end function ae._refreshTheme(m)ag.tweenService:
Create(m.box,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=m.window.theme.
FieldTransparency}):Play()end ai(ae)b(ae)return ae end)()end,[16]=function()local aa,ab,ac=a(16)local ad return(function
(...)local ae={}ae.__index=ae ae.__type='Notification'local af=ab.Parent.Parent.utility local ag,ah,ai,b,c,d,e,f,g,h,i,j
,k=ac(af.variables),ac(af.functions),ac(af.constants),ac(af.HapticEngine),TweenInfo.new(0.6,Enum.EasingStyle.Exponential
,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),TweenInfo.new(0.9,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),UDim2.new(0.5,360,0.5,0),
UDim2.new(0.5,0,0.5,0),6,8 local function l(m)return math.clamp(#m*0.06+3,3,9)end function ae.new(m,n)n=if typeof(n)==
'table'then n else{}local o=setmetatable({window=assert(m,'Missing argument #1 (Window expected)'),title=n.title or n.
Title or'Notification',content=n.content or n.Content or'',icon=n.icon or n.Icon,_hovered=false,_dismissed=false},ae)o.
duration=n.duration or n.Duration or l(o.content)local p=o.icon~=nil and o.icon~=0 and o.icon~=''o.main=o.window:Create(
'Frame',{Name='Notification',BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),BorderSizePixel=0,ZIndex=ai.zIndex.
notification,Parent=o.window.notifications})o.window:Create('UIPadding',{PaddingTop=UDim.new(0,k),Parent=o.main})o.body=
o.window:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),Size=UDim2.new(1,0,1,0),Position=h,AnchorPoint=
Vector2.new(0.5,0.5),Active=true,BorderSizePixel=0,ZIndex=ai.zIndex.notification,BackgroundTransparency=1,Parent=o.main}
)o.window:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),Parent=o.body},{Color={'WindowColor',ah.
toColorSequence}})o.window:Create('UICorner',{Parent=o.body},{CornerRadius='CornerRoundness'})o.stroke=o.window:Create(
'UIStroke',{Transparency=1,Parent=o.body},{Color='SurfaceStroke'})o.shadow=o.window:CreateGlow(o.body,'ShadowColor',20,1
)o.window:Create('UIPadding',{PaddingLeft=UDim.new(0,20),PaddingRight=UDim.new(0,20),Parent=o.body})o.window:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,14),Parent=o.
body})if p then o.iconLabel=o.window:Create('ImageLabel',{Image=o.icon,Size=UDim2.fromOffset(24,24),
BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ZIndex=ai.zIndex.notification,ImageTransparency=1,Parent=o.body
},{ImageColor3='ContentColor'})end o.container=o.window:Create('Frame',{Size=UDim2.fromOffset(p and 222 or 260,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=2,ZIndex=ai.zIndex.
notification,Parent=o.body})o.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,4),Parent=o.container})o.titleLabel=o.window:Create('TextLabel',{Text=o.title,
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,TextSize=16,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=ai.zIndex.notification,TextTransparency=1,Parent=o.
container},{TextColor3='ContentColor',FontFace='TitleFont'})if o.content~=''then o.descriptionLabel=o.window:Create(
'TextLabel',{Text=o.content,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,TextSize
=15,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,ZIndex
=ai.zIndex.notification,TextTransparency=1,Parent=o.container},{TextColor3='ContentColor',FontFace='Font'})end o.window.
_notificationCount=(o.window._notificationCount or 0)+1 o.main.LayoutOrder=o.window._notificationCount local q=o.window.
_liveNotifications if not q then q={}o.window._liveNotifications=q end table.insert(q,o)while#q>j do local r=table.
remove(q,1)if r and r~=o then task.spawn(r._dismiss,r)end end o._connections={o.window:Connect(o.body.MouseEnter,
function()o._hovered=true end),o.window:Connect(o.body.MouseLeave,function()o._hovered=false end),o.window:Connect(o.
body.InputBegan,function(r)if r.UserInputType==Enum.UserInputType.MouseButton1 or r.UserInputType==Enum.UserInputType.
Touch then o:_dismiss()end end)}task.spawn(function()o:_show()end)return o end function ae._measure(m)local n=m.
iconLabel and 222 or 260 local o=ah.textHeight(m.window.theme.TitleFont,16,m.title,n)if m.descriptionLabel then o=o+4+ah
.textHeight(m.window.theme.Font,15,m.content,n)end return math.max(o,m.iconLabel and 24 or 0)+28 end function ae._show(m
)local n=m:_measure()+k if m._dismissed or not m.main.Parent then return end b.notify()ag.tweenService:Create(m.main,c,{
Size=UDim2.new(1,0,0,n)}):Play()ag.tweenService:Create(m.body,f,{Position=i}):Play()ag.tweenService:Create(m.body,d,{
BackgroundTransparency=0}):Play()ag.tweenService:Create(m.titleLabel,e,{TextTransparency=0}):Play()ag.tweenService:
Create(m.stroke,d,{Transparency=0.95}):Play()ag.tweenService:Create(m.shadow,e,{Transparency=0.6}):Play()task.wait(0.05)
if m._dismissed or not m.main.Parent then return end if m.iconLabel then ag.tweenService:Create(m.iconLabel,e,{
ImageTransparency=0}):Play()end task.wait(0.05)if m._dismissed or not m.main.Parent then return end if m.
descriptionLabel then ag.tweenService:Create(m.descriptionLabel,e,{TextTransparency=0.35}):Play()end local o=0 while o<m
.duration and not m._dismissed and m.main.Parent do local p=task.wait()if not m._hovered then o+=p end end m:_dismiss()
end function ae._dismiss(m)if m._dismissed then return end m._dismissed=true local n=m.window._liveNotifications local o
=n and table.find(n,m)if n and o then table.remove(n,o)end if not m.main.Parent then return end ag.tweenService:Create(m
.body,d,{BackgroundTransparency=1}):Play()ag.tweenService:Create(m.stroke,d,{Transparency=1}):Play()ag.tweenService:
Create(m.shadow,e,{Transparency=1}):Play()ag.tweenService:Create(m.titleLabel,e,{TextTransparency=1}):Play()if m.
descriptionLabel then ag.tweenService:Create(m.descriptionLabel,e,{TextTransparency=1}):Play()end if m.iconLabel then ag
.tweenService:Create(m.iconLabel,e,{ImageTransparency=1}):Play()end ag.tweenService:Create(m.body,g,{Size=UDim2.new(1,-
90,1,0)}):Play()local p=ag.tweenService:Create(m.main,g,{Size=UDim2.new(1,0,0,0)})p:Play()p.Completed:Wait()if not m.
main.Parent then return end for q,r in m._connections do m.window:Disconnect(r)end m.window:DestroySubtree(m.main)end
return ae end)()end,[17]=function()local aa,ab,ac=a(17)local ad return(function(...)local ae={}ae.__index=ae ae.__type=
'Popup'local af=ab.Parent.Parent.utility local ag,ah,ai,b,c,d,e,f,g,h,i,j,k,l,m=ac(af.variables),ac(af.functions),ac(af.
constants),ac(af.locale),ac(af.log),ac(af.HapticEngine),TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.
Out),400,22,24,22,16 local n,o,p,q,r,s,t,u=i-j*2,18,14,15,16,12,300,4 local v,w,x,y,z,A,B,C,D,E,F,G,H,I,J,K=n,16,13,20,
10,15,14,8,10,40,8,UDim.new(1,0),16,0.5,{}local function L()for M=#J,1,-1 do local N=J[M]if N._closed or not N.screenGui
.Parent then table.remove(J,M)end end end local function M(N)L()return J[#J]==N end function ae.new(N,O)O=if typeof(O)==
'table'then O else{}local P=setmetatable({window=assert(N,'Missing argument #1 (Window expected)'),title=O.title or O.
Title or'Popup',subtitle=O.subtitle or O.Subtitle,content=O.content or O.Content,icon=O.icon or O.Icon,boxes=O.boxes or
O.Boxes,options=O.options or O.Options,dismissable=if O.dismissable~=nil then O.dismissable elseif O.Dismissable~=nil
then O.Dismissable else true,_reveal={},_connections={},_closed=false},ae)if not P.options or#P.options==0 then P.
options={{text='Okay'}}end P:_build()L()table.insert(J,P)task.spawn(function()P:_show()end)return P end function ae.
_fade(N,O,P,Q)table.insert(N._reveal,{instance=O,prop=P,to=Q})return O end function ae._build(N)local O,P=N.window,N.
icon~=nil and N.icon~=0 and N.icon~=''N.screenGui=O:Create('ScreenGui',{Name=ag.httpService:GenerateGUID(false),
IgnoreGuiInset=true,ResetOnSpawn=false,Enabled=true,DisplayOrder=ai.displayOrder.popup,ZIndexBehavior=Enum.
ZIndexBehavior.Global,Parent=ag.guiContainer})N.backdrop=O:Create('Frame',{Name='Backdrop',BackgroundColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(1,1),Active=true,BackgroundTransparency=1,Parent=N.screenGui})N:
_fade(N.backdrop,'BackgroundTransparency',I)N.card=O:Create('Frame',{Name='Card',BackgroundColor3=Color3.fromRGB(255,255
,255),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,14),Size=UDim2.fromOffset(i,0),AutomaticSize=Enum.
AutomaticSize.Y,Active=true,BorderSizePixel=0,BackgroundTransparency=1,Parent=N.screenGui})N:_fade(N.card,
'BackgroundTransparency',0)O:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),Parent=N.card},{Color={
'WindowColor',ah.toColorSequence}})O:Create('UICorner',{Parent=N.card},{CornerRadius='CornerRoundness'})N.cardStroke=O:
Create('UIStroke',{Transparency=1,Parent=N.card},{Color='SurfaceStroke'})N:_fade(N.cardStroke,'Transparency',0.95)N.
cardShadow=O:CreateGlow(N.card,'ShadowColor',26,1)N:_fade(N.cardShadow,'Transparency',0.55)O:Create('UIPadding',{
PaddingLeft=UDim.new(0,j),PaddingRight=UDim.new(0,j),PaddingTop=UDim.new(0,k),PaddingBottom=UDim.new(0,l),Parent=N.card}
)O:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,HorizontalAlignment=Enum.HorizontalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,m),Parent=N.card})local Q=N:_measureHeader(P)N:_buildHeader(P,Q)
local R=N:_buildContent()N:_buildFooter()local S=2+(R>0 and 1 or 0)local T=k+Q+R+E+l+m*(S-1)N.card.Size=UDim2.
fromOffset(i,T)N.card.AutomaticSize=Enum.AutomaticSize.None if N.dismissable then table.insert(N._connections,O:Connect(
N.backdrop.InputBegan,function(U)if U.UserInputType==Enum.UserInputType.MouseButton1 or U.UserInputType==Enum.
UserInputType.Touch then N:Close()end end))table.insert(N._connections,O:Connect(ag.userInputService.InputBegan,function
(U,V)if not V and U.KeyCode==Enum.KeyCode.Escape and M(N)then if U==K then return end K=U N:Close()end end))end end
function ae._buildHeader(N,O,P)local Q=N.window local R=Q:Create('Frame',{Name='Header',BackgroundTransparency=1,Size=
UDim2.new(1,0,0,P),LayoutOrder=1,Parent=N.card})Q:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,s),Parent=R})if O then N:_fade(Q:Create('ImageLabel',{Image=N.icon,Size=UDim2.
fromOffset(r,r),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ImageTransparency=1,Parent=R},{ImageColor3=
'TitlingColor'}),'ImageTransparency',0)end local S=Q:Create('Frame',{Name='Text',BackgroundTransparency=1,Size=UDim2.
new(1,O and-(r+s)or 0,0,N._columnH),LayoutOrder=2,Parent=R})Q:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Vertical,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=S})N:_fade(Q:Create('TextLabel',{Text=b.t(N.
title),Size=UDim2.new(1,0,0,N._titleH),BackgroundTransparency=1,TextSize=o,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=S},{TextColor3='TitlingColor',FontFace='Font'}),
'TextTransparency',0)if N.subtitle and N.subtitle~=''then N:_fade(Q:Create('TextLabel',{Text=b.t(N.subtitle),Size=UDim2.
new(1,0,0,N._subH),BackgroundTransparency=1,TextSize=p,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
LayoutOrder=2,TextTransparency=1,Parent=S},{TextColor3='TitlingColor',FontFace='Font'}),'TextTransparency',0.55)end end
function ae._buildContent(N)if(not N.content or N.content=='')and(not N.boxes or#N.boxes==0)then return 0 end local O,P=
N.window,N.boxes and#N.boxes>0 local Q=if P then N:_measureBoxes()else N:_measureText()if not P and Q<=t then N:
_buildParagraph(N.card,UDim2.new(1,0,0,Q)).LayoutOrder=2 return Q end local R=math.min(Q,t)+u*2 local S=O:Create(
'ScrollingFrame',{Name='Content',BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,u*2,0,R),CanvasSize=UDim2.
new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=4,ScrollBarImageColor3=Color3.fromRGB(255,255,
255),ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=2,ScrollBarImageTransparency=1,Parent=N.card})N:_fade(S,
'ScrollBarImageTransparency',0.8)O:Create('UIPadding',{PaddingLeft=UDim.new(0,u),PaddingRight=UDim.new(0,u),PaddingTop=
UDim.new(0,u),PaddingBottom=UDim.new(0,u),Parent=S})if P then O:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Vertical,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,C),
Parent=S})for T,U in N.boxes do N:_buildBox(S,U,T)end else N:_buildParagraph(S,UDim2.fromOffset(v,Q))end return R end
function ae._buildParagraph(N,O,P)return N:_fade(N.window:Create('TextLabel',{Text=b.t(N.content),Size=P,
BackgroundTransparency=1,TextSize=q,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
TextWrapped=true,TextTransparency=1,Parent=O},{TextColor3='ContentColor',FontFace='Font'}),'TextTransparency',0.5)end
function ae._buildBox(N,O,P,Q)local R=N.window P=if typeof(P)=='table'then P else{title=tostring(P)}local S,T,U,V,W=P.
icon~=nil and P.icon~=0 and P.icon~='',N:_measureBox(P)local X=R:Create('Frame',{Name='Box',BackgroundColor3=Color3.
fromRGB(255,255,255),BorderSizePixel=0,Size=UDim2.new(1,-D,0,T),LayoutOrder=Q,BackgroundTransparency=1,Parent=O})N:
_fade(X,'BackgroundTransparency',0)local Y=R:StyleElementPanel(X)N:_fade(Y,'Transparency',R.theme.
ElementStrokeTransparency)R:Create('UIPadding',{PaddingLeft=UDim.new(0,w),PaddingRight=UDim.new(0,w),PaddingTop=UDim.
new(0,x),PaddingBottom=UDim.new(0,x),Parent=X})R:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,z),Parent=X})if S then N:_fade(R:Create('ImageLabel',{Image=P.icon,Size=UDim2.
fromOffset(y,y),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ImageTransparency=1,Parent=X},{ImageColor3=
'ContentColor'}),'ImageTransparency',0)end local Z=R:Create('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,S and-(y+
z)or 0,0,W),LayoutOrder=2,Parent=X})R:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=Z})N:_fade(R:Create('TextLabel',{Text=b.t(P.title or P.Title or''),
Size=UDim2.new(1,0,0,U),BackgroundTransparency=1,TextSize=A,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
LayoutOrder=1,TextTransparency=1,Parent=Z},{TextColor3='ContentColor',FontFace='TitleFont'}),'TextTransparency',0)local
_=P.description or P.Description if _ and _~=''then N:_fade(R:Create('TextLabel',{Text=b.t(_),Size=UDim2.new(1,0,0,V),
BackgroundTransparency=1,TextSize=B,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
TextWrapped=true,LayoutOrder=2,TextTransparency=1,Parent=Z},{TextColor3='ContentColor',FontFace='Font'}),
'TextTransparency',0.65)end end function ae._buildFooter(N)local O=N.window local P=O:Create('Frame',{Name='Footer',
BackgroundTransparency=1,Size=UDim2.new(1,0,0,E),LayoutOrder=3,Parent=N.card})O:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.Fill,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,F),Parent=P})for Q,R in N.options do N:_buildButton(P,R,Q)end end function ae._buildButton(N,O,P,Q)local R=N.
window P=if typeof(P)=='table'then P else{text=tostring(P)}local S,T,U,V,W,X,Y=P.style or P.Style or'neutral',P.text or
P.Text or P.name or P.Name or'Okay',P.callback or P.Callback if S=='primary'then V,W,X,Y=R.theme.AccentColor,R.theme.
AccentStroke,R.theme.AccentStroke,0.1 elseif S=='danger'then V,W,X,Y=R.theme.ErrorColor,R.theme.ErrorStrokeColor,R.theme
.ErrorStrokeColor,0 else V,W,X,Y=R.theme.NeutralButton,R.theme.NeutralButtonHover,R.theme.NeutralButtonStroke,0.85 end
local Z=R:Create('Frame',{Name='Button',BackgroundColor3=V,BorderSizePixel=0,Size=UDim2.new(0,0,0,E),LayoutOrder=Q,
BackgroundTransparency=1,Parent=O})N:_fade(Z,'BackgroundTransparency',0)R:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.
Fill,Parent=Z})R:Create('UICorner',{CornerRadius=G,Parent=Z})local _=R:Create('UIStroke',{Color=X,Transparency=1,Parent=
Z})N:_fade(_,'Transparency',Y)N:_fade(R:Create('TextLabel',{Text=b.t(T),Size=UDim2.fromScale(1,1),BackgroundTransparency
=1,TextSize=H,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd,TextColor3=ah.contrastText(
V),TextTransparency=1,Parent=Z},{FontFace='Font'}),'TextTransparency',0)local aj,ak=R:Create('TextButton',{Text='',
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,ZIndex=2,Parent=Z}),TweenInfo.new(0.25,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out)table.insert(N._connections,R:Connect(aj.MouseEnter,function()if N._closed
then return end ag.tweenService:Create(Z,ak,{BackgroundColor3=W}):Play()end))table.insert(N._connections,R:Connect(aj.
MouseLeave,function()ag.tweenService:Create(Z,ak,{BackgroundColor3=V}):Play()end))table.insert(N._connections,R:Connect(
aj.MouseButton1Click,function()if N._closed then return end d.click()ag.tweenService:Create(_,ak,{Transparency=1}):Play(
)if U then task.spawn(function()local al,am=pcall(U)if not al then c.warn("Rayfield: popup button '"..T..
"' callback errored:")c.print(am)end end)end N:Close()end))end function ae._measureHeader(aj,ak)local al=n-(if ak then r
+s else 0)aj._titleH=ah.textHeight(aj.window.theme.Font,o,b.resolve(aj.title),al)aj._subH=if aj.subtitle and aj.subtitle
~=''then ah.textHeight(aj.window.theme.Font,p,b.resolve(aj.subtitle),al)else 0 aj._columnH=aj._titleH+(if aj._subH>0
then 3+aj._subH else 0)return math.max(aj._columnH,if ak then r else 0)end function ae._measureText(aj)return ah.
textHeight(aj.window.theme.Font,q,b.resolve(aj.content),v)end function ae._measureBox(aj,ak)ak=if typeof(ak)=='table'
then ak else{title=tostring(ak)}local al=ak.icon~=nil and ak.icon~=0 and ak.icon~=''local am=v-D-w*2-(if al then y+z
else 0)local N,O,P=ah.textHeight(aj.window.theme.TitleFont,A,b.resolve(ak.title or ak.Title or''),am),0,ak.description
or ak.Description if P and P~=''then O=ah.textHeight(aj.window.theme.Font,B,b.resolve(P),am)end local Q=N+(if O>0 then 3
+O else 0)local R=math.max(Q,if al then y else 0)+x*2 return R,N,O,Q end function ae._measureBoxes(aj)local ak=0 for al,
am in aj.boxes do ak+=(aj:_measureBox(am))if al<#aj.boxes then ak+=C end end return ak end function ae._show(aj)if not
aj.screenGui.Parent then return end d.notify()ag.tweenService:Create(aj.card,e,{Position=UDim2.new(0.5,0,0.5,0)}):Play()
for ak,al in aj._reveal do local am=if al.instance==aj.backdrop then h else f ag.tweenService:Create(al.instance,am,{[al
.prop]=al.to}):Play()end end function ae.Close(aj)if aj._closed then return end aj._closed=true local ak=table.find(J,aj
)if ak then table.remove(J,ak)end for al,am in aj._connections do aj.window:Disconnect(am)end aj._connections={}if not
aj.screenGui.Parent then return end ag.tweenService:Create(aj.card,g,{Position=UDim2.new(0.5,0,0.5,10)}):Play()for al,am
in aj._reveal do ag.tweenService:Create(am.instance,g,{[am.prop]=1}):Play()end task.delay(g.Time,function()aj.window:
DestroySubtree(aj.screenGui)end)end return ae end)()end,[18]=function()local aa,ab,ac=a(18)local ad return(function(...)
local ae={}ae.__index=ae ae.__type='Progress'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,
i=ac(af.variables),ac(af.functions),ac(af.moveable),ac(af.locale),60,8,20,6,6,16,14,0.4,TweenInfo.new(0.45,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),NumberSequence.new{NumberSequenceKeypoint.new(0,0.85),NumberSequenceKeypoint
.new(1,0)},0.9 local j=TweenInfo.new(i,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,-1,true)local function k(l:
unknown):number?local m=tonumber(l)if m==nil or m~=m or math.abs(m)==math.huge then return nil end return m end function
ae.new(l,m)m=if typeof(m)=='table'then m else{}local n=k(m.steps or m.Steps)n=if n and n>=2 then math.floor(n)else nil
local o=m.range or m.Range local p,q=k(o and o[1])or 0,k(o and o[2])or n or 1 if p>q then p,q=q,p end local r=
setmetatable({tab=assert(l,'Missing argument #1 (Tab expected)'),window=l.window,name=m.name or m.Name or'Progress',icon
=m.icon or m.Icon,description=m.description or m.Description,min=p,max=q,steps=n,value=0,text=m.text or m.Text,format=m.
format or m.Format,showValue=if m.showValue==nil then true else m.showValue==true,indeterminate=m.indeterminate or m.
Indeterminate or false},ae)r.value=r:_clamp(k(m.value or m.Value)or p)r:_build()if r.description then r.descriptor=ac(ab
.Parent.descriptor).new(r.tab,{description=r.description})end return r end function ae._clamp(l,m:number):number return
math.clamp(k(m)or l.min,l.min,l.max)end function ae._ratio(l):number local m=l.max-l.min if m<=0 then return 1 end
return(l.value-l.min)/m end function ae._filledSteps(l):number local m=l.steps::number return math.clamp(math.round(l:
_ratio()*m),0,m)end function ae._readout(l):string if l.text then return aj.resolve(l.text)end if l.format then local m,
n=pcall(l.format,l.value,l.min,l.max)if m and type(n)=='string'then return n end end if l.steps then return string.
format('%d/%d',l:_filledSteps(),l.steps)end return string.format('%d%%',math.round(l:_ratio()*100))end function ae.
_build(l)l.main=l.window:Create('Frame',{Size=UDim2.new(1,-20,0,ak),BorderSizePixel=0,Name=l.name,BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=l.tab.tabPage},{BackgroundTransparency='ElementTransparency'
})l.stroke=l.window:StyleElementBody(l.main)l.container=l.window:Create('Frame',{Size=UDim2.new(0,170,0,d),Position=
UDim2.new(0,am,0,20),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0,Parent=l.main})l.window:
Create('UIListLayout',{Padding=UDim.new(0,6),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=l
.container})if l.icon then l.iconLabel=l.window:Create('ImageLabel',{Image=l.icon,Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=l.container},{ImageColor3='ContentColor'})end l.
title=l.window:Create('TextLabel',{Text=aj.t(l.name),Size=UDim2.fromOffset(250,d),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=d,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=l.container},{TextColor3='ContentColor',FontFace='Font'})l.
readout=l.window:Create('TextLabel',{Text=l:_readout(),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-am,0,20),
Size=UDim2.fromOffset(50,e),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=e,
TextXAlignment=Enum.TextXAlignment.Right,Visible=l.showValue,TextTransparency=1,Parent=l.main},{TextColor3=
'ContentColor',FontFace='Font'})if l.steps then l:_buildSteps()return end l.track=l.window:Create('Frame',{AnchorPoint=
Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-16),Size=UDim2.new(1,-am*2,0,al),BorderSizePixel=0,BackgroundTransparency
=1,Parent=l.main},{BackgroundColor3='SliderBackground'})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=l.
track})l.fill=l.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromScale(0,0.5),Size=UDim2.
fromScale(if l.indeterminate then 0 else l:_ratio(),1),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
ZIndex=2,BackgroundTransparency=1,Parent=l.track})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=l.fill})
l.window:Create('UIGradient',{Offset=Vector2.new(0,0.5),Rotation=2,Transparency=h,Parent=l.fill},{Color={
'SliderProgress',ah.toColorSequence}})l.fillGlow=l.window:CreateGlow(l.fill,'AccentColor',20,1)if l.indeterminate then l
:_startSweep()end end function ae._buildSteps(l)local m=l.steps::number l.track=l.window:Create('Frame',{AnchorPoint=
Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-17),Size=UDim2.new(1,-am*2,0,b),BackgroundTransparency=1,BorderSizePixel=
0,Parent=l.main})l.window:Create('UIListLayout',{Padding=UDim.new(0,c),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=l.track})l.stepFrames={}for n=1,m do local o=l.window:Create('Frame',{Size=UDim2.new(1/m,-(
c*(m-1))/m,1,0),BorderSizePixel=0,LayoutOrder=n,BackgroundTransparency=1,Parent=l.track},{BackgroundColor3=
'SliderBackground'})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=o})local p=l.window:Create('Frame',{
Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency
=1,Parent=o})l.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=p})l.window:Create('UIGradient',{Rotation=90,
Parent=p},{Color={'SliderProgress',ah.toColorSequence}})table.insert(l.stepFrames,{segment=o,fill=p})end end function ae
._startSweep(l)if l._sweep or l.steps then return end l.fill.AnchorPoint=Vector2.new(0,0.5)l.fill.Position=UDim2.
fromScale(0,0.5)l.fill.Size=UDim2.fromScale(0,1)l._sweep=ag.tweenService:Create(l.fill,j,{Size=UDim2.fromScale(1,1)})l.
_sweep:Play()end function ae._stopSweep(l)if not l._sweep then return end l._sweep:Cancel()l._sweep=nil l.fill.
AnchorPoint=Vector2.new(0,0.5)l.fill.Position=UDim2.fromScale(0,0.5)end function ae._render(l,m:boolean?)l.readout.Text=
l:_readout()if l.steps then if not l._shown then return end local n=l:_filledSteps()for o,p in l.stepFrames do local q=
if o<=n then 0 else 1 if m==false then p.fill.BackgroundTransparency=q else ag.tweenService:Create(p.fill,g,{
BackgroundTransparency=q}):Play()end end return end local n=UDim2.fromScale(l:_ratio(),1)if m==false then l.fill.Size=n
else ag.tweenService:Create(l.fill,g,{Size=n}):Play()end end function ae.Set(l,m)l.value=l:_clamp(m)if l.indeterminate
then l.indeterminate=false l:_stopSweep()end l:_render()end function ae.Get(l):number return l.value end function ae.
GetPercentage(l):number return l:_ratio()end function ae.SetRange(l,m,n)m=k(m)or l.min n=k(n)or l.max if m>n then m,n=n,
m end l.min,l.max=m,n l.value=l:_clamp(l.value)l:_render()end function ae.SetText(l,m)l.text=m l.readout.Text=l:
_readout()end function ae.SetIndeterminate(l,m)m=m==true if m==l.indeterminate then return end l.indeterminate=m if m
then l:_startSweep()else l:_stopSweep()l:_render(false)end end function ae._setShown(l,m,n)local o=l.window l._shown=m o
:_reveal(l.readout,{TextTransparency=if m then f else 1},n)if m then o:_revealCommon(l,n)else o:_hideCommon(l,n)end if l
.steps then local p=l:_filledSteps()for q,r in l.stepFrames do o:_reveal(r.segment,{BackgroundTransparency=if m then 0
else 1},n)o:_reveal(r.fill,{BackgroundTransparency=if m and q<=p then 0 else 1},n)end return end o:_reveal(l.track,{
BackgroundTransparency=if m then 0 else 1},n)o:_reveal(l.fill,{BackgroundTransparency=if m then 0 else 1},n)o:_reveal(l.
fillGlow,{Transparency=if m then o.theme.AccentGlow else 1},n)end function ae.Remove(l)l:_stopSweep()if l.descriptor
then l.descriptor:Remove()end l.main:Destroy()end ai(ae)return ae end)()end,[19]=function()local aa,ab,ac=a(19)local ad
return(function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai,aj,ak,al,am=ac(ae.variables),ac(ae.constants),
ac(ae.locale),ac(ab.Parent.action),{},TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),0.6,0.2 local 
function b(c)if c.__type=='Group'then local d={}local function e(f)for g,h in f.elements do if h.__type=='Group'then e(h
)elseif h.name and not h._isTabHeading then table.insert(d,h.name)end end end e(c)return table.concat(d,'\n')end return
c.name or''end local function c(d)local e={}for f,g in d.tabs do if g.neglectSelector then continue end for h,i in g.
elements do if i.__type~='Section'and not i._isTabHeading then table.insert(e,i)end end end return e end local function 
d(e,f,g)af.tweenService:Create(e.searchPill,g,{BackgroundTransparency=if f then 0.9 else 1}):Play()af.tweenService:
Create(e.searchStroke,g,{Transparency=if f then 0.85 else 1}):Play()af.tweenService:Create(e.searchShadow,g,{
Transparency=if f then 0.92 else 1}):Play()af.tweenService:Create(e.searchIcon,g,{ImageTransparency=if f then 0.65 else
1}):Play()af.tweenService:Create(e.searchInput,g,{TextTransparency=if f then 0.2 else 1}):Play()end local function e(f,g
,h)if f.layout.mode=='sidebar'then return end for i,j in f.tabs do if not j.neglectSelector and j.topbarItem then j:
_applyVisual(if g then(if f.selectedTab==j then'selected'else'unselected')else'hidden',h)end end end local function f(g,
h)h=string.lower(h or'')local i=false for j,k in g._searchUnits do local l=h==''or string.find(k.text,h,1,true)~=nil k.
unit.main.Visible=l if k.unit.descriptor then k.unit.descriptor.main.Visible=l end i=i or l end g.searchEmpty.Visible=
not i and h~=''end local function g(h)h._searchUnits={}local i=0 for j,k in c(h)do i+=1 local l=k.main table.insert(h.
_searchUnits,{unit=k,text=string.lower(b(k)),homeParent=l.Parent,homeOrder=l.LayoutOrder,descOrder=k.descriptor and k.
descriptor.main.LayoutOrder})l.LayoutOrder=i*10 l.Parent=h.searchPage l.Visible=true if k.descriptor then k.descriptor.
main.LayoutOrder=i*10+1 k.descriptor.main.Parent=h.searchPage k.descriptor.main.Visible=true end end end local function 
h(i)for j,k in i._searchUnits do local l=k.unit if l.main and l.main.Parent then l.main.LayoutOrder=k.homeOrder l.main.
Parent=k.homeParent l.main.Visible=true end if l.descriptor and l.descriptor.main and l.descriptor.main.Parent then l.
descriptor.main.LayoutOrder=k.descOrder l.descriptor.main.Parent=k.homeParent l.descriptor.main.Visible=true end end i.
_searchUnits={}end function aj.open(i)if i._searching or i.minimised or not i:_interactive()then return end i._searching
=true g(i)f(i,'')i:_jumpTo(i.searchPage)e(i,false,ak)task.delay(ak.Time,function()if i._searching and i.layout.mode~=
'sidebar'then i.tabList.Visible=false end end)i.searchPill.Visible=true d(i,true,ak)i.searchInput:CaptureFocus()af.
tweenService:Create(i.searchAction.iconLabel,ak,{ImageTransparency=am}):Play()end function aj.close(i,j)if not i.
_searching then return end j=j or{}i._searching=false i.searchInput.Text=''i.searchInput:ReleaseFocus()i.searchEmpty.
Visible=false h(i)local k=if j.jumpTo==nil then i.selectedTab and i.selectedTab.tabPage else j.jumpTo if k then i:
_jumpTo(k)end d(i,false,ak)task.delay(ak.Time,function()if not i._searching then i.searchPill.Visible=false end end)if j
.showTabs then i.tabList.Visible=true e(i,true,ak)end af.tweenService:Create(i.searchAction.iconLabel,ak,{
ImageTransparency=al}):Play()end function aj.toggle(i)if i._searching then aj.close(i,{showTabs=true})else aj.open(i)end
end function aj.railWidth(i,j)if i.searchPill then i.searchPill.Size=UDim2.new(1,-(j+30),0,35)end end function aj.build(
i)i._searching=false i.searchPage=i:Create('ScrollingFrame',{Name='Search',Size=UDim2.new(1,-20,1,0),Position=UDim2.new(
0.5,0,0,68),AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,BackgroundTransparency=1,AutomaticCanvasSize=Enum.
AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,
LayoutOrder=2000,Parent=i.elements})i:Create('UIListLayout',{Padding=UDim.new(0,7),FillDirection=Enum.FillDirection.
Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum
.SortOrder.LayoutOrder,Parent=i.searchPage})i:Create('UIPadding',{PaddingTop=UDim.new(0,if i.layout.mode=='sidebar'then
53 else 10),PaddingBottom=UDim.new(0,33),Parent=i.searchPage})i.searchEmpty=i:Create('TextLabel',{Name='NoResults',Text=
ah.t'No results',FontFace=af.brandFont(Enum.FontWeight.Medium),TextSize=15,TextTransparency=0.6,BackgroundTransparency=1
,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.55,0),Size=UDim2.fromOffset(200,20),Visible=false,ZIndex=3,
Parent=i.main},{TextColor3='ContentColor',FontFace='Font'})local j=i.layout.mode=='sidebar'local k=if j then i.layout.
chromeHeight+8 else i.layout.tabStripTop+1 i.searchPill=i:Create('Frame',{Name='SearchBar',AnchorPoint=Vector2.new(if j
then 1 else 0.5,0),Position=UDim2.new(if j then 1 else 0.5,if j then-15 else 0,0,k),Size=UDim2.new(1,if j then-(i.layout
.railWidth+30)else-35,0,35),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=10,
BackgroundTransparency=1,Visible=false,Parent=i.main})i:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=i.
searchPill})i.searchStroke=i:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=1,Parent=i.
searchPill})i.searchShadow=i:Create('UIShadow',{BlurRadius=UDim.new(0,20),Color=Color3.fromRGB(255,255,255),ZIndex=-1,
Transparency=1,Parent=i.searchPill})i.searchIcon=i:Create('ImageLabel',{Image='rbxassetid://'..tostring(ag.icons.search)
,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,15,0.5,1),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,
ZIndex=10,ImageTransparency=1,Parent=i.searchPill},{ImageColor3='ContentColor'})i.searchInput=i:Create('TextBox',{Text=
'',PlaceholderText=ah.t'Search all pages',AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,40,0.5,0),Size=UDim2.new(1
,-110,0,18),BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,
ClipsDescendants=true,ZIndex=10,TextTransparency=1,Parent=i.searchPill},{TextColor3='ContentColor',FontFace='Font',
PlaceholderColor3='PlaceholderColor'})i:Connect(i.searchInput:GetPropertyChangedSignal'Text',function()if i._searching
then f(i,i.searchInput.Text)end end)i.searchAction=ai.new(i,{name='Search',icon=ag.icons.search,order=4,callback=
function()aj.toggle(i)end})i.searchAction.isLit=function()return i._searching end end return aj end)()end,[20]=function(
)local aa,ab,ac=a(20)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Section'local af,ag,ah=ac(ab.
Parent.Parent.utility.moveable),ac(ab.Parent.Parent.utility.locale),ac(ab.Parent.Parent.utility.pageHeading)function ae.
new(ai,aj)aj=if typeof(aj)=='table'then aj else{}local ak=setmetatable({tab=assert(ai,
'Missing argument #1 (Tab expected)'),window=ai.window,name=aj.name or aj.Name or'Section',icon=aj.icon or aj.Icon},ae)
local al,am,b=if#ak.tab.elements==0 then 0 else 13,ak.window.layout.elementSectionInset or 40,ah.matches(ai,{__type=
'Section',name=ak.name})if b then ak.main=ak.window:Create('Frame',{Size=UDim2.new(1,-am,0,0),BorderSizePixel=0,Name=ak.
name,BackgroundTransparency=1,Visible=false,Parent=ak.tab.tabPage})return ak end ak.main=ak.window:Create('Frame',{Size=
UDim2.new(1,-am,0,20+al),BorderSizePixel=0,Name=ak.name,BackgroundTransparency=1,Parent=ak.tab.tabPage})if al>0 then ak.
window:Create('UIPadding',{PaddingTop=UDim.new(0,al),Parent=ak.main})end ak.window:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.
VerticalAlignment.Top,Parent=ak.main})if ak.icon then ak.iconLabel=ak.window:Create('ImageLabel',{Image=ak.icon,Size=
UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=ak.main},{ImageColor3=
'ContentColor'})end ak.title=ak.window:Create('TextLabel',{Text=ag.t(ak.name),Size=UDim2.fromOffset(0,16),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=15,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.
TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=ak.main},{TextColor3='ContentColor',
FontFace='Font'})return ak end function ae._setShown(ai,aj,ak)local al=ai.window al:_reveal(ai.title,{TextTransparency=
if aj then 0.6 else 1},ak)if ai.iconLabel then al:_reveal(ai.iconLabel,{ImageTransparency=if aj then 0.65 else 1},ak)end
end af(ae)return ae end)()end,[21]=function()local aa,ab,ac=a(21)local ad return(function(...)local ae=ab.Parent.Parent.
utility local af,ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,i,j=ac(ae.variables),ac(ae.image),ac(ae.locale),ac(ae.constants),ac(
ab.Parent.tabSelector),ac(ab.Parent.search),{},0,0.7,0.95,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection
.Out),36,8,78,8,25,24 function al.filterTabs(k,l)l=string.lower(l or'')local m,n=0,{}for o,p in k.tabs do if p.
neglectSelector or not p.topbarItem then continue end local q,r,s=string.lower(tostring(p.name or'')),string.lower(
tostring(p._apolloSubTabParent or'')),string.lower(tostring(p._apolloDescription or''))local t=r~=''and string.find(r,l,
1,true)~=nil local u=l==''or t or string.find(q,l,1,true)~=nil or string.find(s,l,1,true)~=nil p.topbarItem.Visible=u
and not k.hidden and not k.minimised if u and r~=''then n[r]=true end if u then m+=1 end end for o,p in k.tabSections do
if p.main then local q=string.lower(tostring(p._apolloParentTabName or p.name or''))local r=l==''or string.find(q,l,1,
true)~=nil or n[q]p.main.Visible=r and not k.hidden and not k.minimised end end if k.tabSearchEmpty then k.
tabSearchEmpty.Visible=l~=''and m==0 end end local function k(l)return l.layout.mode=='sidebar'and l.profile~=nil and l.
settings.showProfile and af.localPlayer~=nil end local function l(m,n)local o=af.localPlayer if not o then return end m.
profile=m:Create('Frame',{Name='Profile',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-h),Size=UDim2.new(1,
0,0,n.footerHeight),BackgroundTransparency=1,Parent=m.sidebar})m.profileContainer=m:Create('Frame',{AnchorPoint=Vector2.
new(0,0.5),Position=UDim2.new(0,n.rowInset,0.5,0),Size=UDim2.new(1,-n.rowInset,1,0),BackgroundTransparency=1,Parent=m.
profile})m.profileLayout=m:Create('UIListLayout',{Padding=UDim.new(0,10),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=m.profileContainer})m.profileAvatar=m:Create('ImageLabel',{Name='Avatar',Image=ag.avatar(o.
UserId,function(p)if m.profileAvatar and not m.unloaded then ag.assign(m.profileAvatar,'Image',p)end end),Size=UDim2.
fromOffset(n.avatarSize,n.avatarSize),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,Parent=m.profileContainer})m:Create('UICorner',{CornerRadius=UDim.new(1,0),
Parent=m.profileAvatar})m.profileLabels=m:Create('Frame',{Size=UDim2.fromOffset(50,n.avatarSize),AutomaticSize=Enum.
AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=1,Parent=m.profileContainer})m:Create('UIListLayout',{Padding=UDim.
new(0,2),FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=
Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=m.profileLabels})m.profileName=m:Create(
'TextLabel',{Text=o.DisplayName,Size=UDim2.fromOffset(50,16),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1
,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,Parent=m.profileLabels},{TextColor3=
'TitlingColor',FontFace='Font'})m.profileSubtitle=m:Create('TextLabel',{Text='',Size=UDim2.fromOffset(50,14),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,
LayoutOrder=1,Visible=false,TextTransparency=1,Parent=m.profileLabels},{TextColor3='TitlingColor',FontFace='Font'})end
function al.build(m,n)m.sidebar=m:Create('Frame',{Name='Sidebar',Position=UDim2.fromScale(0,0),Size=UDim2.new(0,n.
railWidth,1,0),BackgroundTransparency=1,Visible=false,Parent=m.main})m.sidebarPanel=m:Create('Frame',{Name=
'SidebarPanel',Position=UDim2.fromOffset(h,h),Size=UDim2.new(1,-(h+i),1,-h*2),BackgroundTransparency=1,BorderSizePixel=0
,ZIndex=1,Parent=m.sidebar},{BackgroundColor3='SidebarBackground'})m:Create('UICorner',{CornerRadius=UDim.new(0,13),
Parent=m.sidebarPanel})m.sidebarPanelStroke=m:Create('UIStroke',{Thickness=1,Transparency=1,Parent=m.sidebarPanel},{
Color='SidebarStroke'})m:Create('UIGradient',{Rotation=270,Parent=m.sidebarPanel},{Color='SidebarGradient'})if m.
topContainer then m.topContainer.Parent=m.sidebar m.topContainer.AnchorPoint=Vector2.zero m.topContainer.Position=UDim2.
new(0,j,0,19)m.topContainer.Size=UDim2.new(1,-(j+i+15),0,42)m.topContainer.ZIndex=3 end for o,p in{m.topbarIcon,m.
titleContainer,m.title,m.subtitle,m.tagContainer}do if p then p.ZIndex=3 end end if m.topbarIcon then m.topbarIcon.Size=
UDim2.fromOffset(27,27)end m.hideHint=m:Create('Frame',{Name='HideHint',AnchorPoint=Vector2.new(0,1),Position=UDim2.new(
0,n.rowInset,1,-h),Size=UDim2.new(1,-n.rowInset*2,0,27),BackgroundTransparency=1,Parent=m.sidebar})m.hideHintKey=m:
Create('TextLabel',{Name='ToggleKey',Text=m.settings.toggleKeybind.Name,TextSize=13,BackgroundColor3=Color3.fromRGB(17,
19,22),BackgroundTransparency=0.05,BorderSizePixel=0,Size=UDim2.fromOffset(27,27),TextXAlignment=Enum.TextXAlignment.
Center,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=3,Parent=m.hideHint},{TextColor3='ContentColor',FontFace='Font'}
)m:Create('UICorner',{CornerRadius=UDim.new(0,7),Parent=m.hideHintKey})m:Create('UIStroke',{Color=Color3.fromRGB(70,74,
82),Thickness=1,Transparency=0.45,Parent=m.hideHintKey})m.hideHintText=m:Create('TextLabel',{Name='HintText',Text=
'to hide',TextSize=12,Position=UDim2.fromOffset(37,0),Size=UDim2.new(1,-37,1,0),BackgroundTransparency=1,TextXAlignment=
Enum.TextXAlignment.Left,ZIndex=3,Parent=m.hideHint},{TextColor3='PlaceholderColor',FontFace='Font'})m.tabSearch=m:
Create('Frame',{Name='TabSearch',Position=UDim2.new(0,n.rowInset,0,g),Size=UDim2.new(1,-(n.rowInset*2+i),0,e),
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,BorderSizePixel=0,ZIndex=2,Parent=m.sidebar})m:
Create('UICorner',{CornerRadius=UDim.new(0,11),Parent=m.tabSearch})m:Create('UIStroke',{Color=Color3.fromRGB(255,255,255
),Transparency=0.9,Thickness=1,Parent=m.tabSearch})m.tabSearchIcon=m:Create('ImageLabel',{Name='SearchIcon',Image=
'rbxassetid://'..tostring(ai.icons.search),Position=UDim2.fromOffset(11,10),Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,ZIndex=3,Parent=m.tabSearch},{ImageColor3='ContentColor'})m.tabSearchInput=m:Create('TextBox',{
Name='SearchInput',Text='',PlaceholderText=ah.t'Search',Position=UDim2.fromOffset(34,0),Size=UDim2.new(1,-66,1,0),
BackgroundTransparency=1,ClearTextOnFocus=false,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=3,Parent=m.
tabSearch},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})m.tabSearchClear=m:Create(
'TextButton',{Name='ClearSearch',Text='\u{d7}',TextSize=18,TextTransparency=0.2,Position=UDim2.new(1,-30,0,0),Size=UDim2
.fromOffset(28,e),BackgroundTransparency=1,Visible=false,ZIndex=4,Parent=m.tabSearch},{TextColor3='ContentColor',
FontFace='Font'})m.tabSearchEmpty=m:Create('TextLabel',{Name='NoMatchingTabs',Text=ah.t'No matching tabs',Position=UDim2
.new(0,n.rowInset,0,g+e+24),Size=UDim2.new(1,-(n.rowInset*2+i),0,22),BackgroundTransparency=1,TextSize=13,TextXAlignment
=Enum.TextXAlignment.Center,Visible=false,ZIndex=2,Parent=m.sidebar},{TextColor3='ContentColor',FontFace='Font'})m:
Connect(m.tabSearchInput:GetPropertyChangedSignal'Text',function()local o=m.tabSearchInput.Text m.tabSearchClear.Visible
=o~=''al.filterTabs(m,o)end)m:Connect(m.tabSearchClear.MouseButton1Click,function()m.tabSearchInput.Text=''m.
tabSearchInput:CaptureFocus()end)m._apolloFilterTabNames=function(o)al.filterTabs(m,o)end m.tabList=m:Create(
'ScrollingFrame',{Name='Tabs',Active=true,Position=UDim2.new(0,0,0,g+e+f),Size=UDim2.new(1,-i,1,-(g+e+f+n.footerHeight))
,BackgroundTransparency=1,BorderSizePixel=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,ScrollBarImageTransparency=1,ScrollingDirection=Enum.ScrollingDirection.Y,ClipsDescendants=true,
Parent=m.sidebar})m:Create('UIPadding',{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,n.railPadding),Parent=m.
tabList})m.tabListLayout=m:Create('UIListLayout',{Padding=UDim.new(0,n.rowSpacing),FillDirection=Enum.FillDirection.
Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum
.SortOrder.LayoutOrder,Parent=m.tabList})m.tabOverflowDown=m:Create('TextButton',{Name='MoreTabsDown',Text='\u{2304}',
TextSize=20,AutoButtonColor=true,AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,(h-i)/2,1,-(n.footerHeight+7)),
Size=UDim2.fromOffset(34,23),BackgroundColor3=Color3.fromRGB(20,22,25),BackgroundTransparency=0.08,BorderSizePixel=0,
Visible=false,ZIndex=6,Parent=m.sidebar},{TextColor3='ContentColor',FontFace='Font'})m:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=m.tabOverflowDown})m:Create('UIStroke',{Transparency=0.55,Thickness=1,Parent=m.tabOverflowDown},{
Color='SurfaceStroke'})local function o()local p,q=m.tabList.AbsoluteCanvasSize.Y,m.tabList.AbsoluteWindowSize.Y local r
=p-q-m.tabList.CanvasPosition.Y m.tabOverflowDown.Visible=r>4 and not m.hidden and not m.minimised end m:Connect(m.
tabList:GetPropertyChangedSignal'AbsoluteCanvasSize',o)m:Connect(m.tabList:GetPropertyChangedSignal'AbsoluteWindowSize',
o)m:Connect(m.tabList:GetPropertyChangedSignal'CanvasPosition',o)m:Connect(m.tabOverflowDown.Activated,function()local p
=math.max(0,m.tabList.AbsoluteCanvasSize.Y-m.tabList.AbsoluteWindowSize.Y)m.tabList.CanvasPosition=Vector2.new(0,math.
min(p,m.tabList.CanvasPosition.Y+math.max(80,m.tabList.AbsoluteWindowSize.Y*0.6)))end)task.defer(o)l(m,n)al.
reflowProfile(m)end function al.reflowProfile(m)local n,o=m.layout,k(m)if m.profile then m.profile.Visible=o end if m.
hideHint then m.hideHint.Visible=not o end local p,q,r=g+e+f,n.footerHeight,if m._sidebarCollapsed then 0 else i m.
tabList.Position=UDim2.new(0,0,0,p)m.tabList.Size=UDim2.new(1,-r,1,-p-q)end function al.applyWidth(m,n)local o=m.layout
m.sidebar.Size=UDim2.new(0,n,1,0)if m.sidebarPanel then m.sidebarPanel.Size=UDim2.new(1,-(h+i),1,-h*2)end m.elements.
Size=UDim2.new(1,-n,1,-o.chromeHeight)m.bottomFade.Size=UDim2.new(1,-n,o.fadeSize.Y.Scale,o.fadeSize.Y.Offset)ak.
railWidth(m,n)for p,q in m.tabs do if q.pageTitle then local r=n+(o.tabPageLeftInset or 0)q.pageTitle.Position=UDim2.
new(0,r,0.5,0)q.pageTitle.Size=UDim2.new(1,-(r+80),1,0)end end local p=n<(o.railWidth::number)m._sidebarCollapsed=p
local q=if p then 0 else i if m.tabList then m.tabList.Size=UDim2.new(1,-q,1,-g-e-f-o.footerHeight)end if m.topContainer
then if p then m.topContainer.AnchorPoint=Vector2.new(0.5,0)m.topContainer.Position=UDim2.new(0.5,0,0,19)m.topContainer.
Size=UDim2.fromOffset(30,34)m.topContainerLayout.HorizontalAlignment=Enum.HorizontalAlignment.Center if m.titleContainer
then m.titleContainer.Visible=false end if m.tagContainer then m.tagContainer.Visible=false end if m.topbarIcon then m.
topbarIcon.Size=UDim2.fromOffset(24,24)end else m.topContainer.AnchorPoint=Vector2.zero m.topContainer.Position=UDim2.
new(0,j,0,19)m.topContainer.Size=UDim2.new(1,-(j+i+15),0,42)m.topContainerLayout.HorizontalAlignment=Enum.
HorizontalAlignment.Left if m.titleContainer then m.titleContainer.Visible=true end if m.tagContainer then m.
tagContainer.Visible=true end if m.topbarIcon then m.topbarIcon.Size=UDim2.fromOffset(27,27)end end end if m.tabSearch
then if p then m.tabSearch.Position=UDim2.new(0,math.max(0,(n-40)/2),0,g)m.tabSearch.Size=UDim2.fromOffset(40,e)m.
tabSearchInput.Visible=false m.tabSearchClear.Visible=false m.tabSearchIcon.Position=UDim2.new(0.5,-8,0,10)else m.
tabSearch.Position=UDim2.new(0,o.rowInset,0,g)m.tabSearch.Size=UDim2.new(1,-(o.rowInset*2+i),0,e)m.tabSearchInput.
Visible=true m.tabSearchClear.Visible=m.tabSearchInput.Text~=''m.tabSearchIcon.Position=UDim2.fromOffset(11,10)end end
if m.hideHint then if p then m.hideHint.Position=UDim2.new(0,math.max(0,(n-27)/2),1,-h)m.hideHint.Size=UDim2.fromOffset(
27,27)m.hideHintText.Visible=false else m.hideHint.Position=UDim2.new(0,o.rowInset,1,-h)m.hideHint.Size=UDim2.new(1,-o.
rowInset*2,0,27)m.hideHintText.Visible=true end end for r,s in m.tabs do if not s.neglectSelector then aj.
setRowCollapsed(s,p,o)end end if m.profileContainer then m.profileContainer.Position=UDim2.new(0,if p then 0 else o.
rowInset,0.5,0)m.profileContainer.Size=UDim2.new(1,if p then 0 else-o.rowInset,1,0)m.profileLayout.HorizontalAlignment=
if p then Enum.HorizontalAlignment.Center else Enum.HorizontalAlignment.Left m.profileLabels.Visible=not p end end
function al.setProfileShown(m,n,o)if not m.profile or not m.profile.Visible then return end local p={[m.profileAvatar]={
ImageTransparency=if n then 0 else 1,BackgroundTransparency=if n then c else 1},[m.profileName]={TextTransparency=if n
then am else 1},[m.profileSubtitle]={TextTransparency=if n then b else 1}}for q,r in p do if o then af.tweenService:
Create(q,o,r):Play()else for s,t in r do q[s]=t end end end end function al.setProfileEnabled(m,n)if not m.profile then
m.settings.showProfile=n return end if n then m.settings.showProfile=true al.reflowProfile(m)al.setProfileShown(m,true,d
)return end al.setProfileShown(m,false,d)task.delay(d.Time,function()if m.unloaded or m.settings.showProfile then return
end al.reflowProfile(m)end)m.settings.showProfile=false end function al.setSubtitle(m,n)if not m.profileSubtitle then
return end local o=if type(n)=='string'and n~=''then ah.resolve(n)else nil m.profileSubtitle.Text=o or''m.
profileSubtitle.Visible=o~=nil end return al end)()end,[22]=function()local aa,ab,ac=a(22)local ad return(function(...)
local ae={}ae.__index=ae ae.__type='Slider'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am=ac(af.variables)
,ac(af.functions),ac(af.odometer),ac(af.moveable),ac(af.lockable),ac(af.locale),ac(af.HapticEngine)local function b(c)
local d=0 while d<6 do local e=c*10^d if math.abs(e-math.round(e))<1e-9 then break end d+=1 end return d end local 
function c(d,e,f)local g=d[1]+math.round((f-d[1])/e)*e return math.clamp(g,d[1],d[2])end local d,e,f,g,h,i=TweenInfo.
new(0.45,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),300,Vector2.new(35,20),Vector2.
new(41,22)local function j(k:number):UDim2 return UDim2.new(k,0,1,0)end local function k():UDim2 return UDim2.new(1,0,
0.5,0)end local function l(m:number,n:number,o:number):number return math.clamp((m-n)/o,0,1)end function ae.new(m,n)n=if
typeof(n)=='table'then n else{}local o=setmetatable({tab=assert(m,'Missing argument #1 (Tab expected)'),window=m.window,
name=n.name or n.Name or'Slider',icon=n.icon or n.Icon,description=n.description or n.Description,forgetState=n.
forgetState or n.ForgetState or m.forgetState,range=n.range or n.Range or{0,100},increment=n.increment or n.Increment or
1,suffix=n.suffix or n.Suffix or'',callback=n.callback or n.Callback or function()end,dragging=false,minimal=n.minimal
or n.Minimal or false,_handleWidth=h.X},ae)assert(typeof(o.range)=='table'and typeof(o.range[1])=='number'and typeof(o.
range[2])=='number','A slider range needs two numbers, like { 0, 100 }.')if o.range[1]>o.range[2]then o.range={o.range[2
],o.range[1]}end if o.increment<=0 then o.increment=1 end o.value=if(n.value or n.Value)~=nil then(n.value or n.Value)
elseif(n.currentValue or n.CurrentValue)~=nil then(n.currentValue or n.CurrentValue)else o.range[1]o.value=c(o.range,o.
increment,o.value)o._decimals=b(o.increment)o.flag=n.flag or n.Flag or(not o.forgetState and ah.deriveFlagFromName(o.
name)or nil)o.window:_registerControl(o)o.main=o.window:Create('Frame',{Size=UDim2.new(1,-20,0,65),BorderSizePixel=0,
Name=o.name,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=o.tab.tabPage},{
BackgroundTransparency='ElementTransparency'})o.stroke=o.window:StyleElementBody(o.main)o._lastValue=o.value if not o.
minimal then o:_buildLabel()end o.track=o.window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-15
,0.5,0),Size=UDim2.fromOffset(222,14),BorderSizePixel=0,BackgroundTransparency=1,Parent=o.main},{BackgroundColor3=
'SliderBackground'})o.window:Create('UICorner',{CornerRadius=UDim.new(0,13),Parent=o.track})o.progress=o.window:Create(
'Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromScale(0,0.5),Size=UDim2.fromScale(0,1),BackgroundColor3=
Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=o.track})o.window:Create(
'UICorner',{CornerRadius=UDim.new(0,13),Parent=o.progress})o.window:Create('UIGradient',{Offset=Vector2.new(0,0.5),
Rotation=2,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0.85),NumberSequenceKeypoint.new(1,0)},Parent=o.
progress},{Color={'SliderProgress',ah.toColorSequence}})o.progressGlow=o.window:CreateGlow(o.progress,'AccentColor',20,1
)o.handle=o.window:Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=k(),Size=UDim2.fromOffset(h.X,h.Y),
BorderSizePixel=0,ZIndex=50,BackgroundTransparency=1,Parent=o.progress},{BackgroundColor3='SliderHandle'})o.window:
Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=o.handle})o.handleGlow=o.window:CreateGlow(o.handle,Color3.fromRGB(
255,255,255),10,1)o.handleStroke=o.window:Create('UIStroke',{Transparency=1,Parent=o.handle},{Color='SliderStroke'})o.
interact=o.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,
ZIndex=10,Parent=o.track})o.window:ConnectFor(o,o.main.MouseEnter,function()if not o.window:_interactive()then return
end ag.tweenService:Create(o.track,d,{BackgroundColor3=o.window.theme.SliderBackgroundHover}):Play()end)o.window:
ConnectFor(o,o.main.MouseLeave,function()ag.tweenService:Create(o.track,d,{BackgroundColor3=o.window.theme.
SliderBackground}):Play()end)o.window:ConnectFor(o,o.interact.InputBegan,function(p)if p.UserInputType==Enum.
UserInputType.MouseButton1 or p.UserInputType==Enum.UserInputType.Touch then am.click()o.dragging=true o:_setHeld(true)o
:_updateFromMouse()if o._dragConnection then o._dragConnection:Disconnect()o._dragConnection=nil end o._dragConnection=
ag.runService.RenderStepped:Connect(function()if o.window.unloaded or not o.dragging then if o._dragConnection then o.
_dragConnection:Disconnect()o._dragConnection=nil end return end o:_updateFromMouse()end)end end)o.window:ConnectFor(o,
ag.userInputService.InputEnded,function(p)if p.UserInputType==Enum.UserInputType.MouseButton1 or p.UserInputType==Enum.
UserInputType.Touch then o:_endDrag()end end)o.window:ConnectFor(o,ag.userInputService.WindowFocusReleased,function()o:
_endDrag()end)if o.description and not o.minimal then o.descriptor=ac(ab.Parent.descriptor).new(o.tab,{description=o.
description})end o.window:ConnectFor(o,o.main:GetPropertyChangedSignal'AbsoluteSize',function()if o.window.animating or(
o.window.hidden and o.window.hasShownOnce)then return end o:_applyLayout()end)o:_applyLayout()if o.minimal then o.main.
Size=UDim2.new(1,-20,0,41)o.track.AnchorPoint=Vector2.new(0.5,0.5)o.track.Position=UDim2.new(0.5,0,0.5,0)o.track.Size=
UDim2.new(1,-30,0,14)end o:_renderProgress()return o end function ae._buildLabel(m)m.container=m.window:Create('Frame',{
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,20,0.5,0),Size=UDim2.fromOffset(170,33),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=5,Parent=m.main})m.containerLayout=m.window:Create('UIListLayout',{Padding=UDim.new(0,2),
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=m.container})m.
titleContainer=m.window:Create('Frame',{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,
Parent=m.container})m.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=m.titleContainer})m.
titleFlex=m.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.None,Parent=m.titleContainer})if m.icon then m.
iconLabel=m.window:Create('ImageLabel',{Image=m.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=m.titleContainer},{ImageColor3='ContentColor'})end m.title=
m.window:Create('TextLabel',{Text=al.t(m.name),Size=UDim2.new(1,0,0,16),BorderSizePixel=0,BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,RichText=true,LayoutOrder=1,
ZIndex=5,TextTransparency=1,Parent=m.titleContainer},{TextColor3='ContentColor',FontFace='Font'})m.window:Create(
'UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=m.title})m.valueHost=m.window:Create('Frame',{Size=UDim2.new(1,0,0,
16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=6,LayoutOrder=1,Parent=m.container})m.valueOdo=ai.new(m.window,m.
valueHost,{textSize=15,alignment=Enum.HorizontalAlignment.Left,transparency=1,duration=0.28})m.valueOdo:snap(m:_format(m
.value))end function ae._setMainHeight(m,n)if m._widthManaged then m.main.Size=UDim2.new(m.main.Size.X.Scale,m.main.Size
.X.Offset,0,n)else m.main.Size=UDim2.new(1,-20,0,n)end end function ae._applyLayout(m)if m.minimal then return end local
n=m.main.AbsoluteSize.X local o=if n>0 and n<g then'narrow'else'wide'if m._layoutMode==o then return end m._layoutMode=o
if o=='narrow'then m:_setMainHeight(70)m.container.AnchorPoint=Vector2.new(0,0)m.container.Position=UDim2.new(0,20,0,14)
m.container.Size=UDim2.new(1,-40,0,16)m.containerLayout.FillDirection=Enum.FillDirection.Horizontal m.titleFlex.FlexMode
=Enum.UIFlexMode.Fill m.valueHost.AutomaticSize=Enum.AutomaticSize.X m.valueHost.Size=UDim2.new(0,0,0,16)m.track.
AnchorPoint=Vector2.new(0.5,1)m.track.Position=UDim2.new(0.5,0,1,-14)m.track.Size=UDim2.new(1,-30,0,14)else m:
_setMainHeight(65)m.container.AnchorPoint=Vector2.new(0,0.5)m.container.Position=UDim2.new(0,20,0.5,0)m.container.Size=
UDim2.new(0,170,0,33)m.containerLayout.FillDirection=Enum.FillDirection.Vertical m.titleFlex.FlexMode=Enum.UIFlexMode.
None m.valueHost.AutomaticSize=Enum.AutomaticSize.None m.valueHost.Size=UDim2.new(1,0,0,16)m.track.AnchorPoint=Vector2.
new(1,0.5)m.track.Position=UDim2.new(1,-15,0.5,0)m.track.Size=UDim2.new(0,222,0,14)end end function ae._format(m,n)local
o=string.format('%.'..m._decimals..'f',n)if m.suffix~=''then return o..' '..m.suffix end return o end function ae.
_pillTravel(m)return math.max(m.track.AbsoluteSize.X,0)end function ae._renderProgress(m,n)local o=m.range[2]-m.range[1]
local p=if o~=0 then math.clamp((m.value-m.range[1])/o,0,1)else 0 local q=j(p)if n then ag.tweenService:Create(m.
progress,n,{Size=q}):Play()else m.progress.Size=q end end function ae._updateFromMouse(m)local n=m:_pillTravel()if n<=0
then return end local o=l(ag.userInputService:GetMouseLocation().X,m.track.AbsolutePosition.X,n)local p=c(m.range,m.
increment,m.range[1]+o*(m.range[2]-m.range[1]))if p~=m.value then m.value=p if m.valueOdo then m.valueOdo:snap(m:
_format(p))end m._lastValue=p m:_renderProgress(f)m:_fireCallback(p)end end function ae._endDrag(m)if not m.dragging
then return end m.dragging=false m:_setHeld(false)if m._dragConnection then m._dragConnection:Disconnect()m.
_dragConnection=nil end local n=m.range[2]-m.range[1]m.window:_siaUsed(m,'set',if n>0 then(m.value-m.range[1])/n else 0)
m.window:_persist(m)end function ae._setHeld(m,n)if not n then m:_fireCallback(m.value)end local o=if n then i else h m.
_handleWidth=o.X ag.tweenService:Create(m.handle,e,{Size=UDim2.fromOffset(o.X,o.Y),BackgroundTransparency=if n then 0.7
else 0}):Play()ag.tweenService:Create(m.handleStroke,e,{Transparency=if n then 0.6 else 1}):Play()m:_renderProgress(e)
end function ae._fireCallback(m,n)m.window:_runGuarded(m,m.callback,n,m.dragging==true)end function ae.Set(m,n,o)n=c(m.
range,m.increment,n)m.value=n if m.valueOdo then m.valueOdo:to(m:_format(n),n>=(m._lastValue or n))end m._lastValue=n m:
_renderProgress(d)if not o then m:_fireCallback(n)m.window:_persist(m)end end local m=TweenInfo.new(0.4,Enum.EasingStyle
.Exponential,Enum.EasingDirection.Out,0,false,0.35)function ae._setShown(n,o,p)local q=n.window if o then q:
_revealCommon(n,p)q:_reveal(n.track,{BackgroundTransparency=0},p)q:_reveal(n.progress,{BackgroundTransparency=0},p)q:
_reveal(n.handle,{BackgroundTransparency=0},p)if n.valueOdo then n.valueOdo:reveal(0.3,p)end q:_reveal(n.progressGlow,{
Transparency=math.max(0.55,q.theme.AccentGlow)},p,m)q:_reveal(n.handleGlow,{Transparency=0.8},p,m)else q:_hideCommon(n,p
)q:_reveal(n.track,{BackgroundTransparency=1},p)q:_reveal(n.progress,{BackgroundTransparency=1},p)q:_reveal(n.handle,{
BackgroundTransparency=1},p)if n.valueOdo then n.valueOdo:reveal(1,p)end q:_reveal(n.progressGlow,{Transparency=1},p,m)q
:_reveal(n.handleGlow,{Transparency=1},p,m)end end function ae._refreshTheme(n)ag.tweenService:Create(n.progressGlow,
TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=math.max(0.55,n.window.theme.AccentGlow
)}):Play()end function ae._minWidth(n)if n.minimal then return 100 end local o=40 if n.icon then o+=22 end o+=ah.
textWidth(n.window.theme.Font,16,al.resolve(n.name))o+=12 o+=ah.textWidth(n.window.theme.Font,15,n:_format(n.value))
return math.max(o,160)end aj(ae)ak(ae)return ae end)()end,[23]=function()local aa,ab,ac=a(23)local ad return(function(
...)local ae={}ae.__index=ae ae.__type='Statistic'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al,am=ac(af.
variables),ac(af.functions),ac(af.odometer),ac(af.moveable),ac(af.constants),ac(af.locale),ac(af.log)local b,c,d,e=ak.
statAccents,NumberSequence.new{NumberSequenceKeypoint.new(0,0.85),NumberSequenceKeypoint.new(1,0)},41,TweenInfo.new(0.6,
Enum.EasingStyle.Exponential)local function f(g)return g.fill.Keypoints[1].Value end local function g(h)if h>0 then
return string.format('+%.1f%%',h)elseif h<0 then return string.format('%.1f%%',h)else return'0%'end end local function h
(i)if typeof(i)~='number'then return tostring(i)end local j=math.round(math.abs(i))local k=string.format('%.0f',j)local
l=k:reverse():gsub('%d%d%d','%0,'):reverse()if l:sub(1,1)==','then l=l:sub(2)end return if i<0 and j~=0 then'-'..l else
l end local function i(j)local k=math.round(j)if k>0 then return'+'..h(k)elseif k<0 then return h(k)else return'0'end
end function ae.new(j,k)k=if typeof(k)=='table'then k else{}local l=setmetatable({tab=assert(j,
'Missing argument #1 (Tab expected)'),window=j.window,name=k.name or k.Name or'Statistic',icon=k.icon or k.Icon,
description=k.description or k.Description,value=if(k.value or k.Value)~=nil then(k.value or k.Value)else 0,_hasValue=(k
.value or k.Value)~=nil,numberEasing=if(k.numberEasing~=nil)then k.numberEasing elseif k.NumberEasing~=nil then k.
NumberEasing else true,changeMode=k.changeMode or k.ChangeMode or'percentage',changeBaseline=k.changeBaseline or k.
ChangeBaseline or'previous',prefix=k.prefix or k.Prefix or'',suffix=k.suffix or k.Suffix or'',compact=k.compact or k.
Compact or j.compact or false,display=(k.display or k.Display or'value'),_initialValue=if(k.value or k.Value)~=nil then(
k.value or k.Value)else nil,_lastChange=0},ae)if l.compact then l:_buildCompact()else l:_buildFull()end if l.description
then if l.compact then am.warn(`Rayfield: a compact stat has no room for a description, ignoring it on '{l.name}'.`)else
l.descriptor=ac(ab.Parent.descriptor).new(l.tab,{description=l.description})end end return l end function ae._buildFull(
j)local k=j.window j.main=k:Create('Frame',{Size=UDim2.new(1,-20,0,90),BorderSizePixel=0,Name=j.name,ZIndex=5,
BackgroundTransparency=1,Parent=j.tab.tabPage},{BackgroundColor3='StatBackground',BackgroundTransparency=
'ElementTransparency'})k:Create('UICorner',{Parent=j.main},{CornerRadius='ElementCornerRadius'})j.stroke=k:Create(
'UIStroke',{Transparency=1,Color=Color3.fromRGB(255,255,255),Parent=j.main},{Transparency='ElementStrokeTransparency'})j
.strokeGradient=k:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=b.neutral.stroke,Transparency=c,Parent
=j.stroke})j.titleContainer=k:Create('Frame',{Size=UDim2.new(1,-40,0,32),Position=UDim2.fromOffset(20,15),
BorderSizePixel=0,LayoutOrder=-1,BackgroundTransparency=1,ZIndex=5,Parent=j.main})j.gradientContainer=k:Create('Frame',{
Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(0,0),BorderSizePixel=0,BackgroundTransparency=1,BackgroundColor3=
Color3.fromRGB(255,255,255),ZIndex=5,Parent=j.main})j.glow=k:CreateGlow(j.main,f(b.neutral),13,1)j.title=k:Create(
'TextLabel',{Text=al.t(j.name),Size=UDim2.fromOffset(300,19),BorderSizePixel=0,BackgroundTransparency=1,TextSize=19,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,ZIndex=10,TextTransparency=1,Parent=j.
titleContainer},{TextColor3='ContentColor',FontFace='TitleFont'})j.mainGradient=k:Create('UIGradient',{Rotation=2,Offset
=Vector2.new(0,0.5),Color=b.neutral.fill,Transparency=c,Parent=j.gradientContainer})k:Create('UICorner',{Parent=j.
gradientContainer},{CornerRadius='ElementCornerRadius'})if j.icon then j.iconLabel=k:Create('ImageLabel',{Image=j.icon,
Size=UDim2.fromOffset(32,32),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=10,ImageTransparency=1,Parent=j.
titleContainer},{ImageColor3='ContentColor'})end j.containerLayout=k:Create('UIListLayout',{Padding=UDim.new(0,8),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=j.titleContainer})j.valueHost=k:Create('Frame',{
AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,20,1,-15),Size=UDim2.fromOffset(200,20),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=10,Parent=j.main})j.changeHost=k:Create('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.
new(1,-20,1,-15),Size=UDim2.fromOffset(200,15),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=10,Parent=j.main})j.
valueOdo=ai.new(k,j.valueHost,{textSize=20,alignment=Enum.HorizontalAlignment.Left,transparency=1})j.valueOdo:snap(j:
_formatValue(j.value))j.changeOdo=ai.new(k,j.changeHost,{textSize=15,alignment=Enum.HorizontalAlignment.Right,
transparency=1})j.changeOdo:snap(j:_formatChange(0))j._accentGradients={j.strokeGradient,j.mainGradient}end function ae.
_buildCompact(j)local k,l=j.window,j.tab.compact or false j.main=k:Create('Frame',{Name=j.name,Size=if l then UDim2.
fromOffset(0,d)else UDim2.new(1,-20,0,d),AutomaticSize=if l then Enum.AutomaticSize.X else Enum.AutomaticSize.None,
ClipsDescendants=true,BorderSizePixel=0,ZIndex=5,BackgroundTransparency=1,Parent=j.tab.tabPage},{BackgroundColor3=
'StatBackground',BackgroundTransparency='ElementTransparency'})k:Create('UICorner',{Parent=j.main},{CornerRadius=
'ElementCornerRadius'})j.stroke=k:Create('UIStroke',{Transparency=1,Color=Color3.fromRGB(255,255,255),Parent=j.main},{
Transparency='ElementStrokeTransparency'})j.strokeGradient=k:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),
Color=b.neutral.stroke,Transparency=c,Parent=j.stroke})if l then k:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,
Parent=j.main})end k:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.Fill,Parent=j.main})j.card=k:Create('Frame',{AutomaticSize=
Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,d),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=5,
BackgroundTransparency=1,Parent=j.main})k:Create('UICorner',{Parent=j.card},{CornerRadius='ElementCornerRadius'})j.
mainGradient=k:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=b.neutral.fill,Transparency=c,Parent=j.
card})k:Create('UIPadding',{PaddingLeft=UDim.new(0,15),PaddingRight=UDim.new(0,15),Parent=j.card})k:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalFlex=Enum.UIFlexAlignment.SpaceBetween,Padding=UDim.new(0,10),Parent=j.card})j.titleContainer=k:Create('Frame'
,{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=
0,ZIndex=6,Parent=j.card})k:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=j.titleContainer})k:Create(
'UIListLayout',{Padding=UDim.new(0,6),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=j
.titleContainer})if j.icon then j.iconLabel=k:Create('ImageLabel',{Image=j.icon,Size=UDim2.fromOffset(20,20),
BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ZIndex=6,ImageTransparency=1,Parent=j.titleContainer},{
ImageColor3='ContentColor'})end j.title=k:Create('TextLabel',{Text=al.t(j.name),Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,ZIndex=6,TextTransparency=1,Parent=j.
titleContainer},{TextColor3='ContentColor',FontFace='Font'})k:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,
Parent=j.title})j.readoutHost=k:Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,18),
BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ZIndex=6,Parent=j.card})j.readoutOdo=ai.new(k,j.readoutHost,{
textSize=17,alignment=Enum.HorizontalAlignment.Right,transparency=1})j.readoutOdo:snap(j.display=='change'and j:
_formatChange(0)or j:_formatValue(j.value))j._accentGradients={j.strokeGradient,j.mainGradient}end function ae.
_setAccent(j,k,l)local m=b[k]j.strokeGradient.Color=m.stroke j.mainGradient.Color=m.fill if j.glow then j.glow.Color=f(m
)end local n,o=if l==1 then 14 elseif l==-1 then-10 else 2,if l==1 then Vector2.new(0.04,0.5)elseif l==-1 then Vector2.
new(-4E-2,0.5)else Vector2.new(0,0.5)for p,q in j._accentGradients do ag.tweenService:Create(q,e,{Rotation=n,Offset=o}):
Play()end end function ae._formatValue(j,k)return j.prefix..h(k)..j.suffix end function ae._formatChange(j,k)if j.
changeMode=='absolute'then return i(k)else return g(k)end end function ae._showValue(j,k,l,m,n)if j.numberEasing and not
n then k:to(j:_formatValue(l),l>=m)else k:snap(j:_formatValue(l))end end function ae._updateFullReadouts(j,k,l,m,n,o,p)j
:_showValue(j.valueOdo,k,l,p)if o then j.changeOdo:snap(o)j._lastChange=0 elseif j.numberEasing and not n then j.
changeOdo:to(j:_formatChange(m),m>=j._lastChange)j._lastChange=m else j.changeOdo:snap(j:_formatChange(m or 0))j.
_lastChange=m or 0 end end function ae._updateCompactReadout(j,k,l,m,n,o,p)if j.display=='change'then if o then j.
readoutOdo:snap(o)j._lastChange=0 elseif j.numberEasing and not n then j.readoutOdo:to(j:_formatChange(m),m>=j.
_lastChange)j._lastChange=m else j.readoutOdo:snap(j:_formatChange(m or 0))j._lastChange=m or 0 end else j:_showValue(j.
readoutOdo,k,l,p)end end function ae.Set(j,k)assert(typeof(k)=='number','Statistic:Set() - value must be a number, got '
..typeof(k))local l,m=j.value,not j._hasValue j.value=k j._hasValue=true if m then j._initialValue=k end local n=if j.
changeBaseline=='initial'then j._initialValue else l local o,p,q,r,s=m or n==k if o then p=0 r='neutral's=0 elseif n==0
then local t,u=if k>0 then'+'else'-',if j.changeMode=='percentage'then'\u{221e}%'else'\u{221e}'q=t..u r=if k>0 then
'positive'else'negative's=if k>0 then 1 else-1 elseif j.changeMode=='percentage'then p=((k-n)/math.abs(n))*100 s=if p>0
then 1 elseif p<0 then-1 else 0 r=if s==1 then'positive'elseif s==-1 then'negative'else'neutral'else p=k-n s=if p>0 then
1 elseif p<0 then-1 else 0 r=if s==1 then'positive'elseif s==-1 then'negative'else'neutral'end j:_setAccent(r,s)if j.
compact then j:_updateCompactReadout(k,l,p,o,q,m)else j:_updateFullReadouts(k,l,p,o,q,m)end end function ae.
ResetBaseline(j,k)local l,m,n=j.value,not j._hasValue,if typeof(k)=='number'then k else j.value j._initialValue=n j.
value=n j._hasValue=true j._lastChange=0 if j.compact then if j.display=='change'then j.readoutOdo:snap(j:_formatChange(
0))else j:_showValue(j.readoutOdo,n,l,m)end else j.changeOdo:snap(j:_formatChange(0))j:_showValue(j.valueOdo,n,l,m)end j
:_setAccent('neutral',0)end function ae._setShown(j,k,l)local m=j.window if j.compact then m:_reveal(j.main,{
BackgroundTransparency=if k then(j.window.theme.ElementTransparency or 0)else 1},l)m:_reveal(j.stroke,{Transparency=if k
then j.window.theme.ElementStrokeTransparency else 1},l)m:_reveal(j.card,{BackgroundTransparency=if k then 0 else 1},l)m
:_reveal(j.title,{TextTransparency=if k then 0 else 1},l)if j.iconLabel then m:_reveal(j.iconLabel,{ImageTransparency=if
k then 0 else 1},l)end j.readoutOdo:reveal(if k then 0 else 1,l)return end if k then m:_revealCommon(j,l)m:_reveal(j.
gradientContainer,{BackgroundTransparency=0},l)m:_reveal(j.glow,{Transparency=0.82},l)j.valueOdo:reveal(0,l)j.changeOdo:
reveal(0,l)else m:_hideCommon(j,l)m:_reveal(j.gradientContainer,{BackgroundTransparency=1},l)m:_reveal(j.glow,{
Transparency=1},l)j.valueOdo:reveal(1,l)j.changeOdo:reveal(1,l)end end function ae._minWidth(j)local k=40 if j.icon then
k+=26 end k+=ah.textWidth(j.window.theme.Font,16,al.resolve(j.name))local l=if j.display=='change'then j:_formatChange(0
)else j:_formatValue(j.value)k+=ah.textWidth(j.window.theme.Font,17,l)return k end aj(ae)return ae end)()end,[24]=
function()local aa,ab,ac=a(24)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Tab'local af=ab.Parent.
Parent.utility local ag,ah,ai,aj,ak,al,am=ac(af.variables),ac(af.ordering),ac(af.HapticEngine),ac(af.locale),ac(af.
pageHeading),ac(ab.Parent.search),ac(ab.Parent.tabSelector)local function b(c,d)for e,f in d do if f.__type=='Group'then
b(c,f.elements)else c:_unregisterControl(f)end if f.connections then for g,h in f.connections do c:Disconnect(h)end f.
connections=nil end if f._dragConnection then f._dragConnection:Disconnect()f._dragConnection=nil end if c.
_recordingKeybind==f then c._recordingKeybind=nil end if f._outsideClickConn then c:Disconnect(f._outsideClickConn)f.
_outsideClickConn=nil end end end local c,d=TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo
.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)function ae.new(e,f)f=if typeof(f)=='table'then f else{}local
g=setmetatable({window=assert(e,'Missing argument #1 (Window expected)'),name=f.name or f.Name,icon=f.icon or f.Icon,
neglectSelector=f.neglectSelector or f.NeglectSelector or false,customOrder=f.customOrder or f.CustomOrder or 0,
forgetState=f.forgetState or f.ForgetState or false,elements={},connections={}},ae)assert(g.name or g.icon,
'A tab needs a name or an icon.')if not g.neglectSelector then am.build(g,g.window.layout)end local h,i=e.layout.
tabPageLeftInset or 10,e.layout.tabPageRightInset or 10 g.tabPage=g.window:Create('ScrollingFrame',{Name=g.name,Size=
UDim2.new(1,-(h+i),1,0),Position=UDim2.new(0,h,0,68),AnchorPoint=Vector2.new(0,0.5),BorderSizePixel=0,
BackgroundTransparency=1,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,
ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=g.customOrder or 0,Parent=g.window.elements})if e.layout.mode==
'sidebar'then local j=e.sidebar.Size.X.Offset+h g.pageTitle=e:Create('TextLabel',{Name='PageTitle',Text=aj.t(g.name),
Position=UDim2.new(0,j,0.5,0),Size=UDim2.new(1,-(j+80),1,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,
BorderSizePixel=0,TextSize=20,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,
TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,Visible=false,ZIndex=3,Parent=e.topbar},{TextColor3=
'TitlingColor',FontFace='TitleFont'})end g.tabPageLayout=g.window:Create('UIListLayout',{Padding=UDim.new(0,7),
FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=if e.layout.
mode=='sidebar'then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=g.tabPage})g.window:Create('UIPadding',{PaddingTop=UDim.new(0,10),PaddingBottom=UDim.new(0,33),Parent
=g.tabPage})if not g.neglectSelector then table.insert(g.connections,g.window:Connect(g.topbarItemInteract.
MouseButton1Click,function()ai.click()g:Select()end))table.insert(g.connections,g.window:Connect(g.topbarItemInteract.
MouseEnter,function()if not g.window:_interactive()then return end if g.window.selectedTab~=g then g:_applyVisual(
'hover',d)g:_spinGradients()end end))table.insert(g.connections,g.window:Connect(g.topbarItemInteract.MouseLeave,
function()if g.window.selectedTab~=g then g:_applyVisual('unselected',d)end end))end return g end function ae.
_applyVisual(e,f,g)if e.neglectSelector or not e.topbarItem then return end local h=am.states[e.window.layout.mode][f]if
not h then return end am.applyVisual(e,h,g)end function ae._spinGradients(e)if e.neglectSelector then return end local f
=TweenInfo.new(0.7,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)for g,h in{e.topbarItemGradient,e.
topbarItemStrokeGradient}do h.Rotation=-270 ag.tweenService:Create(h,f,{Rotation=90}):Play()end end function ae.Select(e
,f)if e.window._sia then e.window._sia:tab(table.find(e.window.tabs,e)or 0)end if e.window._searching then al.close(e.
window,{showTabs=true,jumpTo=false})end e.window.selectedTab=e e.window:_jumpTo(e.tabPage)for g,h in e.window.tabs do if
h.pageTitle then h.pageTitle.Visible=h==e end end local g=f or not e.window:_interactive()if not e.neglectSelector and
not g then e:_applyVisual('selected',c)end for h,i in e.window.tabs do if i~=e.window.selectedTab then i:Deselect(g)end
end if e~=e.window.rfSettings and e.window.settingsAction and not g then ag.tweenService:Create(e.window.settingsAction.
iconLabel,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=0.6}):Play()end end
function ae.Deselect(e,f)if e.pageTitle then e.pageTitle.Visible=false end if not e.neglectSelector and not f then e:
_applyVisual('unselected',c)end end function ae._register(e,f,g)ak.collapse(e,f)table.insert(e.elements,f)if g then e.
window:_siaElement(f,g)end ah(f,#e.elements*10)e.window:_restoreLate(f)if not e.window.hidden then f:_setShown(true,true
)end return f end function ae.CreateButton(e,f)return e:_register(ac(ab.Parent.button).new(e,f),'button')end function ae
.CreateToggle(e,f)return e:_register(ac(ab.Parent.toggle).new(e,f),'toggle')end function ae.CreateSwitch(e,f)return e:
CreateToggle(f)end function ae.CreateSection(e,f)local g=e:_register(ac(ab.Parent.section).new(e,f))if e.window._sia
then e.window._sia:section(e.window:_siaTab(e),f and(f.name or f.Name))end return g end function ae.CreateText(e,f)
return e:_register(ac(ab.Parent.text).new(e,f))end function ae.CreateDivider(e,f)return e:_register(ac(ab.Parent.divider
).new(e,f))end function ae.CreateProgress(e,f)return e:_register(ac(ab.Parent.progress).new(e,f))end function ae.
CreateConsole(e,f)return e:_register(ac(ab.Parent.console).new(e,f))end function ae.CreateStat(e,f)return e:_register(
ac(ab.Parent.stat).new(e,f))end function ae.CreateSlider(e,f)return e:_register(ac(ab.Parent.slider).new(e,f),'slider')
end function ae.CreateDropdown(e,f)return e:_register(ac(ab.Parent.dropdown).new(e,f),'dropdown')end function ae.
CreateInput(e,f)return e:_register(ac(ab.Parent.input).new(e,f),'input')end function ae.CreateKeybind(e,f)return e:
_register(ac(ab.Parent.keybind).new(e,f),'keybind')end function ae.CreateColorPicker(e,f)return e:_register(ac(ab.Parent
.colorpicker).new(e,f),'colorpicker')end function ae.CreateGroup(e,f)return e:_register(ac(ab.Parent.group).new(e,f))end
function ae._moveElement(e,f,g)local h=table.find(e.elements,f)if not h then return end table.remove(e.elements,h)g=math
.clamp(g,1,#e.elements+1)table.insert(e.elements,g,f)for i,j in e.elements do ah(j,i*10)end end function ae.Remove(e)
local f=e.window if f._searching then al.close(f,{showTabs=true,jumpTo=f.selectedTab and f.selectedTab.tabPage})end
local g=table.find(f.tabs,e)if g then table.remove(f.tabs,g)end if f.selectedTab==e then f.selectedTab=nil for h,i in
ipairs(f.tabs)do if not i.neglectSelector then i:Select()break end end end b(f,e.elements)for h,i in e.connections do f:
Disconnect(i)end e.connections={}if e.topbarItem then f:DestroySubtree(e.topbarItem)end if e.pageTitle then f:
DestroySubtree(e.pageTitle)e.pageTitle=nil end if e.tabPage then f:DestroySubtree(e.tabPage)end e.topbarItem=nil e.
tabPage=nil e.elements={}end return ae end)()end,[25]=function()local aa,ab,ac=a(25)local ad return(function(...)local
ae={}ae.__index=ae ae.__type='TabSection'local af,ag,ah,ai,aj=ac(ab.Parent.Parent.utility.locale),ac(ab.Parent.Parent.
utility.log),20,6,3 local function ak(al)for am,b in al.tabs do if not b.neglectSelector then return true end end return
#al.tabSections>0 end function ae.new(al,am)am=if typeof(am)=='table'then am else{}local b=setmetatable({window=assert(
al,'Missing argument #1 (Window expected)'),name=am.name or am.Name or'Section',icon=am.icon or am.Icon},ae)if al.layout
.mode~='sidebar'then if not al._warnedTabSection then al._warnedTabSection=true ag.warn
[[Rayfield: Window:CreateSection needs the sidebar layout; it does nothing on the top strip.]]end b.inert=true return b
end b.main=al:Create('Frame',{Name=b.name,Size=UDim2.new(1,-ah*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,BorderSizePixel=0,Visible=false,Parent=al.tabList})b.padding=al:Create('UIPadding',{PaddingTop=
UDim.new(0,if ak(al)then ai else 0),PaddingBottom=UDim.new(0,aj),Parent=b.main})al:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.
HorizontalAlignment.Left,VerticalAlignment=Enum.VerticalAlignment.Top,Parent=b.main})if b.icon then b.iconLabel=al:
Create('ImageLabel',{Image=b.icon,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=0,
ImageTransparency=1,Parent=b.main},{ImageColor3='ContentColor'})end b.title=al:Create('TextLabel',{Text=af.t(b.name),
Size=UDim2.fromOffset(0,15),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Bottom,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,Parent=b.main},{TextColor3='ContentColor',FontFace='Font'})return b end function ae._setShown(al,am,b
)if not al.main then return end local c=al.window c:_reveal(al.title,{TextTransparency=if am then 0.6 else 1},b)if al.
iconLabel then c:_reveal(al.iconLabel,{ImageTransparency=if am then 0.65 else 1},b)end end function ae._setVisible(al,am
)if al.main then al.main.Visible=am end end function ae.Remove(al)local am=table.find(al.window.tabSections,al)if am
then table.remove(al.window.tabSections,am)end al.window:DestroySubtree(al.main)al.main=nil end return ae end)()end,[26]
=function()local aa,ab,ac=a(26)local ad return(function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai=ac(ae.
variables),ac(ae.functions),ac(ae.locale),{}local function aj(ak:string?):string if type(ak)~='string'or ak==''then
return'?'end local al=utf8.offset(ak,2)local am=if al then string.sub(ak,1,al-1)else ak return string.upper(am)end ai.
states={top={selected={background=0,stroke=0,content=0},hover={background=0.4,stroke=0.3,content=0.3},unselected={
background=0.8,stroke=0.65,content=0.5},hidden={background=1,stroke=1,content=1}},sidebar={selected={background=0.4,
stroke=0.18,content=0,shadow=0.8,accent=0,accentIcon=true},hover={background=0.7,stroke=0.8,content=0.3,shadow=1,accent=
0.7},unselected={background=1,stroke=1,content=0.5,shadow=1,accent=1},hidden={background=1,stroke=1,content=1,shadow=1,
accent=1}}}local function ak(al,am,b)al.topbarItemGradient=al.window:Create('UIGradient',{Rotation=90,Parent=am},{Color=
{'TabBackground',ag.toColorSequence}})al.topbarItemStrokeGradient=al.window:Create('UIGradient',{Rotation=90,Parent=b},{
Color={'TabStroke',ag.toColorSequence}})end local function al(am,b,c)if c and not am.icon then am.topbarItemInitial=am.
window:Create('TextLabel',{Text=aj(am.name),Size=UDim2.fromOffset(b,b),BorderSizePixel=0,BackgroundTransparency=1,
TextSize=b-4,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,Visible=false,
TextTransparency=1,Parent=am.topbarItemContainer},{TextColor3='TabColor',FontFace='Font'})end if am.icon then am.
topbarItemIcon=am.window:Create('ImageLabel',{Image=am.icon,Size=UDim2.fromOffset(b,b),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,Parent=am.topbarItemContainer},{ImageColor3='TabColor'})end if am.name then
am.topbarItemTitle=am.window:Create('TextLabel',{Text=ah.t(am.name),Size=UDim2.fromOffset(0,16),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.XY,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=am.topbarItemContainer},{TextColor3='TabColor',FontFace='Font'}
)end end local function am(b)b.topbarItem=b.window:Create('Frame',{Name=b.name,Size=UDim2.fromOffset(0,34),AutomaticSize
=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,BackgroundTransparency=1,Visible=
false,LayoutOrder=b.customOrder or 0,Parent=b.window.tabList})b.topbarItemInteract=b.window:Create('TextButton',{Active=
false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',TextTransparency=1,Parent=b.
topbarItem})b.window:Create('UICorner',{Parent=b.topbarItem},{CornerRadius='PillCornerRadius'})b.topbarItemStroke=b.
window:Create('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=Color3.fromRGB(255,255,255),Transparency=1,
Parent=b.topbarItem})b.topbarItemAccent=b.window:Create('Frame',{Name='ActiveAccent',AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,6,0.5,0),Size=UDim2.fromOffset(3,math.min(20,layout.rowHeight-12)),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=2,Parent=b.topbarItem},{BackgroundColor3='AccentColor'})b.window:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=b.topbarItemAccent})ak(b,b.topbarItem,b.topbarItemStroke)b.topbarItemContainer=b.
window:Create('Frame',{Size=UDim2.fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,
BorderSizePixel=0,Parent=b.topbarItem})b.window:Create('UIPadding',{PaddingLeft=UDim.new(0,13),PaddingRight=UDim.new(0,
14),Parent=b.topbarItemContainer})b.topbarItemLayout=b.window:Create('UIListLayout',{Padding=UDim.new(0,6),FillDirection
=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=b.topbarItemContainer})al(b,16,false)end local 
function b(c,d)c.topbarItem=c.window:Create('Frame',{Name=c.name,Size=UDim2.new(1,-d.rowInset*2,0,d.rowHeight),
BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,BackgroundTransparency=1,Visible=false,LayoutOrder=c.
customOrder or 0,Parent=c.window.tabList})c.topbarItemInteract=c.window:Create('TextButton',{Active=false,
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',TextTransparency=1,Parent=c.topbarItem})c.
window:Create('UICorner',{CornerRadius=UDim.new(0,d.rowCornerRadius),Parent=c.topbarItem})c.topbarItemAccent=c.window:
Create('Frame',{Name='ActiveAccent',AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,6,0.5,0),Size=UDim2.fromOffset(3
,math.min(20,d.rowHeight-12)),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=2,Parent=c.topbarItem},{BackgroundColor3
='AccentColor'})c.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=c.topbarItemAccent})c.topbarItemStroke=c.
window:Create('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=Color3.fromRGB(255,255,255),Transparency=1,
Parent=c.topbarItem})ak(c,c.topbarItem,c.topbarItemStroke)c.topbarItemShadow=c.window:Create('UIShadow',{BlurRadius=UDim
.new(0,20),Color=Color3.fromRGB(255,255,255),Offset=UDim2.new(0,0,0,-15),Spread=UDim2.new(0,10,0,-30),ZIndex=-1,
Transparency=1,Parent=c.topbarItem})c.topbarItemContainer=c.window:Create('Frame',{Size=UDim2.new(1,-d.rowPadding,0,24),
Position=UDim2.new(0,d.rowPadding,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,BorderSizePixel=0,
Parent=c.topbarItem})c.topbarItemLayout=c.window:Create('UIListLayout',{Padding=UDim.new(0,d.rowContentSpacing),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=c.topbarItemContainer})al(c,d.rowIconSize,true)end
function ai.build(c,d)if d.mode=='sidebar'then b(c,d)else am(c)end end function ai.setRowCollapsed(c,d,e)if e.mode~=
'sidebar'or not c.topbarItem then return end if c.topbarItemTitle then c.topbarItemTitle.Visible=not d end if c.
topbarItemInitial then c.topbarItemInitial.Visible=d end local f=if d then 0 else e.rowPadding c.topbarItemContainer.
Size=UDim2.new(1,-f,0,24)c.topbarItemContainer.Position=UDim2.new(0,f,0.5,0)c.topbarItemLayout.HorizontalAlignment=if d
then Enum.HorizontalAlignment.Center else Enum.HorizontalAlignment.Left end function ai.applyVisual(c,d,e)local f={[c.
topbarItem]={BackgroundTransparency=d.background},[c.topbarItemStroke]={Transparency=d.stroke}}if c.topbarItemAccent and
d.accent~=nil then f[c.topbarItemAccent]={BackgroundTransparency=d.accent}end if c.topbarItemIcon then f[c.
topbarItemIcon]={ImageTransparency=d.content}c.topbarItemIcon.ImageColor3=if d.accentIcon and c.window.theme.AccentColor
then c.window.theme.AccentColor else c.window.theme.TabColor end if c.topbarItemTitle then f[c.topbarItemTitle]={
TextTransparency=d.content}end if c.topbarItemInitial then f[c.topbarItemInitial]={TextTransparency=d.content}end if c.
topbarItemShadow and d.shadow then f[c.topbarItemShadow]={Transparency=d.shadow}end for g,h in f do if e then af.
tweenService:Create(g,e,h):Play()else for i,j in h do g[i]=j end end end end return ai end)()end,[27]=function()local aa
,ab,ac=a(27)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Tag'local af=ab.Parent.Parent.utility local
ag,ah,ai,aj,ak=ac(af.variables),ac(af.functions),ac(af.image),Color3.fromRGB(255,175,15),TweenInfo.new(0.25,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out)function ae.new(al,am)am=if typeof(am)=='table'then am else{}local b=
setmetatable({window=assert(al,'Missing argument #1 (Window expected)'),text=am.text or am.Text or am.title or am.Title,
icon=am.icon or am.Icon,color=am.color or am.Color or aj},ae)assert(b.icon or(b.text and b.text~=''),
'A Tag requires an icon, text, or both.')b.main=b.window:Create('Frame',{Name='Tag',Size=UDim2.fromOffset(10,24),
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=b.color,BorderSizePixel=0,LayoutOrder=am.order or am.Order or 0,
BackgroundTransparency=1,Parent=b.window.tagContainer})b.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=b.
main})b.window:Create('UIPadding',{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),Parent=b.main})b.window:
Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=b.main})local c=ah.contrastColor(b.color)b.
iconLabel=b.window:Create('ImageLabel',{Name='Icon',Image=b.icon or'',ImageColor3=c,Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,Visible=b.icon~=nil,ZIndex=5,ImageTransparency=1,Parent=b.main})b.title=b.window:Create(
'TextLabel',{Name='Title',AnchorPoint=Vector2.new(0,0.5),Size=UDim2.fromOffset(10,15),AutomaticSize=Enum.AutomaticSize.X
,BackgroundTransparency=1,Text=b.text or'',TextColor3=c,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=
true,RichText=true,Visible=b.text~=nil and b.text~='',LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=b.main},{FontFace
='Font'})b.window.tagContainer.Visible=true if not b.window.hidden then b:_setShown(true,ak)end return b end function ae
._setShown(al,am,b)local c,d=if am then 0 else 1,if typeof(b)=='TweenInfo'then b elseif b then ak else nil if d then ag.
tweenService:Create(al.main,d,{BackgroundTransparency=c}):Play()ag.tweenService:Create(al.iconLabel,d,{ImageTransparency
=c}):Play()ag.tweenService:Create(al.title,d,{TextTransparency=c}):Play()else al.main.BackgroundTransparency=c al.
iconLabel.ImageTransparency=c al.title.TextTransparency=c end end function ae.SetColor(al,am)al.color=am local b=ah.
contrastColor(am)ag.tweenService:Create(al.main,ak,{BackgroundColor3=am}):Play()ag.tweenService:Create(al.iconLabel,ak,{
ImageColor3=b}):Play()ag.tweenService:Create(al.title,ak,{TextColor3=b}):Play()end function ae.SetText(al,am)al.text=am
al.title.Text=am or''al.title.Visible=am~=nil and am~=''end function ae.SetIcon(al,am)al.icon=am ai.assign(al.iconLabel,
'Image',am)al.iconLabel.Visible=am~=nil end function ae.Set(al,am)if am.color or am.Color then al:SetColor(am.color or
am.Color)end if am.text or am.Text or am.title or am.Title then al:SetText(am.text or am.Text or am.title or am.Title)
end if am.icon~=nil or am.Icon~=nil then al:SetIcon(am.icon or am.Icon)end end function ae.Remove(al)al.window:
DestroySubtree(al.main)local am=table.find(al.window.tags,al)if am then table.remove(al.window.tags,am)end if#al.window.
tags==0 then al.window.tagContainer.Visible=false end end return ae end)()end,[28]=function()local aa,ab,ac=a(28)local
ad return(function(...)local ae={}ae.__index=ae ae.__type='Text'local af,ag,ah,ai,aj=ac(ab.Parent.Parent.utility.
moveable),ac(ab.Parent.Parent.utility.locale),16,14,0.45 function ae.new(ak,al)al=if typeof(al)=='table'then al else{}
local am=setmetatable({tab=assert(ak,'Missing argument #1 (Tab expected)'),window=ak.window,name=tostring(al.name or al.
Name or''),text=tostring(al.text or al.Text or''),icon=al.icon or al.Icon},ae)am.main=am.window:Create('Frame',{Size=
UDim2.new(1,-20,0,0),AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0,Name=if am.name~=''then am.name else'Text',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=am.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})am.stroke=am.window:StyleElementBody(am.main)am.window:Create('UIPadding',{PaddingTop=UDim.new(0,
14),PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,20),PaddingRight=UDim.new(0,20),Parent=am.main})am.window:
Create('UIListLayout',{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=am.main})am.titleRow=am.window:
Create('Frame',{Name='Title',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BorderSizePixel=0,
BackgroundTransparency=1,LayoutOrder=1,Parent=am.main})am.window:Create('UIListLayout',{FillDirection=Enum.FillDirection
.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Top,
Parent=am.titleRow})if am.icon then am.iconLabel=am.window:Create('ImageLabel',{Image=am.icon,Size=UDim2.fromOffset(16,
16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=am.titleRow},{ImageColor3='ContentColor'})end
am.title=am.window:Create('TextLabel',{Text=ag.t(am.name),Size=UDim2.new(1,if am.icon then-22 else 0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BorderSizePixel=0,BackgroundTransparency=1,RichText=true,TextSize=ah,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,TextTransparency=1,Parent=am.titleRow},{TextColor3='TitlingColor',
FontFace='Font'})am.body=am.window:Create('TextLabel',{Text=ag.t(am.text),Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BorderSizePixel=0,BackgroundTransparency=1,RichText=true,TextSize=ai,TextWrapped=true,TextXAlignment=
Enum.TextXAlignment.Left,LayoutOrder=2,TextTransparency=1,Parent=am.main},{TextColor3='ContentColor',FontFace='Font'})am
:_applyPresence()return am end function ae._applyPresence(ak)ak.titleRow.Visible=ak.name~=''or ak.icon~=nil ak.body.
Visible=ak.text~=''end function ae.Set(ak,al)ak.text=tostring(al)ak.window:_bindLocale(ak.body,'Text',ak.text)ak:
_applyPresence()end function ae.SetTitle(ak,al)ak.name=tostring(al)ak.window:_bindLocale(ak.title,'Text',ak.name)ak:
_applyPresence()end function ae._setShown(ak,al,am)if al then ak.window:_revealCommon(ak,am)else ak.window:_hideCommon(
ak,am)end ak.window:_reveal(ak.body,{TextTransparency=if al then aj else 1},am)end af(ae)return ae end)()end,[29]=
function()local aa,ab,ac=a(29)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Toast'local af=ab.Parent.
Parent.utility local ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r=ac(af.variables),ac(af.functions),ac(af.
constants),ac(af.image),ac(af.HapticEngine),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),
TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),24,32,18,18,10,28,12,8,140,320,6,UDim2.new(0.5,0,0.5,-180),UDim2.
new(0.5,0,0.5,180),UDim2.new(0.5,0,0.5,0)local function s(t)return math.clamp(#t*0.06+3,3,9)end local function t(u)if
type(u)=='number'then return'rbxassetid://'..tostring(u)end return u end function ae.new(u,v,w)v=if typeof(v)=='table'
then v else{}local x=setmetatable({window=assert(u,'Missing argument #1 (Window expected)'),title=v.title or v.Title or
'',subtitle=v.subtitle or v.Subtitle,icon=v.icon or v.Icon,avatar=v.avatar or v.Avatar,minWidth=v.minWidth or v.MinWidth
,subtitleAbove=v.subtitleAbove or v.SubtitleAbove or false,position=v.position or'Top',_hovered=false,_dismissed=false},
ae)x.duration=v.duration or v.Duration or s(x.title..(x.subtitle or''))local y=x.avatar~=nil and x.avatar~=0 local z=y
or(x.icon~=nil and x.icon~=0 and x.icon~='')x._iconImage=if y then aj.avatar(x.avatar,function(A)if x.iconLabel and not
x._dismissed and x.main.Parent then aj.assign(x.iconLabel,'Image',A)end end)elseif z then t(x.icon)else nil x._iconSize=
if y then f else e x._leftPad=if y then i else g x._rightPad=if y then j else h x._minWidth=math.clamp(x.minWidth or 0,m
,n)local A=x.subtitle~=nil and x.subtitle~=''x.main=x.window:Create('Frame',{Name='Toast',BackgroundTransparency=1,Size=
UDim2.new(0,0,0,0),BorderSizePixel=0,ZIndex=ai.zIndex.toast,Parent=w or x.window.toasts})x.window:Create('UIPadding',{
PaddingTop=UDim.new(0,l),Parent=x.main})x.body=x.window:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),
Size=UDim2.new(1,0,1,0),Position=if x.position=='Bottom'then q else p,AnchorPoint=Vector2.new(0.5,0.5),Active=true,
BorderSizePixel=0,ZIndex=ai.zIndex.toast,BackgroundTransparency=1,Parent=x.main})x.window:Create('UIGradient',{Rotation=
270,Offset=Vector2.new(0,-0.1),Parent=x.body},{Color={'WindowColor',ah.toColorSequence}})x.window:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=x.body})x.stroke=x.window:Create('UIStroke',{Transparency=1,Parent=x.body},{Color=
'SurfaceStroke'})x.shadow=x.window:CreateGlow(x.body,'ShadowColor',20,1)x.window:Create('UIPadding',{PaddingLeft=UDim.
new(0,x._leftPad),PaddingRight=UDim.new(0,x._rightPad),Parent=x.body})x.window:Create('UIListLayout',{FillDirection=Enum
.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.
Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,k),Parent=x.body})if z then x.iconLabel=x.window:Create(
'ImageLabel',{Image=x._iconImage,Size=UDim2.fromOffset(x._iconSize,x._iconSize),BackgroundColor3=Color3.fromRGB(255,255,
255),BorderSizePixel=0,LayoutOrder=1,ZIndex=ai.zIndex.toastContent,BackgroundTransparency=1,ImageTransparency=1,Parent=x
.body},if y then nil else{ImageColor3='ContentColor'})x.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=x.
iconLabel})end x.container=x.window:Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,A and 32
or 16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=2,ZIndex=ai.zIndex.toastContent,Parent=x.body})x.window:
Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,1),Parent=x.container})x.titleLabel=x.window:Create('TextLabel',
{Text=x.title,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,16),BackgroundTransparency=1,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=if x.subtitleAbove then 2 else 1,ZIndex=ai.zIndex.toastContent,
TextTransparency=1,Parent=x.container},{TextColor3='ContentColor',FontFace='TitleFont'})if A then x.subtitleLabel=x.
window:Create('TextLabel',{Text=x.subtitle,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,14),
BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=if x.subtitleAbove then 1 else
2,ZIndex=ai.zIndex.toastContent,TextTransparency=1,Parent=x.container},{TextColor3='ContentColor',FontFace='Font'})end x
.window._toastCount=(x.window._toastCount or 0)+1 x.main.LayoutOrder=-x.window._toastCount local B=x.window._liveToasts
if not B then B={}x.window._liveToasts=B end local C=B[x.main.Parent]if not C then C={}B[x.main.Parent]=C end x._live=C
table.insert(C,x)while#C>o do local D=table.remove(C,1)if D and D~=x then task.spawn(D._dismiss,D)end end x._connections
={x.window:Connect(x.body.MouseEnter,function()x._hovered=true end),x.window:Connect(x.body.MouseLeave,function()x.
_hovered=false end),x.window:Connect(x.body.InputBegan,function(D)if D.UserInputType==Enum.UserInputType.MouseButton1 or
D.UserInputType==Enum.UserInputType.Touch then x:_dismiss()end end)}task.spawn(function()x:_show()end)return x end
function ae._measure(u)local v,w=ah.textWidth(u.window.theme.TitleFont,16,u.title),if u.subtitleLabel then ah.textWidth(
u.window.theme.Font,14,u.subtitle)else 0 local x,y=math.max(v,w),if u.iconLabel then u._leftPad+u._iconSize+k else u.
_leftPad local z=math.clamp(y+x+u._rightPad,u._minWidth,n)if y+x+u._rightPad>n then local A=n-y-u._rightPad for B,C in{u
.titleLabel,u.subtitleLabel}do if C then C.AutomaticSize=Enum.AutomaticSize.None C.TextTruncate=Enum.TextTruncate.AtEnd
C.Size=UDim2.fromOffset(A,C.Size.Y.Offset)end end end local A=if u.subtitleLabel then 31 else 16 local B=math.max(A,if u
.iconLabel then u._iconSize else 0)+18 return z,B end function ae._show(u)if not u.main.Parent then return end ak.
notify()local v,w=u:_measure()if u._dismissed or not u.main.Parent then return end u.main.Size=UDim2.new(0,v,0,0)ag.
tweenService:Create(u.main,am,{Size=UDim2.new(0,v,0,w+l)}):Play()ag.tweenService:Create(u.body,al,{Position=r}):Play()ag
.tweenService:Create(u.body,b,{BackgroundTransparency=0}):Play()ag.tweenService:Create(u.stroke,b,{Transparency=0.9}):
Play()ag.tweenService:Create(u.shadow,c,{Transparency=0.6}):Play()ag.tweenService:Create(u.titleLabel,c,{
TextTransparency=0}):Play()task.wait(0.05)if u._dismissed or not u.main.Parent then return end if u.iconLabel then ag.
tweenService:Create(u.iconLabel,c,{BackgroundTransparency=0.95}):Play()ag.tweenService:Create(u.iconLabel,c,{
ImageTransparency=0}):Play()end task.wait(0.05)if u._dismissed or not u.main.Parent then return end if u.subtitleLabel
then ag.tweenService:Create(u.subtitleLabel,c,{TextTransparency=0.5}):Play()end local x=0 while x<u.duration and not u.
_dismissed and u.main.Parent do local y=task.wait()if not u._hovered then x+=y end end u:_dismiss()end function ae.
_dismiss(u)if u._dismissed then return end u._dismissed=true local v=u._live local w=v and table.find(v,u)if v and w
then table.remove(v,w)end if not u.main.Parent then return end ag.tweenService:Create(u.body,b,{BackgroundTransparency=1
}):Play()ag.tweenService:Create(u.stroke,b,{Transparency=1}):Play()ag.tweenService:Create(u.shadow,c,{Transparency=1}):
Play()ag.tweenService:Create(u.titleLabel,c,{TextTransparency=1}):Play()if u.subtitleLabel then ag.tweenService:Create(u
.subtitleLabel,c,{TextTransparency=1}):Play()end if u.iconLabel then ag.tweenService:Create(u.iconLabel,c,{
ImageTransparency=1,BackgroundTransparency=1}):Play()end ag.tweenService:Create(u.body,d,{Size=UDim2.new(1,-60,1,0)}):
Play()local x=ag.tweenService:Create(u.main,d,{Size=UDim2.new(0,u.main.Size.X.Offset,0,0)})x:Play()x.Completed:Wait()if
not u.main.Parent then return end for y,z in u._connections do u.window:Disconnect(z)end u.window:DestroySubtree(u.main)
end return ae end)()end,[30]=function()local aa,ab,ac=a(30)local ad return(function(...)local ae={}ae.__index=ae ae.
__type='Toggle'local af=ab.Parent.Parent.utility local ag,ah,ai,aj,ak,al=ac(af.variables),ac(af.functions),ac(af.
moveable),ac(af.lockable),ac(af.locale),ac(af.HapticEngine)function ae.new(am,b)b=if typeof(b)=='table'then b else{}
local c=setmetatable({tab=assert(am,'Missing argument #1 (Tab expected)'),window=am.window,name=b.name or b.Name or
'Switch',icon=b.icon or b.Icon,description=b.description or b.Description,forgetState=b.forgetState or b.ForgetState or
am.forgetState,compact=am.compact or false,flag=b.flag or b.Flag or(not(b.forgetState or b.ForgetState or am.forgetState
)and ah.deriveFlagFromName(b.name or b.Name or'Switch')or nil),callback=b.callback or b.Callback or function()end,value=
if(b.value or b.Value)~=nil then(b.value or b.Value)else false},ae)c.window:_registerControl(c)if c.compact then c:
_buildCompact()else c:_buildFull()end if c.description and not c.compact then c.descriptor=ac(ab.Parent.descriptor).new(
c.tab,{description=c.description})end return c end function ae._buildSwitch(am,b)local c=am.window am.functionContainer=
c:Create('Frame',{BorderSizePixel=0,Size=UDim2.fromOffset(50,21),BackgroundTransparency=1,Parent=b},{BackgroundColor3=
'ToggleTrack'})c:Create('UICorner',{CornerRadius=UDim.new(0,15),Parent=am.functionContainer})am.containerStroke=c:
Create('UIStroke',{Transparency=1,Parent=am.functionContainer},{Color='SurfaceStroke'})am.indicator=c:Create('Frame',{
BorderSizePixel=0,Size=UDim2.fromOffset(25,17),Position=am.value and UDim2.new(1,-28,0.5,0)or UDim2.new(1,-47,0.5,0),
AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=am.value and am.window.theme.AccentColor or am.window.theme.
ToggleKnobOff,BackgroundTransparency=1,Parent=am.functionContainer})c:Create('UICorner',{CornerRadius=UDim.new(1,0),
Parent=am.indicator})am.indicatorStroke=c:Create('UIStroke',{Color=am.value and am.window.theme.AccentStroke or Color3.
fromRGB(255,255,255),Transparency=1,Parent=am.indicator})am.indicatorGlow=c:CreateGlow(am.indicator,'AccentColor',20,1)
am.overlay=c:Create('Frame',{BorderSizePixel=0,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),AnchorPoint=
Vector2.new(0,0),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=am.functionContainer},{
Visible='DarkToggleOverlay'})c:Create('UICorner',{CornerRadius=UDim.new(0,15),Parent=am.overlay})am.overlayGradient=c:
Create('UIGradient',{Rotation=90,Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(30,30,30)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(30,30,30))},Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(1,0.35)},Parent=am.overlay})return am.functionContainer end function ae._performToggle(am)al.
click()am.value=not am.value am:_animateIndicator()am.window:_siaUsed(am,if am.value then'on'else'off',am.value)am.
window:_runGuarded(am,am.callback,am.value)am.window:_persist(am)end function ae._buildFull(am)local b=am.window am.main
=b:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=am.name,BackgroundColor3=Color3.fromRGB(255,255,255
),BackgroundTransparency=1,Parent=am.tab.tabPage},{BackgroundTransparency='ElementTransparency'})am.stroke=b:
StyleElementBody(am.main)am.hoverOverlay=b:CreateHoverOverlay(am.main)am.container=b:Create('Frame',{BorderSizePixel=0,
Parent=am.main,Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1})am.containerLayout=b:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.
Left,Parent=am.container})if am.icon then am.iconLabel=b:Create('ImageLabel',{Image=am.icon,Size=UDim2.fromOffset(16,16)
,BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=am.container},{ImageColor3='ContentColor'})end am
.title=b:Create('TextLabel',{Text=ak.t(am.name),Size=UDim2.fromOffset(250,16),BorderSizePixel=0,BackgroundTransparency=1
,TextSize=16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,Parent=am.container},{TextColor3='ContentColor',FontFace='Font'})am.interact=b:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.new(1,0,1,0),BorderSizePixel=0,Position=UDim2.fromScale(1,0.5),AnchorPoint=Vector2.
new(1,0.5),TextTransparency=1,ZIndex=10,Parent=am.main})am:_buildSwitch(am.main)am.functionContainer.Position=UDim2.new(
1,-15,0,20)am.functionContainer.AnchorPoint=Vector2.new(1,0.5)am.window:_wireElementHover(am)am.window:ConnectFor(am,am.
interact.MouseButton1Click,function()ag.tweenService:Create(am.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Transparency=1}):Play()ag.tweenService:Create(am.main,TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-26,0,41)}):Play()am:_performToggle()task.wait(0.11)ag.
tweenService:Create(am.main,TweenInfo.new(0.25,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,
-20,0,41)}):Play()ag.tweenService:Create(am.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
Transparency=am.window.theme.ElementStrokeTransparency}):Play()end)end function ae._buildCompact(am)local b=am.window am
.main,am.stroke,am.interact=b:_buildCompactRow(am.tab,am.name,10)am.hoverOverlay=am.interact b:Create('UIPadding',{
PaddingLeft=UDim.new(0,15),PaddingRight=UDim.new(0,15),Parent=am.interact})b:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.
SpaceBetween,Padding=UDim.new(0,10),Parent=am.interact})am.container=b:Create('Frame',{AutomaticSize=Enum.AutomaticSize.
X,Size=UDim2.fromOffset(0,16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=0,Parent=am.interact})b:Create(
'UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=am.container})b:Create('UIListLayout',{Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,Parent=am.container})if am.icon then am.iconLabel=b:Create('ImageLabel',{Image=am.icon,Size=
UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ImageTransparency=1,Parent=am.container
},{ImageColor3='ContentColor'})end am.title=b:Create('TextLabel',{Text=ak.t(am.name),Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.
TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,TextTransparency=1,Parent=am.container},{
TextColor3='ContentColor',FontFace='Font'})b:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=am.title})am:
_buildSwitch(am.interact)am.functionContainer.LayoutOrder=1 am.window:_wireElementHover(am)am.window:ConnectFor(am,am.
interact.MouseButton1Click,function()ag.tweenService:Create(am.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Transparency=1}):Play()am:_performToggle()task.wait(0.11)ag.tweenService:Create(am.stroke,
TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=am.window.theme.
ElementStrokeTransparency}):Play()end)end function ae._animateIndicator(am)local b=TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out)if am.indicatorGlow then ag.tweenService:Create(am.indicatorGlow,b,{Transparency=am
.value and am.window.theme.AccentGlow or 1}):Play()end if am.value then ag.tweenService:Create(am.indicator,b,{Position=
UDim2.new(1,-28,0.5,0),BackgroundColor3=am.window.theme.AccentColor,BackgroundTransparency=0}):Play()ag.tweenService:
Create(am.indicatorStroke,b,{Color=am.window.theme.AccentStroke,Transparency=0}):Play()else ag.tweenService:Create(am.
indicator,b,{Position=UDim2.new(1,-47,0.5,0),BackgroundColor3=am.window.theme.ToggleKnobOff,BackgroundTransparency=am.
window.theme.ToggleKnobOffTransparency}):Play()ag.tweenService:Create(am.indicatorStroke,b,{Color=Color3.fromRGB(255,255
,255),Transparency=0.7}):Play()end end local am,b=TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.
Out),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out,0,false,0.35)function ae._setShown(c,d,e)
local f=c.window if d then f:_revealCommon(c,e)f:_reveal(c.indicator,{BackgroundColor3=c.value and f.theme.AccentColor
or f.theme.ToggleKnobOff,BackgroundTransparency=c.value and 0 or f.theme.ToggleKnobOffTransparency},e,am)f:_reveal(c.
indicatorStroke,{Color=c.value and f.theme.AccentStroke or Color3.fromRGB(255,255,255),Transparency=c.value and 0 or 0.7
},e,am)f:_reveal(c.indicatorGlow,{Transparency=c.value and f.theme.AccentGlow or 1},e,b)f:_reveal(c.overlay,{
BackgroundTransparency=0},e,am)f:_reveal(c.containerStroke,{Transparency=0.85},e,am)f:_reveal(c.functionContainer,{
BackgroundTransparency=f.theme.ToggleTrackTransparency},e,am)else f:_hideCommon(c,e)f:_reveal(c.indicator,{
BackgroundTransparency=1},e,am)f:_reveal(c.indicatorStroke,{Transparency=1},e,am)f:_reveal(c.indicatorGlow,{Transparency
=1},e,b)f:_reveal(c.overlay,{BackgroundTransparency=1},e,am)f:_reveal(c.containerStroke,{Transparency=1},e,am)f:_reveal(
c.functionContainer,{BackgroundTransparency=1},e,am)end end function ae._refreshTheme(c)local d,e,f=c.window.theme,
TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),ag.tweenService f:Create(c.functionContainer,e,{
BackgroundTransparency=d.ToggleTrackTransparency}):Play()f:Create(c.indicator,e,{BackgroundColor3=c.value and d.
AccentColor or d.ToggleKnobOff,BackgroundTransparency=c.value and 0 or d.ToggleKnobOffTransparency}):Play()f:Create(c.
indicatorStroke,e,{Color=c.value and d.AccentStroke or Color3.fromRGB(255,255,255)}):Play()if c.indicatorGlow then f:
Create(c.indicatorGlow,e,{Transparency=c.value and d.AccentGlow or 1}):Play()end end function ae._minWidth(c)local d=90
if c.icon then d+=21 end d+=ah.textWidth(c.window.theme.Font,16,ak.resolve(c.name))return d end ai(ae)aj(ae)function ae.
Set(c,d,e)local f=c.value~=d c.value=d if f then c:_animateIndicator()end if not e then c.window:_runGuarded(c,c.
callback,c.value)c.window:_persist(c)end end return ae end)()end,[31]=function()local aa,ab,ac=a(31)local ad return(
function(...)local ae=ab.Parent.Parent.utility local af,ag,ah,ai,aj,ak,al,am,b,c,d,e,f,g,h=ac(ae.image),ac(ae.functions)
,ac(ae.persistence),ac(ae.constants),ac(ae.locale),ac(ae.log),ac(ae.HapticEngine),ac(ae.windowSizing),ac(ae.layouts),ac(
ab.Parent.chrome),ac(ab.Parent.search),ac(ab.Parent.sidebar),ac(ae.variables),ab.Parent.Parent.themes,{}h.__index=h
local i,j,k,l,m=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),UDim2.fromOffset(185,50),UDim2.
fromOffset(50,50),UDim2.new(0.5,0,0,20),UDim2.new(0.5,0,0,12)local n,o,p,q,r,s,t,u,v=UDim2.new(0.5,0,0,l.Y.Offset+j.Y.
Offset+12),TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),320,41,0.55,0.55,0.04,8,2 local function w
(x,y):UDim2 local z=f.workspace.CurrentCamera return am.fit(z and z.ViewportSize,x,y)end local x,y={'TopLeftRadius',
'TopRightRadius','BottomLeftRadius','BottomRightRadius'},(function()return(pcall(function()local x=Instance.new
'UICorner'x.TopLeftRadius=UDim.new(0,1)x:Destroy()end))end)()local function z(A)return if A then b.sidebar else b.top
end local A={WindowColor=true,SidebarGradient=true,ElementGradient=true,ElementStrokeGradient=true,TabBackground=true,
TabStroke=true,SliderProgress=true}local function B(C)local D=math.clamp(tonumber(C)or 0,0,1)return NumberSequence.new{
NumberSequenceKeypoint.new(0,1-D),NumberSequenceKeypoint.new(0.52,1-D*0.55),NumberSequenceKeypoint.new(1,1)}end local 
function C(D,E)if A[D]and typeof(E)=='Color3'then return ColorSequence.new(E)end return E end local function D(E)return
if typeof(E)=='ColorSequence'then E.Keypoints[1].Value else E end local function E(F,G)local H=F._toastsTop if not H
then return end local I=if F._collapsedShown then n else m if not G or H.Position==I then H.Position=I return end f.
tweenService:Create(H,o,{Position=I}):Play()end local function F(G,H)local I=0.299*G.R+0.587*G.G+0.114*G.B local J=if I>
0.5 then Color3.new(0,0,0)else Color3.new(1,1,1)return G:Lerp(J,H)end local function G(H,I)if I.ElementGradient then
local J=D(H.ElementGradient)if I.ElementStroke==nil then H.ElementStroke=F(J,0.28)end if I.ElementStrokeGradient==nil
then H.ElementStrokeGradient=ColorSequence.new(F(J,0.4))end if I.ElementStrokeHover==nil then H.ElementStrokeHover=F(J,
0.52)end end if I.TabBackground and I.TabStroke==nil then H.TabStroke=ColorSequence.new(F(D(H.TabBackground),0.4))end
end local function H(I)if typeof(I)=='table'then return I elseif typeof(I)=='string'then local J=g:FindFirstChild(string
.lower(I))if J then return ac(J)end ak.warn("Rayfield: unknown theme '"..I.."', using default")elseif I~=nil then ak.
warn[[Rayfield: invalid theme (expected a built-in name or a theme table), using default]]end return ac(g.default)end
local function I(J)local K,L=table.clone(ac(g.default)),H(J)for M,N in L do K[M]=C(M,N)end if typeof(J)=='table'then G(K
,L)end local M=if typeof(J)=='table'then J else nil if not(M and(M.Font or M.font))then K.Font=f.brandFont(Enum.
FontWeight.Medium)end if not(M and(M.TitleFont or M.titleFont))then K.TitleFont=f.brandFont(Enum.FontWeight.SemiBold)end
return K end function h.new(J)J=if typeof(J)=='table'then J else{}if J.translations or J.Translations then aj.register(J
.translations or J.Translations)end if J.translator or J.Translator then aj.translator=J.translator or J.Translator end
aj.setActive(J.locale or J.Locale or aj.detect())local K=J.fallbackFont or J.FallbackFont if K then f.setFallbackFont(K)
end local L,M=z(J.sidebarLayout or J.SidebarLayout or J.sidebarlayout),J.size or J.Size if typeof(M)=='UDim2'then M=
Vector2.new(M.X.Offset,M.Y.Offset)else local N,O=tonumber(J.width or J.Width),tonumber(J.height or J.Height)if N or O
then local P=am.profile(L.mode).defaultSize M=Vector2.new(N or P.X,O or P.Y)else M=nil end end local N=setmetatable({
name=J.name or J.Name or'Rayfield Window',subheading=J.subtitle or J.Subtitle,layout=L,_preferredSize=M,size=w(L.mode,M)
,instances={},connections={},icon=J.icon or J.Icon,showName=J.showName or J.ShowName or'Rayfield',showIcon=J.showIcon or
J.ShowIcon or ai.icons.rayfield,showIconOnly=J.showIconOnly or J.ShowIconOnly or false,sidebarActions=J.sidebarActions
or J.SidebarActions or false,profileText=J.profile or J.Profile,themeProperties={},localeProperties={},tabs={},
tabSections={},tags={},selectedTab=nil,theme=I(J.theme or J.Theme),controls={},configuration=(function()local N=J.
configuration or J.Configuration if not N then return{}end return{autoSave=N.autoSave or N.AutoSave,autoLoad=N.autoLoad
or N.AutoLoad,fileName=N.fileName or N.FileName,customFolder=N.customFolder or N.CustomFolder}end)()},h)N.Flags=
setmetatable({},{__index=function(O,P)local Q=N.controls[P]return Q and Q.value end,__newindex=function(O,P,Q)local R=N.
controls[P]if not R then ak.warn("Rayfield: no flag '"..tostring(P).."' to set")return end R:Set(Q)end,__iter=function()
local O return function()local P O,P=next(N.controls,O)if O then return O,P.value end return nil end end})N.settings={
toggleKeybind=Enum.KeyCode.K,mouseOverride=true,keepOnScreen=true,welcomeToast=true,haptics=true,showProfile=false,
usageAnalytics=true}N.screenGui=N:Create('ScreenGui',{Name=f.httpService:GenerateGUID(false),IgnoreGuiInset=true,
ResetOnSpawn=false,Enabled=true,DisplayOrder=ai.displayOrder.window,ZIndexBehavior=Enum.ZIndexBehavior.Global,Parent=f.
guiContainer})N.main=N:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),Name=N.name,ZIndex=1,AnchorPoint=
Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.fromOffset((N.size.X.Offset-50),0),
BackgroundTransparency=1,Visible=false,Parent=N.screenGui})N.drag=ac(ab.Parent.drag).new(N)N.windowCorner=N:Create(
'UICorner',{Parent=N.main},{CornerRadius='CornerRoundness'})N.windowStroke=N:Create('UIStroke',{Transparency=1,Parent=N.
main},{Color='SurfaceStroke'})N.windowGradient=N:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),Parent=N.
main},{Color={'WindowColor',ag.toColorSequence}})N.vignette=N:Create('Frame',{Name='WindowVignette',Size=UDim2.
fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=1,Parent=N.main})N:Create(
'UICorner',{Parent=N.vignette},{CornerRadius='CornerRoundness'})N.vignetteEdges={}local O={{name='VignetteLeft',position
=UDim2.fromScale(0,0),size=UDim2.new(0.32,0,1,0),rotation=0},{name='VignetteRight',position=UDim2.fromScale(0.68,0),size
=UDim2.new(0.32,0,1,0),rotation=180},{name='VignetteTop',position=UDim2.fromScale(0,0),size=UDim2.new(1,0,0.24,0),
rotation=90},{name='VignetteBottom',position=UDim2.fromScale(0,0.76),size=UDim2.new(1,0,0.24,0),rotation=270}}for P,Q in
O do local R=N:Create('Frame',{Name=Q.name,Position=Q.position,Size=Q.size,BackgroundTransparency=1,BorderSizePixel=0,
ZIndex=1,Parent=N.vignette},{BackgroundColor3='VignetteColor'})N:Create('UIGradient',{Rotation=Q.rotation,Parent=R},{
Transparency={'VignetteOpacity',B}})table.insert(N.vignetteEdges,R)end N.bottomFade=N:Create('Frame',{BackgroundColor3=
Color3.fromRGB(255,255,255),BorderSizePixel=0,AnchorPoint=Vector2.new(1,1),Position=UDim2.fromScale(1,1),Size=N.layout.
fadeSize,ZIndex=ai.zIndex.bottomFade,BackgroundTransparency=1,Parent=N.main})N.bottomFadeCorner=N:_roundCorners(N.
bottomFade,N.layout.fadeCorners)N.bottomFadeGradient=N:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,0.2),
Transparency=N.layout.fadeTransparency,Parent=N.bottomFade},{Color={'WindowColor',function(P)return ColorSequence.new(ag
.toColorSequence(P).Keypoints[1].Value)end}})N.topbar=N:Create('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,N.
layout.topbarHeight),Active=true,Parent=N.main})N.topContainer=N:Create('Frame',{Size=UDim2.new(0,300,0,24),Position=
UDim2.new(0,25,0.5,0),AutomaticSize=Enum.AutomaticSize.Y,AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,Parent=
N.topbar})N.topContainerLayout=N:Create('UIListLayout',{Padding=UDim.new(0,8),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=
Enum.SortOrder.LayoutOrder,Parent=N.topContainer})N.titleContainer=N:Create('Frame',{Size=UDim2.fromOffset(50,24),
Position=UDim2.new(0,25,0.5,0),AutomaticSize=Enum.AutomaticSize.XY,AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency
=1,LayoutOrder=1,Parent=N.topContainer})N.titleContainerLayout=N:Create('UIListLayout',{Padding=UDim.new(0,3),
FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Parent=N.titleContainer})if N.name then N.title=N:Create('TextLabel',{Text=aj.t(N.name),FontFace=f.
brandFont(Enum.FontWeight.Medium),Size=UDim2.fromOffset(50,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency
=1,TextSize=20,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,TextTransparency=1,Parent=N.titleContainer},{
FontFace='Font',TextColor3='TitlingColor'})end if N.icon then N.topbarIcon=N:Create('ImageLabel',{Image=N.icon,
BackgroundTransparency=1,Size=UDim2.fromOffset(32,32),ImageTransparency=1,Parent=N.topContainer},{ImageColor3=
'TitlingColor'})end if N.subheading then N.subtitle=N:Create('TextLabel',{Text=aj.t(N.subheading),Size=UDim2.fromOffset(
50,12),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,TextTransparency=1,Parent=N.titleContainer},{TextColor3='TitlingColor',FontFace='Font'})end N.
tagContainer=N:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,25,0.5,0),Size=UDim2.fromOffset(50,24
),AutomaticSize=Enum.AutomaticSize.XY,BackgroundTransparency=1,LayoutOrder=2,Visible=false,Parent=N.topContainer})N.
tagContainerLayout=N:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=N.tagContainer})N.
windowShadow=N:CreateGlow(N.main,'ShadowColor',20,1)N.elements=N:Create('Frame',{Size=UDim2.new(1,0,1,-N.layout.
chromeHeight),Position=UDim2.fromScale(1,1),AnchorPoint=Vector2.new(1,1),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,BackgroundTransparency=1,ClipsDescendants=true,Parent=N.main})N.elementsLayout=N:Create('UIPageLayout'
,{Padding=UDim.new(0,0),FillDirection=N.layout.pageDirection,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,ScrollWheelInputEnabled=false,
GamepadInputEnabled=false,TouchInputEnabled=false,EasingStyle=Enum.EasingStyle.Exponential,TweenTime=0.4,Parent=N.
elements})if N.layout.mode=='sidebar'then e.build(N,N.layout)e.applyWidth(N,b.railWidthFor(N.layout,N.size.X.Offset))
else N.tabList=N:Create('ScrollingFrame',{Name='Tabs',Active=true,Size=UDim2.new(1,0,0,N.layout.tabStripHeight),Position
=UDim2.new(0.5,0,0,N.layout.tabStripTop),AnchorPoint=Vector2.new(0.5,0),BackgroundTransparency=1,AutomaticCanvasSize=
Enum.AutomaticSize.X,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollBarImageTransparency=1,ScrollingDirection=
Enum.ScrollingDirection.X,Parent=N.main})N.tabListLayout=N:Create('UIListLayout',{Padding=UDim.new(0,7),FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=N.tabList})N:Create('UIPadding',{PaddingLeft=UDim.
new(0,22),PaddingRight=UDim.new(0,10),Parent=N.tabList})end N.actionContainer=N:Create('Frame',{AnchorPoint=Vector2.new(
1,0.5),AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,24),Position=UDim2.new(1,-20,0.5,0),
BackgroundTransparency=1,Parent=N.topbar})N.actionsListLayout=N:Create('UIListLayout',{Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Right,SortOrder=Enum.SortOrder.LayoutOrder,Parent=N.actionContainer})N.rfSettings=N:CreateTab{name=
'Rayfield Settings',customOrder=1000,neglectSelector=true,forgetState=true}ac(ab.Parent.action).new(N,{name='Close',icon
=ai.icons.close,order=1,callback=function()N:ToggleHide()end})N.minimiseAction=ac(ab.Parent.action).new(N,{name=
'Minimise',icon=ai.icons.minimise,order=2,callback=function()N:ToggleMinimise()end})N.settingsAction=ac(ab.Parent.action
).new(N,{name='Settings',icon=ai.icons.settings,order=3,linkedTab=N.rfSettings,callback=function()N.rfSettings:Select()
end})d.build(N)N:_applyRailWidth()if N.layout.mode=='sidebar'and not N.sidebarActions then N.minimiseAction.action.
Visible=false N.settingsAction.action.Visible=false N.searchAction.action.Visible=false end N.unloaded=false N.minimised
=false N.hidden=true N.animating=false N._revealing=false N.hasShownOnce=false N._collapsedShown=false N:LoadSettings()
if N.layout.mode=='sidebar'then local P=J.showProfile if P==nil then P=J.ShowProfile end if type(P)=='boolean'then N.
settings.showProfile=P end if N.hideHintKey then N.hideHintKey.Text=N.settings.toggleKeybind.Name end e.reflowProfile(N)
e.setSubtitle(N,N.profileText)end al.setContainer(N.screenGui)al.setEnabled(N.settings.haptics)N:_siaStart(J)c.
buildCollapsedFace(N)N:_bindKeybind()N:_bindMouseOverride()N:_bindTopbarDrag()N:_watchViewport()N:_buildSettingsUI()N:
_syncLiveAnimation()return N end function h._syncLiveAnimation(J)if not J.theme.LiveAnimation then J._liveAnimating=
false return end if J._liveAnimating then return end J._liveAnimating=true J._liveGeneration=(J._liveGeneration or 0)+1
local K=J._liveGeneration task.spawn(function()local L,M=true,TweenInfo.new(10,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out)while J._liveGeneration==K and J._liveAnimating and not J.unloaded do local N=f.tweenService:Create(
J.windowGradient,M,{Offset=Vector2.new(if L then 0.4 else-0.2,0),Rotation=(if L then 220 else 280)})J._liveTween=N N:
Play()N.Completed:Wait()L=not L end if J._liveGeneration==K then J._liveAnimating=false J._liveTween=nil end end)end
function h.ChangeTheme(J,K)local L=if typeof(K)=='table'then K else I(K)for M,N in L do J.theme[M]=C(M,N)end if typeof(K
)=='table'then G(J.theme,L)end for M,N in J.themeProperties do for O,P in N do local Q=if typeof(P)=='table'then P[2](J.
theme[P[1] ])else J.theme[P]if typeof(Q)=='Color3'or typeof(Q)=='number'then f.tweenService:Create(M,TweenInfo.new(0.5,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{[O]=Q}):Play()else M[O]=Q end end end if J.hidden then J.
_themeRefreshPending=true else J:_refreshElementThemes()end J:_syncLiveAnimation()end function h._refreshElementThemes(J
)for K,L in J.tabs do for M,N in L.elements do if N._refreshTheme then N:_refreshTheme()end end end end function h.
CreateTab(J,K)assert(not J.unloaded,'Cannot create a tab on an unloaded window.')local L=ac(ab.Parent.tab).new(J,K)table
.insert(J.tabs,L)if J._sia then J._sia:tabName(#J.tabs,L.name)end if not L.neglectSelector then local M=true for N,O in
J.tabs do if O~=L and not O.neglectSelector then M=false break end end if M then L:Select(true)end if not J.hidden and
not J.minimised then L.topbarItem.Visible=true L:_applyVisual(if J.selectedTab==L then'selected'else'unselected',
TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))end end if J.layout.mode=='sidebar'and J.
tabSearchInput and J.tabSearchInput.Text~=''then e.filterTabs(J,J.tabSearchInput.Text)end return L end function h.
CreateSection(J,K)assert(not J.unloaded,'Cannot create a section on an unloaded window.')local L=ac(ab.Parent.tabSection
).new(J,K)table.insert(J.tabSections,L)if not L.inert and not J.hidden and not J.minimised then L:_setVisible(true)L:
_setShown(true,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))end return L end function h.
_setTabSectionsShown(J,K,L)for M,N in J.tabSections do N:_setShown(K,L)end end function h._setTabSectionsVisible(J,K)for
L,M in J.tabSections do M:_setVisible(K)end end function h.CreateTag(J,K)assert(not J.unloaded,
'Cannot create a tag on an unloaded window.')local L=ac(ab.Parent.tag).new(J,K)table.insert(J.tags,L)return L end
function h._siaStart(J,K)if not J.settings.usageAnalytics or f.runService:IsStudio()then return end local L=false pcall(
function()L=getgenv().RAYFIELD_ANALYTICS==false end)if L then return end local M,N=pcall(function()return ac(ab.Parent.
Parent.utility.sia).new{token=ai.siaToken,lib='gen2',libVersion=ai.version,subtitle=K and(K.subtitle or K.Subtitle),
theme=if typeof(K and K.theme)=='string'then K.theme elseif K and K.theme~=nil then'custom'else'default',script={name=K
and K.name,id=K and K.scriptId,token=K and K.scriptToken}}end)if M then J._sia=N N:window'open'end end local J={[true]=1
,[false]=0}function h._siaTab(K,L)if L==K.rfSettings then return 0 end return table.find(K.tabs,L)or 0 end function h.
_siaElement(K,L,M)if not K._sia then return end L._sia=K._sia:element(M,L.name,K:_siaTab(L.tab))L._siaKind=M if L.
description then K._sia:describe(L._sia,L.description)end K:_siaState(L)end function h._siaUsed(K,L,M,N)if not K._sia or
not L._sia then return end if type(N)=='boolean'then N=J[N]end K._sia:used(L._sia,M,N)end function h._registerControl(K,
L)if not L.flag or L.flag==''or L.forgetState then return end local M=L.flag if K.controls[M]then local N=2 while K.
controls[M..N]do N+=1 end M=M..N ak.warn("Rayfield: duplicate config flag '"..L.flag.."', saving this one as '"..M..
"'. Set a unique flag to keep it stable across sessions.")end L.flag=M K.controls[M]=L return M end function h.
_restoreLate(K,L)if not K._loadedConfig or not L.flag or L.forgetState then return end local M=K._loading K._loading=
true ah.applyTo(L,K._loadedConfig[L.flag])K._loading=M end function h._siaState(K,L)if not K._sia or not L._sia then
return end local M,N=L._siaKind if M=='toggle'then N=if L.value then 1 else 0 elseif M=='slider'and L.range then local O
=L.range[2]-L.range[1]N=if O>0 then(L.value-L.range[1])/O else 0 end if N then K._sia:state(L._sia,N)end end function h.
_persist(K,L)K:_siaState(L)if L.flag and not L.forgetState and K.configuration.autoSave and not K._loading then task.
spawn(K.Save,K)end end function h._unregisterControl(K,L)if L.flag and K.controls[L.flag]==L then K.controls[L.flag]=nil
end end function h._keybindUsing(K,L,M)if typeof(L)~='EnumItem'or L==Enum.KeyCode.Unknown then return nil end for N,O in
K.tabs do for P,Q in O.elements do if Q~=M and Q.__type=='Keybind'and Q.value==L then return Q end end end return nil
end function h.Notify(K,L)if K.unloaded then return end if not K.notifications then K.notifications=K:Create('Frame',{
Name='Notifications',Size=UDim2.new(0,300,0,800),Position=UDim2.new(1,-20,1,-20),AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,Parent=K.screenGui})K:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Bottom,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=K.notifications})end return ac(ab.Parent.notification).new(K,L)end
function h.Toast(K,L)if K.unloaded then return end L=if typeof(L)=='table'then L else{}local M=L.position or L.Position
or'Top'local N=typeof(M)~='string'or M:lower()~='bottom'L.position=if N then'Top'else'Bottom'local O=if N then
'_toastsTop'else'_toastsBottom'local P=K[O]if not P then P=K:Create('Frame',{Name='Toasts',Size=UDim2.new(0,p,1,-24),
Position=if N then m else UDim2.new(0.5,0,1,-12),AnchorPoint=if N then Vector2.new(0.5,0)else Vector2.new(0.5,1),
BackgroundTransparency=1,ZIndex=ai.zIndex.toast,Parent=K.screenGui})K:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Vertical,VerticalAlignment=if N then Enum.VerticalAlignment.Top else Enum.VerticalAlignment.Bottom,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=P}
)K[O]=P if N then E(K,false)end end return ac(ab.Parent.toast).new(K,L,P)end function h.Popup(K,L)if K.unloaded then
return end return ac(ab.Parent.popup).new(K,L)end function h.Hide(K)if K.animating or K.hidden then return end if K._sia
then K._sia:window'minimise'end if K._searching then d.close(K,{showTabs=false,jumpTo=K.selectedTab and K.selectedTab.
tabPage})end if K._recordingKeybind then K._recordingKeybind:_stopRecording()end K.animating=true K._revealing=true K.
hidden=true K.collapsedInteract.Visible=false if K.minimised then K.minimised=false af.assign(K.minimiseAction.iconLabel
,'Image',ai.icons.minimise)end K._restorePosition=K.main.Position local L,M=K:_collapsedRect()local N,O,P,Q=TweenInfo.
new(0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.
EasingDirection.InOut),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),TweenInfo.new(0.2,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out)f.tweenService:Create(K.drag.dragCosmetic,N,{Size=UDim2.fromOffset(0,4),
BackgroundTransparency=1}):Play()task.delay(0.18,function()if not K.hidden then return end K.drag.drag.Visible=false end
)K:_fadeSurfaces(false,N)if K.title then f.tweenService:Create(K.title,N,{TextTransparency=1}):Play()end if K.subtitle
then f.tweenService:Create(K.subtitle,N,{TextTransparency=1}):Play()end if K.topbarIcon then f.tweenService:Create(K.
topbarIcon,N,{ImageTransparency=1}):Play()end for R,S in ipairs(K.actionContainer:GetChildren())do if S:IsA'Frame'then f
.tweenService:Create(S.ImageLabel,N,{ImageTransparency=1}):Play()end end for R,S in K.tags do S:_setShown(false,N)end
for R,S in pairs(K.tabs)do if not S.neglectSelector and S.topbarItem then S:_applyVisual('hidden',N)end end K:
_setTabSectionsShown(false,N)K:_fadeSelectedElementsOut()local R=f.tweenService:Create(K.main,O,{Size=M,Position=L})R.
Completed:Connect(function()if K.unloaded or not K.hidden then return end K._collapsedShown=true E(K,true)K.
collapsedInteract.Visible=true K.animating=false K._revealing=false end)R:Play()f.tweenService:Create(K.windowCorner,P,{
CornerRadius=UDim.new(1,0)}):Play()task.delay(0.18,function()if not K.hidden then return end K.topbar.Visible=false K:
_setContentVisible(false)c.setCollapsedShown(K,true,Q)end)end function h.ToggleHide(K)if K.animating then return end if
K.hidden then K:Show()else K:Hide()end end function h.ToggleMinimise(K)if K.animating or K.hidden then return end if K.
_sia then K._sia:window(if K.minimised then'restore'else'minimise')end if K._searching then d.close(K,{showTabs=true})
end K.animating=true local L,M=TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(
0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)if K.minimised then K.minimised=false af.assign(K.
minimiseAction.iconLabel,'Image',ai.icons.minimise)f.tweenService:Create(K.main,L,{Size=K.size}):Play()K:_fadeSurfaces(
true,M)f.tweenService:Create(K.drag.drag,L,{Position=UDim2.new(K.main.Position.X.Scale,K.main.Position.X.Offset,K.main.
Position.Y.Scale,K.main.Position.Y.Offset+K.size.Y.Offset/2+15)}):Play()task.delay(0.2,function()if K.minimised or K.
hidden then return end K:_setContentVisible(true)for N,O in pairs(K.tabs)do if not O.neglectSelector and O.topbarItem
then O.topbarItem.Visible=true O:_applyVisual(if K.selectedTab==O then'selected'else'unselected',M)end end K:
_setTabSectionsVisible(true)K:_setTabSectionsShown(true,M)K:_revealElements(0.035,0.4)end)task.delay(0.5,function()K.
animating=false end)else K.minimised=true af.assign(K.minimiseAction.iconLabel,'Image',ai.icons.maximise)K:
_fadeSelectedElementsOut()for N,O in pairs(K.tabs)do if not O.neglectSelector and O.topbarItem then O:_applyVisual(
'hidden',M)end end K:_setTabSectionsShown(false,M)task.delay(0.3,function()if not K.minimised then return end K:
_setContentVisible(false)for N,O in pairs(K.tabs)do if not O.neglectSelector and O.topbarItem then O.topbarItem.Visible=
false end end K:_setTabSectionsVisible(false)end)K:_fadeSurfaces(false,M)f.tweenService:Create(K.main,L,{Size=UDim2.
fromOffset(K.size.X.Offset,K.layout.topbarHeight)}):Play()f.tweenService:Create(K.drag.drag,L,{Position=UDim2.new(K.main
.Position.X.Scale,K.main.Position.X.Offset,K.main.Position.Y.Scale,K.main.Position.Y.Offset+K.layout.topbarHeight/2+15)}
):Play()task.delay(0.5,function()K.animating=false end)end end function h._syncDragBar(K)local L=K.drag and K.drag.drag
if not L then return end local M,N=K.main.Position,K.size.Y.Offset/2+15 L.Position=UDim2.new(M.X.Scale,M.X.Offset,M.Y.
Scale,M.Y.Offset+N)end function h._clampedPosition(K,L:UDim2):UDim2 if not K.settings or not K.settings.keepOnScreen
then return L end if L.X.Scale~=0 or L.Y.Scale~=0 then return L end local M,N,O,P=K.screenGui.AbsoluteSize,K.size.X.
Offset/2,K.size.Y.Offset/2,8 local Q,R=math.clamp(L.X.Offset,N+P,math.max(N+P,M.X-N-P)),math.clamp(L.Y.Offset,O+P,math.
max(O+P,M.Y-O-P))if Q==L.X.Offset and R==L.Y.Offset then return L end return UDim2.fromOffset(Q,R)end function h.
_clampToScreen(K)K.main.Position=K:_clampedPosition(K.main.Position)end function h._applyWindowSize(K)if K.unloaded then
return end local L=w(K.layout.mode,K._preferredSize)local M=L~=K.size K.size=L K:_applyRailWidth()if K.hidden or K.
minimised or K.animating or K._revealing then K._pendingResize=K._pendingResize or M return end if not M and not K.
_pendingResize then return end K._pendingResize=false K.main.Size=L K:_clampToScreen()K:_syncDragBar()end function h.
SetSize(K,L,M)local N if typeof(L)=='UDim2'then N=Vector2.new(L.X.Offset,L.Y.Offset)else local O,P=tonumber(L),tonumber(
M)assert(O and P,'SetSize expects UDim2 or width and height')N=Vector2.new(O,P)end assert(N.X>0 and N.Y>0,
'SetSize dimensions must be positive')K._preferredSize=N K.size=w(K.layout.mode,N)K:_applyRailWidth()if K.hidden or K.
minimised or K.animating or K._revealing then K._pendingResize=true return K end K.main.Size=K.size K:_clampToScreen()K:
_syncDragBar()return K end function h._applyRailWidth(K)if K.layout.mode~='sidebar'then return end e.applyWidth(K,b.
railWidthFor(K.layout,K.size.X.Offset))end function h._watchViewport(K)local L,M:RBXScriptConnection?=false local 
function N()if L then return end L=true task.defer(function()L=false K:_applyWindowSize()end)end local function O()if M
then K:Disconnect(M)M=nil end local P=f.workspace.CurrentCamera if P then M=K:Connect(P:GetPropertyChangedSignal
'ViewportSize',N)end N()end K:Connect(f.workspace:GetPropertyChangedSignal'CurrentCamera',O)O()local P=0 K:Connect(f.
runService.Heartbeat,function(Q:number)P+=Q if P<v then return end P=0 K:_applyWindowSize()end)end function h.
_bindKeybind(K)K:Connect(f.userInputService.InputBegan,function(L,M)if M or K._recordingKeybind then return end if L.
KeyCode==K.settings.toggleKeybind or L.UserInputType==K.settings.toggleKeybind then K:ToggleHide()end end)end function h
._bindMouseOverride(K)local L=f.userInputService local function M()return K.settings.mouseOverride and not f.secureMode
and not K.hidden and not K.minimised end local function N()if not M()then return end if L:IsMouseButtonPressed(Enum.
UserInputType.MouseButton2)then return end if L.MouseBehavior~=Enum.MouseBehavior.Default then L.MouseBehavior=Enum.
MouseBehavior.Default end if not L.MouseIconEnabled then L.MouseIconEnabled=true end end K:Connect(L:
GetPropertyChangedSignal'MouseBehavior',N)K:Connect(L:GetPropertyChangedSignal'MouseIconEnabled',N)K:Connect(L.
InputEnded,function(O)if O.UserInputType==Enum.UserInputType.MouseButton2 then N()end end)K._freeMouse=N end function h.
_bindTopbarDrag(K)local L,M,N,O=f.userInputService,false,Vector2.zero,Vector2.zero if K.screenGui and K.screenGui.
IgnoreGuiInset then O=f.guiService:GetGuiInset()end local function P()local Q=L:GetMouseLocation()+N+O local R,S=Q.X,Q.Y
if K.settings and K.settings.keepOnScreen then local T,U,V=K.main.AbsoluteSize,K.screenGui.AbsoluteSize,8 local W,X=T.X/
2,T.Y/2 R=math.clamp(R,W+V,math.max(W+V,U.X-W-V))S=math.clamp(S,X+V,math.max(X+V,U.Y-X-V))end return UDim2.fromOffset(R,
S)end local function Q(R,S)for T,U in{K.tabList,K.actionContainer}do local V,W=U.AbsolutePosition,U.AbsoluteSize if R>=V
.X and R<=V.X+W.X and S>=V.Y and S<=V.Y+W.Y then return true end end return false end K:Connect(K.topbar.InputBegan,
function(R,S)if S then return end local T=R.UserInputType.Name if T~='MouseButton1'and T~='Touch'then return end if Q(R.
Position.X,R.Position.Y)then return end if not K:_interactive()then return end M=true if K.screenGui and K.screenGui.
IgnoreGuiInset then O=f.guiService:GetGuiInset()end N=K.main.AbsolutePosition+K.main.AbsoluteSize*K.main.AnchorPoint-L:
GetMouseLocation()end)K:Connect(L.InputEnded,function(R)local S=R.UserInputType.Name if S=='MouseButton1'or S=='Touch'
then M=false end end)K:Connect(L.WindowFocusReleased,function()M=false end)K:Connect(f.runService.RenderStepped,function
()if not M then return end if not K:_interactive()then M=false return end K.main.Position=P()if K.drag and K.drag.drag
then local R=K.main.Position K.drag.drag.Position=UDim2.new(R.X.Scale,R.X.Offset,R.Y.Scale,R.Y.Offset+(K.main.Size.Y.
Offset/2+15))end end)end function h._buildSettingsUI(K)K.rfSettings:CreateSection{name='General'}K.rfSettings:
CreateKeybind{name='Toggle Keybind',icon=ai.icons.search,value=K.settings.toggleKeybind,isMenuToggle=true,onChanged=
function(L)K.settings.toggleKeybind=L if K.hideHintKey then K.hideHintKey.Text=L.Name end K:SaveSettings()end}local L=K.
rfSettings:CreateToggle{name='Unlock cursor while open',description=
[[Unlocks the cursor while the menu is open so you can configure in FPS games that lock it.]],value=K.settings.
mouseOverride and not f.secureMode,callback=function(L)K.settings.mouseOverride=L K:SaveSettings()end}if f.secureMode
then L:Lock[[Off in secure mode, since a game can see the cursor being unlocked.]]end K.rfSettings:CreateToggle{name=
'Welcome toast',description=[[Shows a 'Signed in as' toast the first time you open the menu on a new account.]],value=K.
settings.welcomeToast,callback=function(M)K.settings.welcomeToast=M K:SaveSettings()end}K.rfSettings:CreateToggle{name=
'Haptics',description=[[A subtle tap as you interact, on devices that support haptics.]],value=K.settings.haptics,
callback=function(M)K.settings.haptics=M al.setEnabled(M)K:SaveSettings()end}K.rfSettings:CreateToggle{name=
'Usage analytics',description=
[[Sends anonymous counts of which parts of this window are used, so it can be made better. Never your name, what you type or your messages. sirius.menu/privacy]]
,value=K.settings.usageAnalytics,callback=function(M)K.settings.usageAnalytics=M if not M and K._sia then K._sia:
disable()K._sia=nil end K:SaveSettings()end}K.rfSettings:CreateSection{name='Window'}if K.layout.mode=='sidebar'and K.
profile then K.rfSettings:CreateToggle{name='Show profile',description=
[[Shows your avatar and name at the base of the sidebar. Turn it off to keep them out of a stream or a screenshot.]],
value=K.settings.showProfile,callback=function(M)e.setProfileEnabled(K,M)K:SaveSettings()end}end K.rfSettings:
CreateToggle{name='Keep window on screen',description=
[[Stops the window being dragged off the edge of the screen and lost.]],value=K.settings.keepOnScreen,callback=function(
M)K.settings.keepOnScreen=M K:SaveSettings()end}K.rfSettings:CreateButton{name='Reset Window Position',callback=function
()f.tweenService:Create(K.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Position=UDim2.
new(0.5,0,0.5,0)}):Play()f.tweenService:Create(K.drag.drag,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{Position=UDim2.new(0.5,0,0.5,K.size.Y.Offset/2+15)}):Play()end}if next(K.configuration)~=nil then
K.rfSettings:CreateSection{name='Configurations'}local M,N,O=K:ListConfigs()[1]local function P()local Q=K:ListConfigs()
N:Refresh(Q)if M and not table.find(Q,M)then M=Q[1]end if M then N:Set(M,true)end end N=K.rfSettings:CreateDropdown{name
='Saved Configurations',icon=ai.icons.config,options=K:ListConfigs(),value=M,placeholder='No saved configurations',
callback=function(Q)M=Q end}O=K.rfSettings:CreateInput{name='Configuration Name',description=
[[Name a new configuration, or leave blank to overwrite the selected one.]],placeholder='e.g. PvP Loadout',clearOnFocus=
false}local Q=K.rfSettings:CreateGroup()Q:CreateButton{name='Save',icon=ai.icons.config,callback=function()local R=O.
value if R==''then R=M end if not R or R==''then K:Toast{title=aj.resolve'Name your configuration first'}return end if K
:Save(R)then O:Set''M=R P()K:Toast{title=aj.resolve'Saved configuration',subtitle=R,icon=ai.icons.config}else K:Toast{
title=aj.resolve"Couldn't save configuration",subtitle=R}end end}Q:CreateButton{name='Load',callback=function()if not M
or M==''then K:Toast{title=aj.resolve'Pick a configuration to load'}return end if K:_applyNamedConfig(M)then K:Toast{
title=aj.resolve'Loaded configuration',subtitle=M}else K:Toast{title=aj.resolve"Couldn't load configuration",subtitle=M}
end end}Q:CreateButton{name='Delete',callback=function()local R=M if not R or R==''then K:Toast{title=aj.resolve
'Pick a configuration to delete'}return end if K:DeleteConfig(R)then P()K:Toast{title=aj.resolve'Deleted configuration',
subtitle=R}else K:Toast{title=aj.resolve"Couldn't delete configuration",subtitle=R}end end}end end function h.SetProfile
(K,L)K.profileText=L e.setSubtitle(K,L)end function h.SaveSettings(K)return ah.saveSettings(K)end function h.
LoadSettings(K)return ah.loadSettings(K)end function h._roundCorners(K,L,M)if not M or not y then return K:Create(
'UICorner',{Parent=L},{CornerRadius='CornerRoundness'})end local N,O={Parent=L},{}for P,Q in x do N[Q]=UDim.new(0,0)end
for P,Q in M do N[Q]=nil O[Q]='CornerRoundness'end return K:Create('UICorner',N,O)end function h._setElementLocked(K,L,M
,N)M=M==true local O=L.locked==true if O==M and not(M and N)then return end L.locked=M if not L.lockScrim then K:
_buildLockScrim(L)end local P=TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)if M then L.lockScrim.
Visible=true end f.tweenService:Create(L.lockScrim,P,{BackgroundTransparency=if M then r else 1}):Play()if not M then
task.delay(P.Time,function()if not L.locked and L.lockScrim then L.lockScrim.Visible=false end end)end local Q=L.
descriptor if not Q then return end if M then L._descriptionBefore=L._descriptionBefore or Q.titleLabel.Text Q.
titleLabel.Text=aj.resolve(N or'This element is locked.')elseif L._descriptionBefore then Q.titleLabel.Text=L.
_descriptionBefore L._descriptionBefore=nil end f.tweenService:Create(Q.titleLabel,P,{TextTransparency=if M then s else
0.7}):Play()end function h._buildLockScrim(K,L)L.lockScrim=K:Create('TextButton',{Name='ElementLock',Active=true,
AutoButtonColor=false,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',TextTransparency=1,ZIndex=ai.zIndex.
elementLock,Visible=false,BackgroundTransparency=1,Parent=L.main},{BackgroundColor3={'WindowColor',D}})K:Create(
'UICorner',{Parent=L.lockScrim},{CornerRadius='ElementCornerRadius'})end function h._setContentVisible(K,L)K.elements.
Visible=L K.tabList.Visible=L if K.sidebar then K.sidebar.Visible=L end end function h._fadeSurfaces(K,L,M)local N={[K.
windowShadow]={Transparency=if L then 0.6 else 1},[K.windowStroke]={Transparency=if L then(K.theme.
WindowStrokeTransparency or 0.95)else 1},[K.bottomFade]={BackgroundTransparency=if L then 0 else 1}}for O,P in ipairs(K.
vignetteEdges or{})do N[P]={BackgroundTransparency=if L then 0 else 1}end if K.elementsStroke then N[K.elements]={
BackgroundTransparency=if L then K.layout.cardTransparency else 1}N[K.elementsStroke]={Transparency=if L then 0 else 1}
end if K.sidebarPanel and K.sidebarPanelStroke then N[K.sidebarPanel]={BackgroundTransparency=if L then 0.08 else 1}N[K.
sidebarPanelStroke]={Transparency=if L then 0.78 else 1}end for O,P in N do if M then f.tweenService:Create(O,M,P):Play(
)else for Q,R in P do O[Q]=R end end end e.setProfileShown(K,L,M)end function h._fadeSelectedElementsOut(K)if K.
selectedTab then for L,M in ipairs(K.selectedTab.elements)do M:_setShown(false,true)end end end function h.
_revealElements(K,L,M)for N,O in pairs(K.tabs)do if O~=K.selectedTab then for P,Q in ipairs(O.elements)do Q:_setShown(
true,false)end end end local N=K.selectedTab if not N then return end local O=N.tabPage local P=O.AbsolutePosition.Y
local Q,R,S=P+O.AbsoluteWindowSize.Y,math.floor(M/L),0 for T,U in ipairs(N.elements)do local V=U.main.AbsolutePosition.Y
local W=(V+U.main.AbsoluteSize.Y)>P and V<Q if W then U:_setShown(true,true)S+=1 if S<=R then task.wait(L)end else U:
_setShown(true,false)end end end function h.Show(K)if K.animating or not K.hidden then return end K.animating=true K.
_revealing=true if K._sia then K._sia:window(if K._siaShown then'restore'else'open')end K._siaShown=true if K.
configuration.autoLoad and not K._autoLoaded then K._autoLoaded=true local L,M=pcall(K.Load,K)if not L then ak.warn(
'Rayfield: Failed to load configuration - '..tostring(M))end end K.hidden=false K.minimised=false if K.
_themeRefreshPending then K._themeRefreshPending=false K:_refreshElementThemes()end K.collapsedInteract.Visible=false if
K._freeMouse then K._freeMouse()end if K.hasShownOnce then K:_quickRestore()else K.hasShownOnce=true K:_firstShow()end
end function h._quickRestore(K)local L=K:_clampedPosition(K._restorePosition or UDim2.new(0.5,0,0.5,0))K.
_restorePosition=L local M,N,O=TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),TweenInfo.
new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),TweenInfo.new(0.28,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out)c.setCollapsedShown(K,false,TweenInfo.new(0.15,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))
local P=f.tweenService:Create(K.main,M,{Size=K.size,Position=L})P.Completed:Connect(function()if K.hidden or K.unloaded
then return end K._collapsedShown=false E(K,true)end)P:Play()f.tweenService:Create(K.windowCorner,N,{CornerRadius=K.
theme.CornerRoundness}):Play()task.delay(0.22,function()K.topbar.Visible=true K:_setContentVisible(true)K:_fadeSurfaces(
true,O)if K.topbarIcon then f.tweenService:Create(K.topbarIcon,O,{ImageTransparency=0}):Play()end if K.title then f.
tweenService:Create(K.title,O,{TextTransparency=0}):Play()end if K.subtitle then f.tweenService:Create(K.subtitle,O,{
TextTransparency=0.7}):Play()end for Q,R in ipairs(K.actionContainer:GetChildren())do if R:IsA'Frame'then f.tweenService
:Create(R.ImageLabel,O,{ImageTransparency=0.6}):Play()end end if K.settingsAction and K.selectedTab==K.rfSettings then f
.tweenService:Create(K.settingsAction.iconLabel,O,{ImageTransparency=0.2}):Play()end for Q,R in K.tags do R:_setShown(
true,O)end for Q,R in pairs(K.tabs)do if not R.neglectSelector and R.topbarItem then R.topbarItem.Visible=true R:
_applyVisual(if K.selectedTab==R then'selected'else'unselected',O)end end K:_setTabSectionsVisible(true)K:
_setTabSectionsShown(true,O)if K.layout.mode=='sidebar'and K.tabSearchInput then e.filterTabs(K,K.tabSearchInput.Text)
end K:_revealElements(0.035,0.4)end)task.delay(0.22,function()K.drag.drag.Position=UDim2.new(L.X.Scale,L.X.Offset,L.Y.
Scale,L.Y.Offset+K.size.Y.Offset/2+15)K.drag.dragCosmetic.Size=UDim2.fromOffset(0,4)K.drag.dragCosmetic.
BackgroundTransparency=1 K.drag.drag.Visible=true f.tweenService:Create(K.drag.dragCosmetic,M,{Size=UDim2.fromOffset(100
,4),BackgroundTransparency=0.7}):Play()end)task.delay(0.6,function()K.animating=false K._revealing=false end)end
function h._firstShow(K)K:_setContentVisible(true)K.drag.drag.Visible=false K.main.Visible=true f.tweenService:Create(K.
main,TweenInfo.new(1,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),{BackgroundTransparency=0,Size=K.size}):
Play()task.wait(0.85)K:_fadeSurfaces(true,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out))task.
wait(0.3)if K.icon then f.tweenService:Create(K.topbarIcon,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{ImageTransparency=0}):Play()end if K.title then f.tweenService:Create(K.title,TweenInfo.new(0.4,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{TextTransparency=0}):Play()end task.wait(0.1)if K.subtitle then
f.tweenService:Create(K.subtitle,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
TextTransparency=0.7}):Play()end for L,M in ipairs(K.actionContainer:GetChildren())do if M:IsA'Frame'then task.wait(0.02
)f.tweenService:Create(M.ImageLabel,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
ImageTransparency=0.6}):Play()end end for L,M in K.tags do M:_setShown(true,TweenInfo.new(0.4,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out))end task.wait(0.2)task.spawn(function()local L=TweenInfo.new(0.4,Enum.EasingStyle.
Quint,Enum.EasingDirection.Out)K:_setTabSectionsVisible(true)K:_setTabSectionsShown(true,L)local M=0 for N,O in pairs(K.
tabs)do if not O.neglectSelector then O.topbarItem.Visible=true O:_applyVisual(if K.selectedTab==O then'selected'else
'unselected',L)O:_spinGradients()M+=1 if M<=u then task.wait(t)end end end if K.layout.mode=='sidebar'and K.
tabSearchInput then e.filterTabs(K,K.tabSearchInput.Text)end end)K:_revealElements(0.03,2)task.wait(1)K:_syncDragBar()K.
drag.drag.Visible=true f.tweenService:Create(K.drag.dragCosmetic,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{BackgroundTransparency=0.7}):Play()f.tweenService:Create(K.drag.dragCosmetic,TweenInfo.new(1,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(100,4)}):Play()K.animating=false K._revealing=
false local L=f.localPlayer if L and K.settings.welcomeToast and c.isNewUser()then K:Toast{title=L.DisplayName,subtitle=
aj.resolve'Signed in as',subtitleAbove=true,avatar=L.UserId,minWidth=220}end end function h.GetPath(K)return ah.getPath(
K)end function h.Save(K,L)if L~=nil and(type(L)~='string'or L=='')then return false end return ah.save(K,L)end function
h.Load(K,L)if L~=nil and(type(L)~='string'or L=='')then return false end return ah.load(K,L)end function h.
_applyNamedConfig(K,L)if not K:Load(L)then return false end local M,N=ah.getPath(K)K._loadedConfigPath=N K:Save()return
true end function h.ListConfigs(K)return ah.list(K)end function h.DeleteConfig(K,L)return ah.delete(K,L)end function h.
Get(K,L)local M=K.controls[L]return M and M.value end function h.Set(K,L,M)local N=K.controls[L]if not N then return
false end N:Set(M)return true end function h._jumpTo(K,L)if L then K.elementsLayout:JumpTo(L)end end function h.Navigate
(K,L)if L==nil then return end local M for N,O in K.tabs do if O==L or O.name==L or O.tabPage==L then M=O break end end
if not M then return end M:Select()end function h.Create(K,L,M,N)assert(typeof(L)=='string',
'Invalid argument #1 (string expected)')local O=Instance.new(L)if N and K.theme then for P,Q in N do O[P]=(if typeof(Q)
=='table'then Q[2](K.theme[Q[1] ])else K.theme[Q])end K.themeProperties[O]=N end if M then for P,Q in M do if aj.
isToken(Q)then K:_bindLocale(O,P,aj.sourceOf(Q))else af.assign(O,P,Q)end end end table.insert(K.instances,O)return O end
function h._bindLocale(K,L,M,N)L[M]=aj.resolve(N)local O=K.localeProperties[L]if not O then O={}K.localeProperties[L]=O
end O[M]=N end function h.SetLocale(K,L)aj.setActive(L)for M,N in K.localeProperties do for O,P in N do M[O]=aj.resolve(
P)end end end function h.SetTranslator(K,L)aj.translator=L end function h.RegisterTranslations(K,L)aj.register(L)K:
SetLocale(aj.current)end function h.CreateGlow(K,L,M,N,O)local P={BlurRadius=UDim.new(0,N),Transparency=O,ZIndex=-1,
Parent=L}if typeof(M)=='string'then return K:Create('UIShadow',P,{Color={M,function(Q)return if typeof(Q)==
'ColorSequence'then Q.Keypoints[1].Value else Q end}})end P.Color=M return K:Create('UIShadow',P)end function h.
_flashResult(K,L,M)local N=L.box if not N then return end local O,P,Q,R,S,T=L.glow,L.boxStroke,M and ai.accent.on or K.
theme.ErrorColor,M and ai.accent.onStroke or K.theme.ErrorStrokeColor,TweenInfo.new(0.1,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),TweenInfo.new(0.45,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)f.tweenService:Create(N,S,{
BackgroundColor3=Q}):Play()if P then f.tweenService:Create(P,S,{Color=R,Transparency=0.4}):Play()end if O then f.
tweenService:Create(O,S,{Color=R,Transparency=0.6}):Play()end L._flashToken=(L._flashToken or 0)+1 local U=L._flashToken
task.delay(0.22,function()if L._flashToken~=U then return end f.tweenService:Create(N,T,{BackgroundColor3=K.theme.
FieldBackground}):Play()if P then f.tweenService:Create(P,T,{Color=K.theme.SurfaceStroke,Transparency=0.85}):Play()end
if O then f.tweenService:Create(O,T,{Color=K.theme.FieldGlow,Transparency=L._glowIdle or 1}):Play()end end)end function
h.CreateHoverOverlay(K,L)local M=K:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1
,Size=UDim2.fromScale(1,1),BorderSizePixel=0,ZIndex=1,Parent=L})K:Create('UICorner',{Parent=M},{CornerRadius=
'ElementCornerRadius'})return M end function h._wireElementHover(K,L)local M,N=TweenInfo.new(0.25,Enum.EasingStyle.Quint
,Enum.EasingDirection.Out),K.theme K:ConnectFor(L,L.main.MouseEnter,function()if not K:_interactive()then return end f.
tweenService:Create(L.stroke,M,{Transparency=N.ElementStrokeHoverTransparency,Color=N.ElementStrokeHover}):Play()f.
tweenService:Create(L.title,M,{TextColor3=N.ElementTextHoverColor}):Play()if L.hoverOverlay then f.tweenService:Create(L
.hoverOverlay,M,{BackgroundTransparency=0.97}):Play()end end)K:ConnectFor(L,L.main.MouseLeave,function()f.tweenService:
Create(L.stroke,M,{Transparency=N.ElementStrokeTransparency,Color=N.ElementStroke}):Play()f.tweenService:Create(L.title,
M,{TextColor3=N.ContentColor}):Play()if L.hoverOverlay then f.tweenService:Create(L.hoverOverlay,M,{
BackgroundTransparency=1}):Play()end end)end function h._runGuarded(K,L,M,...)if L.locked then K:_siaUsed(L,'dead')
return end local N=table.pack(...)task.spawn(function()local O,P=pcall(function()return M(table.unpack(N,1,N.n))end)if
not O and K._sia then K._sia:error(L._sia)end if O or L._errored then return end L._errored=true local Q,R=L.flashTarget
or L.main,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)f.tweenService:Create(Q,R,{BackgroundColor3
=K.theme.ErrorColor}):Play()f.tweenService:Create(L.stroke,R,{Color=K.theme.ErrorStrokeColor}):Play()if L.title then L.
title.Text=aj.resolve'Error, log recorded in console.'end ak.warn(`Rayfield encountered an error, with the callback for a {
L.__type} component named '{L.name}':`)ak.print(P)task.wait(1)if L.title then L.title.Text=aj.resolve(L.name)end f.
tweenService:Create(Q,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{BackgroundColor3=Color3.
fromRGB(255,255,255)}):Play()f.tweenService:Create(L.stroke,TweenInfo.new(0.6,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Color=K.theme.ElementStroke}):Play()L._errored=false end)end function h.StyleElementBody(K,L)K:
Create('UIGradient',{Rotation=270,Parent=L},{Color='ElementGradient'})K:Create('UICorner',{Parent=L},{CornerRadius=
'ElementCornerRadius'})return K:Create('UIStroke',{Transparency=1,Parent=L},{Color='ElementStroke',Transparency=
'ElementStrokeTransparency'})end function h._buildCompactRow(K,L,M,N)local O=K:Create('Frame',{Name=M,Size=UDim2.
fromOffset(0,q),AutomaticSize=Enum.AutomaticSize.X,ClipsDescendants=true,BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,BackgroundTransparency=1,Parent=L.tabPage},{BackgroundTransparency='ElementTransparency'})local P=K:
StyleElementBody(O)K:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent=O})K:Create('UIListLayout',{FillDirection
=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.Fill,
Parent=O})local Q=K:Create('TextButton',{Text='',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,q),BorderSizePixel=0,TextTransparency=1,ZIndex=N or 1,Parent=
O})K:Create('UICorner',{Parent=Q},{CornerRadius='ElementCornerRadius'})return O,P,Q end function h.StyleElementPanel(K,L
)K:Create('UIGradient',{Rotation=270,Parent=L},{Color='ElementGradient'})K:Create('UICorner',{Parent=L},{CornerRadius=
'ElementCornerRadius'})local M=K:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=L})K:Create(
'UIGradient',{Rotation=270,Parent=M},{Color='ElementStrokeGradient'})return M end function h._reveal(K,L,M,N,O)if not L
then return end if N then f.tweenService:Create(L,O or i,M):Play()else for P,Q in M do L[P]=Q end end end function h.
_revealCommon(K,L,M)K:_reveal(L.stroke,{Transparency=K.theme.ElementStrokeTransparency},M)K:_reveal(L.title,{
TextTransparency=0},M)K:_reveal(L.main,{BackgroundTransparency=K.theme.ElementTransparency or 0},M)if L.iconLabel then K
:_reveal(L.iconLabel,{ImageTransparency=0},M)end if L.descriptor then local N=if L.locked then s else 0.7 K:_reveal(L.
descriptor.titleLabel,{TextTransparency=N},M)end end function h._hideCommon(K,L,M)K:_reveal(L.stroke,{Transparency=1},M)
K:_reveal(L.title,{TextTransparency=1},M)K:_reveal(L.main,{BackgroundTransparency=1},M)if L.iconLabel then K:_reveal(L.
iconLabel,{ImageTransparency=1},M)end if L.descriptor then K:_reveal(L.descriptor.titleLabel,{TextTransparency=1},M)end
end function h._collapsedRect(K)local L=if K.showIconOnly then k else j if K._collapsedPosition then return K.
_collapsedPosition,L end local M=UDim2.new(l.X.Scale,l.X.Offset,l.Y.Scale,l.Y.Offset+L.Y.Offset/2)return M,L end
function h._interactive(K)return not K.animating and not K.hidden end function h._settled(K)return not K.hidden and not
K._revealing end function h.Connect(K,L,M)local N=L:Connect(M)table.insert(K.connections,N)return N end function h.
ConnectFor(K,L,M,N)local O=K:Connect(M,N)L.connections=L.connections or{}table.insert(L.connections,O)return O end
function h.Disconnect(K,L)if not L then return end local M=table.find(K.connections,L)if M then table.remove(K.
connections,M)end L:Disconnect()end function h.DestroySubtree(K,L)if not L then return end local M={[L]=true}for N,O in
L:GetDescendants()do M[O]=true end for N=#K.instances,1,-1 do local O=K.instances[N]if M[O]then table.remove(K.instances
,N)K.themeProperties[O]=nil K.localeProperties[O]=nil end end L:Destroy()end function h.DisconnectMany(K,L,M)if not M or
#M==0 then return end local N={}for O,P in M do N[P]=true P:Disconnect()end local function O(P)if not P then return end
local Q=0 for R=1,#P do local S=P[R]if not N[S]then Q+=1 P[Q]=S end end for R=#P,Q+1,-1 do P[R]=nil end end O(K.
connections)if L and L~=K then O(L.connections)end end function h.DestroySubtrees(K,L)if not L or#L==0 then return end
local M={}for N,O in L do M[O]=true for P,Q in O:GetDescendants()do M[Q]=true end end local N=0 for O=1,#K.instances do
local P=K.instances[O]if M[P]then K.themeProperties[P]=nil K.localeProperties[P]=nil else N+=1 K.instances[N]=P end end
for O=#K.instances,N+1,-1 do K.instances[O]=nil end for O,P in L do P:Destroy()end end function h.Unload(K)K.unloaded=
true if K._sia then K._sia:window'close'end al.teardown()al.releaseContainer(K.screenGui)if K._liveTween then K.
_liveTween:Cancel()K._liveTween=nil end for L=#K.connections,1,-1 do K.connections[L]:Disconnect()end for L=#K.instances
,1,-1 do K.instances[L]:Destroy()end table.clear(K.connections)table.clear(K.instances)table.clear(K.themeProperties)
table.clear(K.localeProperties)table.clear(K.controls)table.clear(K.tabs)end return h end)()end,[33]=function()local aa,
ab,ac=a(33)local ad return(function(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(
22,16,32)),ColorSequenceKeypoint.new(1,Color3.fromRGB(30,22,46))},ShadowColor=Color3.fromRGB(12,6,22),ElementStroke=
Color3.fromRGB(54,42,74),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(32,24,48)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(36,28,54))},ElementStrokeGradient=ColorSequence.new{ColorSequenceKeypoint.
new(0,Color3.fromRGB(72,58,104)),ColorSequenceKeypoint.new(1,Color3.fromRGB(88,72,124))},ElementStrokeHover=Color3.
fromRGB(84,68,118),TabBackground=ColorSequence.new(Color3.fromRGB(54,42,80),Color3.fromRGB(34,26,52)),TabStroke=
ColorSequence.new(Color3.fromRGB(88,70,128),Color3.fromRGB(54,42,80)),SliderBackground=Color3.fromRGB(46,36,68),
SliderBackgroundHover=Color3.fromRGB(60,48,90),SliderProgress=ColorSequence.new(Color3.fromRGB(170,112,248),Color3.
fromRGB(138,80,224)),AccentColor=Color3.fromRGB(168,110,246),AccentStroke=Color3.fromRGB(200,154,255),ToggleKnobOff=
Color3.fromRGB(224,214,236),StatBackground=Color3.fromRGB(24,18,38),DropdownHighlight=Color3.fromRGB(168,110,246),
NeutralButton=Color3.fromRGB(46,36,68),NeutralButtonHover=Color3.fromRGB(60,48,90),NeutralButtonStroke=Color3.fromRGB(
140,116,190)}end)()end,[34]=function()local aa,ab,ac=a(34)local ad return(function(...)return{WindowColor=ColorSequence.
new{ColorSequenceKeypoint.new(0,Color3.fromRGB(12,16,34)),ColorSequenceKeypoint.new(1,Color3.fromRGB(20,26,50))},
ShadowColor=Color3.fromRGB(6,8,20),ElementStroke=Color3.fromRGB(44,52,82),ElementGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(26,32,58)),ColorSequenceKeypoint.new(1,Color3.fromRGB(30,38,66))},
ElementStrokeGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(56,66,104)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(70,82,124))},ElementStrokeHover=Color3.fromRGB(64,76,116),TabBackground=ColorSequence.new(Color3.
fromRGB(48,58,92),Color3.fromRGB(30,38,64)),TabStroke=ColorSequence.new(Color3.fromRGB(78,92,140),Color3.fromRGB(48,58,
92)),SliderBackground=Color3.fromRGB(40,48,78),SliderBackgroundHover=Color3.fromRGB(54,64,100),SliderProgress=
ColorSequence.new(Color3.fromRGB(64,132,248),Color3.fromRGB(42,104,224)),AccentColor=Color3.fromRGB(48,120,240),
AccentStroke=Color3.fromRGB(96,164,255),ToggleKnobOff=Color3.fromRGB(196,206,232),StatBackground=Color3.fromRGB(20,26,48
),DropdownHighlight=Color3.fromRGB(48,120,240),NeutralButton=Color3.fromRGB(40,48,78),NeutralButtonHover=Color3.fromRGB(
54,64,100),NeutralButtonStroke=Color3.fromRGB(120,138,195)}end)()end,[35]=function()local aa,ab,ac=a(35)local ad return(
function(...)local ae=ac(ab.Parent.Parent.utility.variables)return{CornerRoundness=UDim.new(0,20),WindowColor=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(25,28,31)),ColorSequenceKeypoint.new(1,Color3.fromRGB(43,46
,49))},ShadowColor=Color3.fromRGB(5,7,9),WindowStrokeTransparency=0.84,VignetteColor=Color3.fromRGB(4,5,7),
VignetteOpacity=0.42,SidebarBackground=Color3.fromRGB(22,25,28),SidebarGradient=ColorSequence.new{ColorSequenceKeypoint.
new(0,Color3.fromRGB(31,34,37)),ColorSequenceKeypoint.new(1,Color3.fromRGB(20,22,25))},SidebarStroke=Color3.fromRGB(64,
68,73),ElementStroke=Color3.fromRGB(37,40,44),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.
fromRGB(19,21,24)),ColorSequenceKeypoint.new(1,Color3.fromRGB(23,25,28))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(42,45,49)),ColorSequenceKeypoint.new(1,Color3.fromRGB(53,57,61))},TabColor=
Color3.fromRGB(255,255,255),TabBackground=ColorSequence.new(Color3.fromRGB(52,56,60),Color3.fromRGB(37,40,44)),TabStroke
=ColorSequence.new(Color3.fromRGB(91,96,102),Color3.fromRGB(57,61,66)),SliderBackground=Color3.fromRGB(43,46,50),
SliderBackgroundHover=Color3.fromRGB(58,62,67),SliderProgress=ColorSequence.new(Color3.fromRGB(245,247,249),Color3.
fromRGB(194,199,204)),SliderStroke=Color3.fromRGB(255,255,255),ActionColor=Color3.fromRGB(255,255,255),TitleFont=ae.
brandFont(Enum.FontWeight.SemiBold),Font=ae.brandFont(Enum.FontWeight.Medium),ContentColor=Color3.fromRGB(255,255,255),
LiveAnimation=false,DarkToggleOverlay=true,ElementTransparency=0,ElementStrokeTransparency=0,
ElementStrokeHoverTransparency=0,ElementStrokeHover=Color3.fromRGB(68,73,78),ElementCornerRadius=UDim.new(0,12),
ElementTextHoverColor=Color3.fromRGB(255,255,255),TitlingColor=Color3.fromRGB(255,255,255),DropdownHighlight=Color3.
fromRGB(255,255,255),AccentColor=Color3.fromRGB(238,241,244),AccentStroke=Color3.fromRGB(255,255,255),AccentGlow=0.82,
StatBackground=Color3.fromRGB(20,22,25),SliderHandle=Color3.fromRGB(255,255,255),PillCornerRadius=UDim.new(1,0),
ToggleTrack=Color3.fromRGB(0,0,0),ToggleTrackTransparency=0.72,ToggleKnobOff=Color3.fromRGB(255,255,255),
ToggleKnobOffTransparency=0.8,FieldBackground=Color3.fromRGB(255,255,255),FieldTransparency=0.9,FieldGlow=Color3.
fromRGB(255,255,255),PlaceholderColor=Color3.fromRGB(151,156,163),SurfaceStroke=Color3.fromRGB(112,117,123),
NeutralButton=Color3.fromRGB(35,38,42),NeutralButtonHover=Color3.fromRGB(51,55,59),NeutralButtonStroke=Color3.fromRGB(
126,131,137),ErrorColor=Color3.fromRGB(185,50,50),ErrorStrokeColor=Color3.fromRGB(240,75,75)}end)()end,[36]=function()
local aa,ab,ac=a(36)local ad return(function(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3
.fromRGB(22,18,16)),ColorSequenceKeypoint.new(1,Color3.fromRGB(32,27,23))},ShadowColor=Color3.fromRGB(16,12,8),
ElementStroke=Color3.fromRGB(54,46,40),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(32,
27,23)),ColorSequenceKeypoint.new(1,Color3.fromRGB(38,32,27))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(72,62,52)),ColorSequenceKeypoint.new(1,Color3.fromRGB(88,76,64))},
ElementStrokeHover=Color3.fromRGB(84,72,60),TabBackground=ColorSequence.new(Color3.fromRGB(56,47,40),Color3.fromRGB(36,
30,26)),TabStroke=ColorSequence.new(Color3.fromRGB(92,78,66),Color3.fromRGB(56,47,40)),SliderBackground=Color3.fromRGB(
48,40,34),SliderBackgroundHover=Color3.fromRGB(62,52,44),SliderProgress=ColorSequence.new(Color3.fromRGB(244,152,44),
Color3.fromRGB(220,110,24)),AccentColor=Color3.fromRGB(240,142,40),AccentStroke=Color3.fromRGB(255,182,92),ToggleKnobOff
=Color3.fromRGB(232,224,214),StatBackground=Color3.fromRGB(26,21,18),DropdownHighlight=Color3.fromRGB(240,142,40),
NeutralButton=Color3.fromRGB(48,40,34),NeutralButtonHover=Color3.fromRGB(64,54,46),NeutralButtonStroke=Color3.fromRGB(
150,128,104)}end)()end,[37]=function()local aa,ab,ac=a(37)local ad return(function(...)local ae=ac(ab.Parent.Parent.
utility.variables)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(246,249,251)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(236,241,245))},ShadowColor=Color3.fromRGB(116,124,132),LiveAnimation=false,
ElementTransparency=0,ElementStroke=Color3.fromRGB(218,224,228),ElementGradient=ColorSequence.new(Color3.fromRGB(255,255
,255)),ElementStrokeGradient=ColorSequence.new(Color3.fromRGB(224,230,234),Color3.fromRGB(232,238,242)),
ElementStrokeTransparency=0.1,ElementStrokeHoverTransparency=0,ElementStrokeHover=Color3.fromRGB(0,176,208),
DarkToggleOverlay=false,TabColor=Color3.fromRGB(38,42,46),TabBackground=ColorSequence.new(Color3.fromRGB(0,176,208),
Color3.fromRGB(0,150,184)),TabStroke=ColorSequence.new(Color3.fromRGB(80,206,230),Color3.fromRGB(0,160,196)),
SliderBackground=Color3.fromRGB(224,230,234),SliderBackgroundHover=Color3.fromRGB(212,220,224),SliderProgress=
ColorSequence.new(Color3.fromRGB(0,182,214),Color3.fromRGB(0,146,182)),SliderStroke=Color3.fromRGB(200,206,210),
AccentColor=Color3.fromRGB(0,176,208),AccentStroke=Color3.fromRGB(96,210,232),AccentGlow=0.85,StatBackground=Color3.
fromRGB(255,255,255),SliderHandle=Color3.fromRGB(60,66,72),ToggleTrack=Color3.fromRGB(198,204,210),
ToggleTrackTransparency=0,ToggleKnobOffTransparency=0.05,FieldBackground=Color3.fromRGB(224,230,234),FieldTransparency=0
,FieldGlow=Color3.fromRGB(148,154,160),PlaceholderColor=Color3.fromRGB(138,144,150),SurfaceStroke=Color3.fromRGB(204,210
,214),NeutralButton=Color3.fromRGB(224,230,234),NeutralButtonHover=Color3.fromRGB(212,220,224),NeutralButtonStroke=
Color3.fromRGB(242,246,248),ActionColor=Color3.fromRGB(68,74,80),TitlingColor=Color3.fromRGB(26,30,34),TitleFont=ae.
brandFont(Enum.FontWeight.SemiBold),Font=ae.brandFont(Enum.FontWeight.Medium),ContentColor=Color3.fromRGB(42,46,52),
ElementTextHoverColor=Color3.fromRGB(18,22,26),DropdownHighlight=Color3.fromRGB(0,176,208),ErrorColor=Color3.fromRGB(200
,60,55),ErrorStrokeColor=Color3.fromRGB(240,80,70)}end)()end,[38]=function()local aa,ab,ac=a(38)local ad return(function
(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(26,18,22)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(36,26,31))},ShadowColor=Color3.fromRGB(18,10,14),ElementStroke=Color3.fromRGB(58,44,50),
ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(34,25,29)),ColorSequenceKeypoint.new(1,
Color3.fromRGB(40,30,34))},ElementStrokeGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(76,58,66))
,ColorSequenceKeypoint.new(1,Color3.fromRGB(92,70,80))},ElementStrokeHover=Color3.fromRGB(88,66,74),TabBackground=
ColorSequence.new(Color3.fromRGB(62,46,53),Color3.fromRGB(38,29,33)),TabStroke=ColorSequence.new(Color3.fromRGB(102,78,
88),Color3.fromRGB(62,46,53)),SliderBackground=Color3.fromRGB(50,38,44),SliderBackgroundHover=Color3.fromRGB(64,50,56),
SliderProgress=ColorSequence.new(Color3.fromRGB(244,88,140),Color3.fromRGB(220,60,116)),AccentColor=Color3.fromRGB(240,
82,138),AccentStroke=Color3.fromRGB(255,134,178),ToggleKnobOff=Color3.fromRGB(236,220,226),StatBackground=Color3.
fromRGB(28,20,24),DropdownHighlight=Color3.fromRGB(240,82,138),NeutralButton=Color3.fromRGB(50,38,44),NeutralButtonHover
=Color3.fromRGB(64,50,56),NeutralButtonStroke=Color3.fromRGB(170,122,140)}end)()end,[39]=function()local aa,ab,ac=a(39)
local ad return(function(...)export type Theme=string|{[string]:any}export type Translator=(source:string,localeId:
string)->string?export type Translations={[string]:{[string]:string}}export type WindowConfiguration={autoSave:boolean?,
autoLoad:boolean?,fileName:string?,customFolder:string?}export type WindowProps={name:string?,subtitle:string?,theme:
Theme?,icon:(string|number)?,showName:string?,showIcon:(string|number)?,showIconOnly:boolean?,sidebarLayout:boolean?,
SidebarLayout:boolean?,sidebarlayout:boolean?,sidebarActions:boolean?,showProfile:boolean?,profile:string?,configuration
:WindowConfiguration?,fallbackFont:(Font|Enum.Font)?,locale:string?,translations:Translations?,translator:Translator?,
heartbeat:string?}export type TabProps={name:string?,icon:(string|number)?}export type TagProps={text:string?,title:
string?,icon:(string|number)?,color:Color3?,order:number?}export type SectionProps={name:string?,icon:(string|number)?}
export type TextProps={name:string?,text:string?,icon:(string|number)?}export type DividerProps={text:string?,spacing:
number?,line:boolean?}export type GroupProps={direction:string?}export type ButtonProps={name:string?,description:string
?,icon:(string|number)?,callback:(()->())?}export type ToggleProps={name:string?,description:string?,icon:(string|number
)?,flag:string?,value:boolean?,forgetState:boolean?,callback:((value:boolean)->())?}export type SliderProps={name:string
?,description:string?,icon:(string|number)?,flag:string?,range:{number}?,increment:number?,value:number?,suffix:string?,
minimal:boolean?,forgetState:boolean?,callback:((value:number,dragging:boolean)->())?}export type DropdownProps={name:
string?,description:string?,icon:(string|number)?,flag:string?,options:{string}?,value:(string|{string})?,multiSelect:
boolean?,placeholder:string?,forgetState:boolean?,callback:((value:any)->())?}export type InputProps={name:string?,
description:string?,icon:(string|number)?,flag:string?,value:string?,placeholder:string?,numeric:boolean?,clearOnFocus:
boolean?,forgetState:boolean?,callback:((value:string)->())?}export type KeybindProps={name:string?,description:string?,
icon:(string|number)?,flag:string?,value:(EnumItem|string)?,forgetState:boolean?,isMenuToggle:boolean?,hold:boolean?,
holdThreshold:number?,callback:((value:EnumItem|boolean)->())?,onChanged:((key:EnumItem)->())?}export type
ColorPickerProps={name:string?,description:string?,icon:(string|number)?,flag:string?,color:Color3?,alpha:number?,
forgetState:boolean?,callback:((value:Color3,alpha:number)->())?}export type StatProps={name:string?,description:string?
,icon:(string|number)?,prefix:string?,suffix:string?,value:number?,display:string?,compact:boolean?,changeMode:string?,
changeBaseline:string?,numberEasing:boolean?}export type ProgressProps={name:string?,description:string?,icon:(string|
number)?,range:{number}?,value:number?,steps:number?,text:string?,format:((value:number,min:number,max:number)->string)?
,showValue:boolean?,indeterminate:boolean?}export type ConsoleProps={name:string?,description:string?,text:string?,
height:number?,follow:boolean?,maxLines:number?}export type NotifyProps={title:string?,content:string?,icon:(string|
number)?,duration:number?}export type ToastProps={title:string?,subtitle:string?,subtitleAbove:boolean?,icon:(string|
number)?,avatar:number?,minWidth:number?,duration:number?,position:'Top'|'Bottom'?}export type PopupBox={title:string?,
description:string?,icon:(string|number)?}export type PopupOption={text:string?,style:string?,callback:(()->())?}export
type PopupProps={title:string?,subtitle:string?,icon:(string|number)?,content:string?,boxes:{PopupBox}?,options:{
PopupOption}?,dismissable:boolean?}export type Moveable={MoveTo:(self:any,index:number)->(),MoveToTop:(self:any)->(),
MoveToBottom:(self:any)->(),MoveUp:(self:any)->(),MoveDown:(self:any)->()}export type Lockable={Lock:(self:any,reason:
string?)->(),Unlock:(self:any)->(),IsLocked:(self:any)->boolean}export type Button=Moveable&Lockable&{}export type
Toggle=Moveable&Lockable&{value:boolean,Set:(self:Toggle,value:boolean,skipCallback:boolean?)->()}export type Slider=
Moveable&Lockable&{value:number,Set:(self:Slider,value:number,skipCallback:boolean?)->()}export type Dropdown=Moveable&
Lockable&{value:{string},Set:(self:Dropdown,value:string|{string},skipCallback:boolean?)->(),Refresh:(self:Dropdown,
options:{string})->(),Add:(self:Dropdown,option:string)->(),Remove:(self:Dropdown,option:string)->()}export type Input=
Moveable&Lockable&{value:string,Set:(self:Input,value:string,skipCallback:boolean?)->()}export type Keybind=Moveable&
Lockable&{value:EnumItem,Set:(self:Keybind,value:EnumItem|string,skipChanged:boolean?)->()}export type ColorPicker=
Moveable&Lockable&{value:Color3,alpha:number,Set:(self:ColorPicker,value:Color3|string,skipCallback:boolean?)->(),
SetAlpha:(self:ColorPicker,alpha:number,skipCallback:boolean?)->()}export type Stat=Moveable&{value:number,Set:(self:
Stat,value:number)->(),ResetBaseline:(self:Stat,value:number?)->()}export type Progress=Moveable&{value:number,Set:(self
:Progress,value:number)->(),Get:(self:Progress)->number,GetPercentage:(self:Progress)->number,SetRange:(self:Progress,
min:number,max:number)->(),SetText:(self:Progress,text:string?)->(),SetIndeterminate:(self:Progress,state:boolean)->(),
Remove:(self:Progress)->()}export type Console=Moveable&{Set:(self:Console,text:string)->(),Append:(self:Console,line:
string)->(),Clear:(self:Console)->(),Get:(self:Console)->string,Copy:(self:Console)->boolean,SetHeight:(self:Console,
height:number)->(),Remove:(self:Console)->()}export type Section=Moveable&{}export type TabSection={Remove:(self:
TabSection)->()}export type Text=Moveable&{name:string,text:string,Set:(self:Text,text:string)->(),SetTitle:(self:Text,
title:string)->()}export type Divider=Moveable&{text:string,Set:(self:Divider,text:string?)->()}export type Tag={Set:(
self:Tag,props:TagProps)->(),SetColor:(self:Tag,color:Color3)->(),SetText:(self:Tag,text:string?)->(),SetIcon:(self:Tag,
icon:(string|number)?)->(),Remove:(self:Tag)->()}export type Popup={Close:(self:Popup)->()}export type Group=Moveable&{
CreateButton:(self:Group,props:ButtonProps)->Button,CreateToggle:(self:Group,props:ToggleProps)->Toggle,CreateSwitch:(
self:Group,props:ToggleProps)->Toggle,CreateStat:(self:Group,props:StatProps)->Stat,CreateSlider:(self:Group,props:
SliderProps)->Slider,CreateDropdown:(self:Group,props:DropdownProps)->Dropdown?,CreateSection:(self:Group,props:
SectionProps)->Section?,CreateText:(self:Group,props:TextProps)->Text?,CreateDivider:(self:Group,props:DividerProps?)->
Divider?,CreateGroup:(self:Group,props:GroupProps?)->Group}export type Tab={Select:(self:Tab,noAnimation:boolean?)->(),
Deselect:(self:Tab,noAnimation:boolean?)->(),Remove:(self:Tab)->(),CreateButton:(self:Tab,props:ButtonProps)->Button,
CreateToggle:(self:Tab,props:ToggleProps)->Toggle,CreateSwitch:(self:Tab,props:ToggleProps)->Toggle,CreateSlider:(self:
Tab,props:SliderProps)->Slider,CreateDropdown:(self:Tab,props:DropdownProps)->Dropdown,CreateInput:(self:Tab,props:
InputProps)->Input,CreateKeybind:(self:Tab,props:KeybindProps)->Keybind,CreateColorPicker:(self:Tab,props:
ColorPickerProps)->ColorPicker,CreateStat:(self:Tab,props:StatProps)->Stat,CreateProgress:(self:Tab,props:ProgressProps
)->Progress,CreateConsole:(self:Tab,props:ConsoleProps)->Console,CreateSection:(self:Tab,props:SectionProps)->Section,
CreateText:(self:Tab,props:TextProps)->Text,CreateDivider:(self:Tab,props:DividerProps?)->Divider,CreateGroup:(self:Tab,
props:GroupProps?)->Group}export type Window={unloaded:boolean,Flags:{[string]:any},CreateTab:(self:Window,props:
TabProps)->Tab,CreateSection:(self:Window,props:SectionProps)->TabSection,CreateTag:(self:Window,props:TagProps)->Tag,
Notify:(self:Window,props:NotifyProps)->(),Toast:(self:Window,props:ToastProps)->(),Popup:(self:Window,props:PopupProps
)->Popup?,Show:(self:Window)->(),Hide:(self:Window)->(),ToggleHide:(self:Window)->(),ToggleMinimise:(self:Window)->(),
Navigate:(self:Window,tab:string|Tab)->(),ChangeTheme:(self:Window,theme:Theme)->(),SetLocale:(self:Window,localeId:
string)->(),SetTranslator:(self:Window,translator:Translator?)->(),RegisterTranslations:(self:Window,translations:
Translations)->(),Save:(self:Window,name:string?)->boolean,Load:(self:Window,name:string?)->boolean,ListConfigs:(self:
Window)->{string},DeleteConfig:(self:Window,name:string)->boolean,GetPath:(self:Window)->(string,string),Get:(self:
Window,flag:string)->any,Set:(self:Window,flag:string,value:any)->boolean,Unload:(self:Window)->()}export type Rayfield=
{ApolloV2:any?,CreateWindow:(self:Rayfield,props:WindowProps)->Window}return{}end)()end,[41]=function()local aa,ab,ac=a(
41)local ad return(function(...)local ae,af=ac(ab.Parent.variables),{}af.enabled=false type HapticTypes={click:Enum.
HapticEffectType?,notify:Enum.HapticEffectType?}local ag:HapticTypes,ah,ai={},pcall(function()Instance.new'HapticEffect'
:Destroy()return{click=Enum.HapticEffectType.UIHover,notify=Enum.HapticEffectType.UIClick}end)if ah then ag=ai end local
aj:{[Enum.HapticEffectType]:Instance},ak:Instance?={}function af.setContainer(al:Instance?)ak=al end function af.
releaseContainer(al:Instance?)if al==nil or ak==al then ak=nil end end local function al():Instance if ak and ak.Parent
then return ak end return ae.guiContainer end local function am(b:Enum.HapticEffectType):Instance?local c=aj[b]if c and
c.Parent then return c end local d,e=pcall(Instance.new,'HapticEffect')if not d then return nil end local f=e::any f.
Type=b local g=pcall(function()e.Parent=al()end)if not g then e:Destroy()return nil end aj[b]=e return e end local 
function b(c:Enum.HapticEffectType?)if not c or not af.enabled then return end local d=am(c)if d then local e=d::any
pcall(e.Play,d)end end function af.click()b(ag.click)end function af.notify()b(ag.notify)end function af.setEnabled(c:
boolean?)af.enabled=c and true or false if not af.enabled then af.teardown()end end function af.teardown()for c,d in aj
do pcall(d.Destroy,d)aj[c]=nil end end return af end)()end,[42]=function()local aa,ab,ac=a(42)local ad return(function(
...)local ae,af=ac(ab.Parent.network),ac(ab.Parent.log)export type AssetId=number|string export type AssetDownloadUrl=
string export type CacheKey=AssetId export type ResolvedAsset=AssetId export type AssetRequestPayload={Url:string,Method
:string}local ag={Enum={AssetDownloadUrl={RobloxDownloadUrl='https://assetdelivery.roblox.com/v1/asset/?id=%d'::
AssetDownloadUrl,RoProxyDownloadUrl='https://assetdelivery.roproxy.com/v1/asset?id=%d'::AssetDownloadUrl}}}ag.__index=ag
ag.__type='assetResolver'type AssetResolverState={contentCache:{[CacheKey]:string}?,contentCacheOrder:{CacheKey}?,
contentDownloadUrl:AssetDownloadUrl,pendingRequests:{[CacheKey]:{thread}}}export type AssetResolver=AssetResolverState&{
resolve:(self:AssetResolver,value:unknown)->ResolvedAsset?,getAssetContentFromUrl:(self:AssetResolver,url:string,
cacheKey:CacheKey?,forced:boolean?)->string?,getAssetContentFromId:(self:AssetResolver,id:AssetId,forced:boolean?)->
string?}local ah=8 function ag.new(ai:boolean?,aj:AssetDownloadUrl?):AssetResolver local ak:{[CacheKey]:string}?=if ai
then{}else nil local al=setmetatable({contentCache=ak,contentCacheOrder=if ai then{}::{CacheKey}else nil,
contentDownloadUrl=aj or ag.Enum.AssetDownloadUrl.RobloxDownloadUrl,pendingRequests={}}::AssetResolverState,ag)::any
return al end function ag.resolve(ai:AssetResolver,aj:unknown):ResolvedAsset?if type(aj)=='number'then return aj end if
type(aj)~='string'then return nil end if string.sub(aj,1,11)=='rbxasset://'or string.sub(aj,1,11)=='rbxthumb://'then
return aj end local ak=tonumber(string.match(aj,'^rbxassetid://(%d+)$'))if ak then return ak end return nil end local 
function ai(aj:unknown):boolean if type(aj)~='table'then return false end local ak=aj::{Body:unknown,StatusCode:unknown,
Success:unknown}local al=ak.Body if type(al)~='string'or#al==0 then return false end if type(ak.StatusCode)=='number'
then local am=ak.StatusCode::number return am>=200 and am<300 end if type(ak.Success)=='boolean'then return ak.Success::
boolean end return false end function ag.getAssetContentFromUrl(aj:AssetResolver,ak:string,al:CacheKey?,am:boolean?):
string?local b=aj.contentCache if al~=nil and b and not am then local c=b[al]if c then return c end end local c=aj.
pendingRequests if al~=nil then local d=c[al]if d then table.insert(d,coroutine.running())return coroutine.yield()end c[
al]={}end local d,e:string?=(ae.getRequestFn())if not d then af.warn
'No request function available to download asset content.'else local f,g=pcall(d,{Url=ak,Method='GET'}::
AssetRequestPayload)if f and ai(g)then local h=(g::{Body:string}).Body e=h if al~=nil and b then local i=aj.
contentCacheOrder if i and b[al]==nil then table.insert(i,al)local j=if#i>ah then table.remove(i,1)else nil if j~=nil
then b[j]=nil end end b[al]=h end elseif not am then af.warn('Failed to download asset content for url: '..tostring(ak))
end end if al~=nil then local f=c[al]c[al]=nil if f then for g,h in f do coroutine.resume(h,e)end end end return e end
function ag.getAssetContentFromId(aj:AssetResolver,ak:AssetId,al:boolean?):string?local am=aj:resolve(ak)if not am or
type(am)~='number'then af.warn('Invalid asset id: '..tostring(am))return nil end local b=string.format(aj.
contentDownloadUrl,am)return aj:getAssetContentFromUrl(b,am,al)end return ag end)()end,[43]=function()local aa,ab,ac=a(
43)local ad return(function(...)local ae={}function ae.contrastColor(af:Color3):Color3 local ag=0.299*af.R+0.587*af.G+
0.114*af.B return if ag>0.5 then Color3.fromRGB(0,0,0)else Color3.fromRGB(255,255,255)end function ae.toColorSequence(af
:Color3|ColorSequence):ColorSequence return if typeof(af)=='ColorSequence'then af else ColorSequence.new(af)end function
ae.contrastText(af:Color3):Color3 local ag=0.299*af.R+0.587*af.G+0.114*af.B return if ag>0.6 then Color3.fromRGB(20,20,
20)else Color3.fromRGB(255,255,255)end return ae end)()end,[44]=function()local aa,ab,ac=a(44)local ad return(function(
...)local ae={}ae.fontAsset='rbxassetid://12187365364'ae.version='1.2.7'ae.siaToken=
'sia_rayfield_bd0f30653a58a75bac2987e3'ae.pillResizeInfo=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out)ae.icons={close=83277910885129,minimise=108115485663409,maximise=88738500661569,settings=
129180860773723,search=100604009889706,chevron=88479147175134,check=125626312718314,dot=91452555903853,colorpicker=
91452555903853,banner=111263549366178,config=125823673784681,rayfield=80387863064905}ae.accent={on=Color3.fromRGB(238,
241,244),onStroke=Color3.fromRGB(255,255,255)}ae.statAccents={positive={fill=ColorSequence.new(Color3.fromRGB(0,170,127)
,Color3.fromRGB(0,134,98)),stroke=ColorSequence.new(Color3.fromRGB(0,213,156),Color3.fromRGB(0,189,135))},negative={fill
=ColorSequence.new(Color3.fromRGB(172,47,47),Color3.fromRGB(135,37,37)),stroke=ColorSequence.new(Color3.fromRGB(255,75,
75),Color3.fromRGB(244,67,67))},neutral={fill=ColorSequence.new(Color3.fromRGB(220,224,228),Color3.fromRGB(160,165,171))
,stroke=ColorSequence.new(Color3.fromRGB(248,250,252),Color3.fromRGB(205,210,216))}}ae.zIndex={elementLock=60,
elementLockContent=65,bottomFade=100,notification=1500,drag=1000,toast=2000,toastContent=2001,restoreContent=100001,
restoreInteract=100002}ae.displayOrder={window=99999,banner=100000,popup=100001}return ae end)()end,[45]=function()local
aa,ab,ac=a(45)local ad return(function(...)local ae={}function ae.itemFromValue(af,ag)local ah,ai=pcall(function()return
af:FromValue(ag)end)if ah and ai then return ai end local aj,ak=pcall(function()return af:GetEnumItems()end)if not aj
then return nil end for al,am in ak do if am.Value==ag then return am end end return nil end return ae end)()end,[46]=
function()local aa,ab,ac=a(46)local ad return(function(...)local ae,af=ac(ab.Parent.services),{}local ag=ae.getService
'RunService':IsStudio()local ah=not ag and typeof(writefile)=='function'and typeof(readfile)=='function'and typeof(
isfile)=='function'and typeof(isfolder)=='function'and typeof(makefolder)=='function'and typeof(listfiles)=='function'
and typeof(delfile)=='function'and typeof(delfolder)=='function'if ah then function af.writefile(ai:string,aj:string)
writefile(ai,aj)end function af.readfile(ai:string):string return readfile(ai)end if typeof(appendfile)=='function'then
function af.appendfile(ai:string,aj:string)appendfile(ai,aj)end end function af.isfile(ai:string):boolean return isfile(
ai)end function af.delfile(ai:string)delfile(ai)end function af.listfiles(ai:string):{string}return listfiles(ai)end
function af.makefolder(ai:string)makefolder(ai)end function af.isfolder(ai:string):boolean return isfolder(ai)end
function af.delfolder(ai:string)delfolder(ai)end elseif ag then local ai=Instance.new'Folder'ai.Name='Filesystem'ai.
Parent=ae.getService'ReplicatedStorage'local function aj(ak:string):{string}local al={}for am in string.gmatch(ak,
'[^/]+')do table.insert(al,am)end return al end local function ak(al:{string},am:boolean):Instance?local b:Instance=ai
for c=1,#al-1 do local d=b:FindFirstChild(al[c])if not d then if not am then return nil end local e=Instance.new'Folder'
e.Name=al[c]e.Parent=b d=e end b=d::Instance end return b end local function al(am:Instance?):StringValue?if am and am:
IsA'StringValue'then return am end return nil end function af.writefile(am:string,b:string)local c=aj(am)assert(#c>0,
'Invalid path')local d=ak(c,true)assert(d,'Invalid path')local e=c[#c]local f=d:FindFirstChild(e)local g=al(f)if g then
g.Value=b else if f then f:Destroy()end local h=Instance.new'StringValue'h.Name=e h.Value=b h.Parent=d end end function
af.readfile(am:string):string local b=aj(am)assert(#b>0,'Invalid path')local c=ak(b,false)assert(c,'File not found: '..
am)local d=c:FindFirstChild(b[#b])local e=al(d)assert(e,'File not found: '..am)return e.Value end function af.isfile(am:
string):boolean local b=aj(am)if#b==0 then return false end local c=ak(b,false)if not c then return false end return al(
c:FindFirstChild(b[#b]))~=nil end function af.listfiles(am:string):{string}local b,c:Instance=aj(am),ai for d,e in b do
local f=c:FindFirstChild(e)if not f or not f:IsA'Folder'then error('Folder not found: '..am)end c=f end local d:{string}
={}for e,f in c:GetChildren()do table.insert(d,am..'/'..f.Name)end return d end function af.delfile(am:string)local b=
aj(am)assert(#b>0,'Invalid path')local c=ak(b,false)assert(c,'File not found: '..am)local d=c:FindFirstChild(b[#b])local
e=al(d)assert(e,'File not found: '..am)e:Destroy()end function af.makefolder(am:string)local b=aj(am)if#b==0 then return
end local c:Instance=ai for d,e in b do local f=c:FindFirstChild(e)if not f then local g=Instance.new'Folder'g.Name=e g.
Parent=c f=g end c=f::Instance end end function af.isfolder(am:string):boolean local b=aj(am)if#b==0 then return false
end local c:Instance=ai for d,e in b do local f=c:FindFirstChild(e)if not f or not f:IsA'Folder'then return false end c=
f end return true end function af.delfolder(am:string)local b=aj(am)assert(#b>0,'Invalid path')local c=ak(b,false)
assert(c,'Folder not found: '..am)local d=c:FindFirstChild(b[#b])assert(d and d:IsA'Folder','Folder not found: '..am)d:
Destroy()end end if af.writefile and not af.appendfile then function af.appendfile(ai:string,aj:string)local ak=if af.
isfile(ai)then af.readfile(ai)else nil af.writefile(ai,if ak then ak..aj else aj)end end function af.ensureFolder(ai:
string)if not af.isfolder(ai)then af.makefolder(ai)end end function af.ensureDir(ai:string)local aj=''for ak in string.
gmatch(ai,'[^/]+')do aj=if aj==''then ak else aj..'/'..ak if not af.isfolder(aj)then af.makefolder(aj)end end end return
af end)()end,[47]=function()local aa,ab,ac=a(47)local ad return(function(...)local ae,af,ag,ah=ac(ab.Parent.filesystem),
ac(ab.Parent.path),'Rayfield',{}ah.__index=ah export type FileSystemManager={root:string,assets:string,getPath:(self:
FileSystemManager,subpath:string?)->string,getAssetsFolder:(self:FileSystemManager,subfolder:string?)->string,
getRootFolder:(self:FileSystemManager)->string}function ah.new(ai:string?):FileSystemManager local aj=ai or ag local ak=
setmetatable({root=aj,assets=aj..'/Assets'},ah)::any pcall(ae.ensureFolder,ak.root)pcall(ae.ensureFolder,ak.assets)
return ak end function ah.getPath(ai,aj:string?):string return af.join(ai.root,aj)end function ah.getAssetsFolder(ai,aj:
string?):string if aj then local ak=af.join(ai.assets,aj)pcall(ae.ensureFolder,ak)return ak end return ai.assets end
function ah.getRootFolder(ai):string return ai.root end return ah end)()end,[48]=function()local aa,ab,ac=a(48)local ad
return(function(...)local ae,af,ag={},2166136261,16777619 local function ah(ai:string):number local aj=af for ak=1,#ai
do aj=bit32.bxor(aj,string.byte(ai,ak))local al=aj%65536 local am=(aj-al)/65536 aj=(((am*ag)%65536)*65536+al*ag)%
4294967296 end return aj end function ae.deriveFlagFromName(ai:string):string local aj=ai:gsub('(%S+)',function(aj:
string):string return aj:sub(1,1):upper()..aj:sub(2,-1)end):gsub('[^%w]','')if aj==''and ai~=''then return string.
format('Flag%08x',ah(ai))end return aj end return ae end)()end,[49]=function()local aa,ab,ac=a(49)local ad return(
function(...)local ae=ac(ab.Parent.services)local af,ag,ah,ai,aj,ak=ae.getService'HttpService',ae.getService'RunService'
,ac(ab.Parent.filesystem),ac(ab.Parent.assetResolver),ac(ab.Parent.log),ac(ab.Parent.path)local function al(am:unknown):
string?local b,c=pcall(function()return af:JSONEncode(am)end)if b and type(c)=='string'then return c else aj.warn(
'Failed to encode JSON:',c)return nil end end local function am(b:string):unknown?local c,d=pcall(function()return af:
JSONDecode(b)end)if c then return d else aj.warn('Failed to decode JSON:',d)return nil end end local b={}b.__type=
'fontManager'export type FontFace={name:string,family:string,weight:number,style:string,assetId:string}export type
FontManifest={name:string,faces:{FontFace}}export type CachedFont={customId:number|string,manifest:FontManifest,
loadedFromDisk:boolean,variants:{[string]:Font}}export type FontCache={[number]:CachedFont}export type
FontResolverOptions={fallbackFont:Font?,saveToDisk:boolean?,skipCache:boolean?}type FontManagerState={_debug:boolean,
_pendingLoads:{[string]:{thread}},rootFolder:string,assetResolver:ai.AssetResolver,defaultOptions:FontResolverOptions,
fontCache:FontCache?}export type FontManager=FontManagerState&{resolve:(self:FontManager,id:number|string)->Font?,
loadFont:(self:FontManager,id:(number|string)?,fontWeight:Enum.FontWeight?,fontStyle:Enum.FontStyle?,saveToDisk:boolean?
,skipCache:boolean?)->Font?,getFontFromId:(self:FontManager,id:number|string)->Font?}export type fontManager=FontManager
local function c(d:unknown):FontManifest?local e=d::any if type(e)~='table'or type(e.name)~='string'or type(e.faces)~=
'table'then return nil end e.name=ak.sanitizeFile(e.name)if#e.name==0 or#e.faces==0 then return nil end for f,g in e.
faces do if type(g)~='table'or type(g.name)~='string'or type(g.assetId)~='string'then return nil end g.name=ak.
sanitizeFile(g.name)if#g.name==0 then return nil end end return e::FontManifest end local d={'\0\1\0\0','OTTO','true',
'ttcf','wOFF','wOF2'}local function e(f:string):boolean for g,h in d do if string.sub(f,1,#h)==h then return true end
end return false end local f=getfenv()local function g(h:Enum.FontWeight,i:Enum.FontStyle):string return tostring(h)..
'|'..tostring(i)end local function h(i:unknown):number?if type(i)=='number'then return i end if type(i)=='string'then
return tonumber(i)end return nil end function b.__index(i:FontManagerState,j:unknown):unknown local k=(b::any)[j]if k~=
nil then return k end local l=h(j)if not l then return nil end local m=i.fontCache if m then local n=m[l]if n then local
o=g(Enum.FontWeight.Regular,Enum.FontStyle.Normal)local p=n.variants and n.variants[o]if p then return p end for q,r in
pairs(n.variants or{})do return r end end end return nil end function b.new(i:string,j:boolean?,k:boolean?,l:ai.
AssetDownloadUrl?,m:FontResolverOptions?):FontManager local n=m or{saveToDisk=true,skipCache=not k or false,fallbackFont
=Font.fromEnum(Enum.Font.SourceSans)}local o=setmetatable({rootFolder=i,fontCache=if k then{}::FontCache else nil,
assetResolver=ai.new(k,l),defaultOptions=n,_debug=j or ag:IsStudio()or false,_pendingLoads={}}::FontManagerState,b)::any
pcall(ah.ensureFolder,i)return o end local function i(j:FontManager,k:number,l:Enum.FontWeight,m:Enum.FontStyle,n:string
):Font?local o=j.rootFolder..'/'..k..'.json'if typeof(ah.isfile)~='function'then return j.defaultOptions.fallbackFont
end local p,q:string?=false if ag:IsStudio()and j._debug then aj.warn
[[Font manifest loading is not supported in Studio. Using default font manifest for testing.]]q=
[[{"name":"Inter","faces":[{"name":"Thin","weight":100,"style":"normal","assetId":"rbxassetid://12187277209"},{"name":"Extra Light","weight":200,"style":"normal","assetId":"rbxassetid://12187293441"},{"name":"Light","weight":300,"style":"normal","assetId":"rbxassetid://12187268450"},{"name":"Regular","weight":400,"style":"normal","assetId":"rbxassetid://12187266066"},{"name":"Medium","weight":500,"style":"normal","assetId":"rbxassetid://12187336822"},{"name":"Semi Bold","weight":600,"style":"normal","assetId":"rbxassetid://12187254443"},{"name":"Bold","weight":700,"style":"normal","assetId":"rbxassetid://12187275575"},{"name":"Extra Bold","weight":800,"style":"normal","assetId":"rbxassetid://12187267750"},{"name":"Black","weight":900,"style":"normal","assetId":"rbxassetid://12187359223"}]}]]
elseif ah.isfile(o)then local r,s=pcall(ah.readfile,o)q=r and s or nil else q=j.assetResolver:getAssetContentFromId(k,
false)p=q~=nil end local r:FontManifest?if q then local s,t=pcall(am,q)if s and t then r=c(t)else if j._debug then aj.
warn('Failed to parse font manifest for font id: '..tostring(k)..'. Error: '..tostring(t))end end else return j.
defaultOptions.fallbackFont end if not r then if j._debug then aj.warn('Font manifest is nil for font id: '..tostring(k)
)end pcall(ah.delfile,o)return j.defaultOptions.fallbackFont end if p and q then pcall(ah.writefile,o,q)end local s,t=j.
rootFolder..'/'..r.name,true if not pcall(ah.ensureFolder,s)then return j.defaultOptions.fallbackFont end for u,v in
ipairs(r.faces)do local w=s..'/'..v.name:gsub(' ','-')..'.ttf'if ah.isfile(w)then local x,y=pcall(ah.readfile,w)if not x
or type(y)~='string'or not e(y)then pcall(ah.delfile,w)end end if not ah.isfile(w)then local x=j.assetResolver:resolve(v
.assetId)local y=if x~=nil then j.assetResolver:getAssetContentFromId(x,false)else nil if not y or not e(y)then t=false
if j._debug then aj.warn('Font face content is missing or not a font for font id: '..tostring(k)..', face: '..v.name)end
continue end pcall(ah.writefile,w,y)end local x,y=pcall(f.getcustomasset,w)if x and type(y)=='string'then r.faces[u].
assetId=y if j._debug then aj.print('Loaded font face for id: '..tostring(k)..', face: '..v.name)end else t=false if j.
_debug then aj.warn('Failed to load font face for id: '..tostring(k)..', face: '..v.name)end end end if not t then
return j.defaultOptions.fallbackFont end local u=al(r)if not u or not pcall(ah.writefile,s..'/manifest.json',u)then
return j.defaultOptions.fallbackFont end local v,w=pcall(f.getcustomasset,s..'/manifest.json')if not v or not w then if
j._debug then aj.warn('Failed to load font manifest for id: '..tostring(k))end return j.defaultOptions.fallbackFont end
local x,y=pcall(Font.new,w::any,l,m)if not x or not y then if j._debug then aj.warn('Failed to load font for id: '..
tostring(k))end return j.defaultOptions.fallbackFont end local z=j.fontCache if z then z[k]={customId=w,manifest=r,
loadedFromDisk=true,variants={[n]=y}}if j._debug then aj.print('Cached font for id: '..tostring(k))end end return y end
function b.loadFont(j:FontManager,k:(number|string)?,l:Enum.FontWeight?,m:Enum.FontStyle?,n:boolean?,o:boolean?):Font?if
n==nil then n=j.defaultOptions.saveToDisk end if o==nil then o=j.defaultOptions.skipCache end local p,q=l or Enum.
FontWeight.Regular,m or Enum.FontStyle.Normal local r,s=g(p,q),j.assetResolver:resolve(k)local t=h(s)if not t then aj.
warn('Invalid font id: '..tostring(k))return j.defaultOptions.fallbackFont end local u=j.fontCache if u and not o then
local v=u[t]if v then local w=v.variants and v.variants[r]if w then if j._debug then aj.print(
'Loaded font from cache for id: '..tostring(t))end return w end local x,y=pcall(Font.new,v.customId::any,p,q)if x and y
then v.variants=v.variants or{}v.variants[r]=y if j._debug then aj.print('Loaded font variant from cache for id: '..
tostring(t))end return y else if j._debug then aj.warn('Failed to load font from cache for id: '..tostring(t))end u[t]=
nil return j.defaultOptions.fallbackFont end end end if not n then if j._debug then aj.warn
[[Font loading without saving to disk can be detected by Anti-cheats.]]end return j.defaultOptions.fallbackFont end
local v,w=j._pendingLoads,tostring(t)..'|'..r local x=v[w]if x then table.insert(x,coroutine.running())return coroutine.
yield()end v[w]={}local y,z=pcall(i,j,t,p,q,r)local A=if y then z else j.defaultOptions.fallbackFont x=v[w]v[w]=nil if x
then for B,C in x do coroutine.resume(C,A)end end return A end function b.resolve(j:FontManager,k:number|string):Font?
local l=h(k)if not l then return nil end local m=j.fontCache if m then local n=m[l]if n then if j._debug then aj.print(
'Resolved font for id: '..tostring(l))end for o,p in pairs(n.variants or{})do return p end end end return nil end
function b.getFontFromId(j:FontManager,k:number|string):Font?return j:resolve(k)end return b end)()end,[50]=function()
local aa,ab,ac=a(50)local ad return(function(...)local ae,af,ag,ah={},ac(ab.Parent.textMetrics),ac(ab.Parent.colors),ac(
ab.Parent.flagNames)ae.textWidth=af.textWidth ae.textHeight=af.textHeight ae.deriveFlagFromName=ah.deriveFlagFromName ae
.contrastColor=ag.contrastColor ae.toColorSequence=ag.toColorSequence ae.contrastText=ag.contrastText return ae end)()
end,[51]=function()local aa,ab,ac=a(51)local ad return(function(...)local ae,af,ag,ah=ac(ab.Parent.network),ac(ab.Parent
.log),ac(ab.Parent.runtime),{}ah.period=300 ah.giveUpAfter=3 local ai:{[string]:{}}={}export type Environment={isStudio:
boolean,get:((url:string)->number?)?,spawn:(callback:()->())->(),wait:(seconds:number)->()}ah.base=
'https://www.sentivel.com/api/heartbeat/'local aj={['sentivel.com']=true,['www.sentivel.com']=true}local function ak(al:
string):boolean return#al>=32 and#al<=128 and string.match(al,'^%x+$')~=nil end function ah.resolve(al:any):(string?,
string?)if type(al)~='string'then return nil,`heartbeat takes your Sentivel ping URL or token as a string, got {typeof(
al)}`end if#al>512 then return nil,
[[heartbeat is far too long to be a Sentivel ping URL. Copy the ping URL and try again]]end local am=string.gsub(string.
gsub(al,'\u{a0}',' '),'\u{200b}','')am=string.gsub(am,'\u{feff}','')local b=string.match(am,'^%s*(.-)%s*$')::string if b
==''then return nil,[[heartbeat is empty. Paste the ping URL from your Sentivel heartbeat monitor]]end if not string.
find(b,'://',1,true)and string.find(b,'/',1,true)then b='https://'..b end local c=b if string.find(b,'://',1,true)then
local d,e=string.match(b,'^[Hh][Tt][Tt][Pp][Ss]?://([^/?#]+)(.*)$')local f=if d then string.gsub(string.gsub(string.
lower(d),':443$',''),'%.$','')else nil if not f or not aj[f]then return nil,
[[heartbeat only pings Sentivel. Use the ping URL from your heartbeat monitor]]end local g=string.match(e::string,
'^/api/heartbeat/([^/?#]+)/?$')if not g then return nil,
[[That Sentivel link isn't a heartbeat ping URL. It should look like ]]..ah.base..'<token>'end c=g end if not ak(c)then
if string.match(c,'^%x+%-%x+%-%x+%-%x+%-%x+$')then return nil,
[[That looks like a monitor ID. heartbeat needs the monitor's ping URL, not its ID]]end return nil,
[[That doesn't look like a Sentivel heartbeat token. Copy the whole ping URL and try again]]end return ah.base..string.
lower(c),nil end function ah.transport(al:any?,am:any?):((url:string)->number?)?local b=ae.getRequestFn(al)if b then
return function(c:string):number?local d=b{Url=c,Method='GET'}return if type(d)=='table'then tonumber(d.StatusCode)else
nil end end local c=am or game local d,e=pcall(function()return c.HttpGet end)if d and type(e)=='function'then return
function(f:string):number?local g,h=pcall(function()return c:HttpGet(f)end)if not g and string.find(tostring(h),'404',1,
true)then return 404 end return nil end end return nil end local function al():Environment local am=ag.runService:
IsStudio()return{isStudio=am,get=if am then nil else ah.transport(),spawn=function(b)task.defer(b)end,wait=function(b)
task.wait(b)end}end function ah.start(am:any,b:()->boolean,c:Environment?):boolean local d,e=ah.resolve(am)if not d then
af.warn(`Rayfield: {e}.`)return false end local f=c or al()if f.isStudio then return false end local g=f.get if not g
then af.warn[[Rayfield: heartbeat couldn't find an HTTP function in this executor, so no pings will be sent.]]return
false end local h,i,j=g::(url:string)->number?,d::string,{}ai[i]=j f.spawn(function()local k=0 while ai[i]==j and b()do
local l,m=pcall(h,i)k=if l and m==404 then k+1 else 0 if k>=ah.giveUpAfter then af.warn
[[Rayfield: Sentivel doesn't recognise this heartbeat, so pings have stopped. Check the ping URL.]]break end f.wait(ah.
period)end if ai[i]==j then ai[i]=nil end end)return true end return ah end)()end,[52]=function()local aa,ab,ac=a(52)
local ad return(function(...)local ae,af=ac(ab.Parent.imageCache),ac(ab.Parent.variables)type AvatarCallback=ae.
AvatarCallback type PreloadCallback=ae.PreloadCallback local ag={}ag.rewrites=ae.rewrites ag.onBlock=nil::((unknown)->()
)?type PendingProperties={[string]:boolean}ag.pending={}::{[number]:{[Instance]:PendingProperties}}local ah,ai:{[string]
:boolean}=false,{Image=true,HoverImage=true,PressedImage=true}local function aj(ak:unknown):number?if type(ak)=='number'
then return ak elseif type(ak)=='string'then return tonumber(string.match(ak,'^rbxassetid://(%d+)$'))end return nil end
local function ak(al:unknown):string if ag.onBlock then ag.onBlock(al)end return''end function ag.preload(al:
PreloadCallback?):(boolean,number)ah=false return ae.preload(function(am)ah=true table.clear(ag.pending)if al then al(am
)end end)end function ag.avatar(al:number,am:AvatarCallback?):string if not af.secureMode then return`rbxthumb://type=AvatarHeadShot&id={
al}&w=48&h=48`end return ae.avatar(al,am)end function ag.assign(al:Instance,am:string,b:unknown)local c=al::any if not
ai[am]then c[am]=b return end c[am]=ag.resolve(b)if af.secureMode and not ah then local d=aj(b)if d and not ag.rewrites[
d]then local e=ag.pending[d]if not e then e=setmetatable({},{__mode='k'})::any ag.pending[d]=e end local f=e[al]if not f
then f={}e[al]=f end f[am]=true end end end ae.onCached=function(al:number)local am=ag.pending[al]if not am then return
end local b=ag.rewrites[al]if b then for c,d in am do if c.Parent then local e=c::any for f in d do e[f]=b end end end
end ag.pending[al]=nil end function ag.resolve(al:unknown):string if al==nil or al==0 or al==''then return''end if type(
al)=='string'then if string.sub(al,1,11)=='rbxasset://'then return al end if string.sub(al,1,11)=='rbxthumb://'then
return if af.secureMode then ak(al)else al end end local am:number?if type(al)=='number'then am=al elseif type(al)==
'string'then am=tonumber(string.match(al,'^rbxassetid://(%d+)$'))end local b=if am then ag.rewrites[am]else nil if b
then return b end if af.secureMode then return ak(al)end if type(al)=='number'then return'rbxassetid://'..al end if
type(al)=='string'then return al end return ak(al)end return ag end)()end,[53]=function()local aa,ab,ac=a(53)local ad
return(function(...)local ae,af,ag,ah=ac(ab.Parent.filesystem),ac(ab.Parent.path),ac(ab.Parent.variables),ac(ab.Parent.
constants)export type RewriteMap={[number]:string}export type CacheSettledCallback=(failed:number)->()export type
PreloadCallback=CacheSettledCallback export type AvatarCallback=(uri:string)->()export type OnCachedCallback=(id:number
)->()export type ThumbnailEntry={state:string?,imageUrl:string?}export type ThumbnailResponse={data:{ThumbnailEntry}?}
local ai,aj,ak,al,am,b,c,d:{[number]:string}={},ag.fileSystemManager:getRootFolder(),ag.fileSystemManager:
getAssetsFolder(),ag.assetResolver,[[https://raw.githubusercontent.com/SiriusSoftwareLtd/rayfield-gen2/main/assets/]],48
,[[https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=%dx%d&format=Png&isCircular=false]],{}for e,f
in ah.icons do local g=f::number d[g]=am..tostring(g)..'.png'end local e=0 for f in d do e+=1 end ai.rewrites={}::
RewriteMap ai.onCached=nil::OnCachedCallback?local f='\137PNG\r\n\26\n'local function g(h:string,i:string):string?if
type(getfenv().getcustomasset)~='function'or typeof(ae.isfile)~='function'then return nil end if not ae.isfile(h)then
pcall(ae.ensureFolder,aj)pcall(ae.ensureFolder,ak)local j=al:getAssetContentFromUrl(i,h,false)if not j or string.sub(j,1
,8)~=f then return nil end if not pcall(ae.writefile,h,j)then return nil end end local j,k=pcall(getfenv().
getcustomasset,h)return if j and type(k)=='string'then k else nil end local function h(i:number):string return af.join(
ak,'avatar_'..tostring(i)..'.png')end local function i(j:string):string?local k,l=pcall(function()return ag.httpService:
JSONDecode(j)end)if not k or type(l)~='table'then return nil end local m=(l::ThumbnailResponse).data if type(m)~='table'
then return nil end local n=m[1]if type(n)~='table'then return nil end local o=n::ThumbnailEntry if o.state=='Completed'
and type(o.imageUrl)=='string'then return o.imageUrl end return nil end local function j(k:number):string?local l:string
?for m=1,4 do local n=al:getAssetContentFromUrl(string.format(c,k,b,b),'avatar:'..tostring(k),m>1)if n then local o=i(n)
if o then l=o break end end if m<4 then task.wait(0.3)end end if not l then return nil end return g(h(k),l)end local k:{
[number]:{AvatarCallback}},l:{[number]:boolean}={},{}function ai.preload(m:PreloadCallback?):(boolean,number)local n=
getfenv()if type(n.getcustomasset)~='function'or typeof(ae.isfile)~='function'then if m then task.defer(m,e)end return
false,e end local o=ai.rewrites table.clear(o)local function p()if not m then return end local q=0 for r in d do if not
o[r]then q+=1 end end m(q)end local q,r,s=0,0,true for t,u in d do local v,w:string?=(af.join(ak,tostring(t)..'.png'))if
ae.isfile(v)then local x,y=pcall(n.getcustomasset,v)w=if x and type(y)=='string'then y else nil end if w then o[t]=w
else r+=1 q+=1 task.spawn(function()local x=g(v,u)if x then o[t]=x if ai.onCached then pcall(ai.onCached,t)end end q-=1
if q==0 and not s then p()end end)end end s=false if q==0 then p()end return r==0,r end function ai.avatar(m:unknown,n:
AvatarCallback?):string if type(m)~='number'then return''end if typeof(ae.isfile)~='function'then return''end local o=h(
m)if ae.isfile(o)then local p,q=pcall(getfenv().getcustomasset,o)if p and type(q)=='string'then return q end end if l[m]
then return''end local p=k[m]if p then if n then table.insert(p,n)end return''end if n then k[m]={n}task.spawn(function(
)local q,r=j(m),k[m]k[m]=nil if not q then l[m]=true return end if r then for s,t in r do pcall(t,q)end end end)end
return''end return ai end)()end,[54]=function()local aa,ab,ac=a(54)local ad return(function(...)local ae,af={},64 local
ag,ah,ai=af-1,38,3 export type Mode='top'|'sidebar'export type Layout={mode:Mode,topbarHeight:number,chromeHeight:number
,pageDirection:Enum.FillDirection,fadeSize:UDim2,fadeTransparency:NumberSequence,fadeCorners:{string}?,tabStripTop:
number?,tabStripHeight:number?,tabPageLeftInset:number?,tabPageRightInset:number?,elementSectionInset:number?,railWidth:
number?,railCollapsedWidth:number?,railCollapseBelow:number?,rowHeight:number?,rowCornerRadius:number?,rowSpacing:number
?,railPadding:number?,rowInset:number?,rowPadding:number?,rowContentSpacing:number?,rowIconSize:number?,footerHeight:
number?,avatarSize:number?,cardTransparency:number?,cardStrokeRotation:number?,cardStrokeTransparency:NumberSequence?,
cardCorners:{string}?}ae.top={mode='top'::Mode,topbarHeight=af,chromeHeight=ag+ah+ai,tabStripTop=ag,tabStripHeight=ah,
tabPageLeftInset=10,tabPageRightInset=10,elementSectionInset=40,pageDirection=Enum.FillDirection.Horizontal,fadeSize=
UDim2.new(1,0,-9.3E-2,100),fadeTransparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.
new(0.4414,0),NumberSequenceKeypoint.new(0.7007,0.631),NumberSequenceKeypoint.new(1,1)}}::Layout ae.sidebar={mode=
'sidebar'::Mode,topbarHeight=af,chromeHeight=af,tabPageLeftInset=0,tabPageRightInset=28,elementSectionInset=40,railWidth
=195,railCollapsedWidth=64,railCollapseBelow=560,rowHeight=34,rowCornerRadius=11,rowSpacing=4,railPadding=14,rowInset=15
,rowPadding=10,rowContentSpacing=8,rowIconSize=18,footerHeight=40,avatarSize=30,pageDirection=Enum.FillDirection.
Vertical,cardTransparency=0.98,cardStrokeRotation=55,cardCorners={'TopLeftRadius','BottomRightRadius'},
cardStrokeTransparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0.9),NumberSequenceKeypoint.new(0.128,0.95),
NumberSequenceKeypoint.new(0.414,0.985),NumberSequenceKeypoint.new(1,1)},fadeSize=UDim2.new(1,0,0,55),fadeTransparency=
NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.377,0),NumberSequenceKeypoint.new(1,1)},
fadeCorners={'BottomRightRadius'}}::Layout function ae.get(aj:unknown):Layout?if aj=='sidebar'then return ae.sidebar
elseif aj=='top'then return ae.top end return nil end function ae.railWidthFor(aj:Layout,ak:number):number if aj.mode~=
'sidebar'then return 0 end local al=aj.railWidth::number if ak<(aj.railCollapseBelow::number)then return aj.
railCollapsedWidth::number end return al end return ae end)()end,[55]=function()local aa,ab,ac=a(55)local ad return(
function(...)local ae,af,ag=ac(ab.Parent.variables),ac(ab.Parent.log),{}export type LocaleToken={[any]:string}export
type Translator=(source:string,localeId:string)->string?export type TranslationTables={[string]:{[string]:string}}ag.
strings={}::TranslationTables ag.current='en'ag.translator=nil::Translator?local ah={}local function ai(aj:string):
string return string.match(aj,'^(%a+)')or aj end function ag.t(aj:unknown):unknown if type(aj)~='string'or aj==''then
return aj end return{[ah]=aj}end function ag.isToken(aj:unknown):boolean return type(aj)=='table'and type((aj::{[any]:
unknown})[ah])=='string'end function ag.sourceOf(aj:LocaleToken):string return aj[ah]end function ag.resolve(aj:unknown)
:any if type(aj)~='string'then return aj end if ag.translator then local ak,al=pcall(ag.translator,aj,ag.current)if ak
and type(al)=='string'and al~=''then return al end end local ak=ag.strings[ag.current]if ak and ak[aj]then return ak[aj]
end local al=ag.strings[ai(ag.current)]if al and al[aj]then return al[aj]end return aj end function ag.register(aj:
TranslationTables?)if type(aj)~='table'then return end for ak,al in aj do if type(ak)=='string'and type(al)=='table'then
ak=string.lower(ak)local am=ag.strings[ak]if not am then am={}ag.strings[ak]=am end for b,c in al do if type(b)==
'string'and type(c)=='string'then am[b]=c else af.warn(`Rayfield: skipping a '{ak}' translation, entries must be string to string.`
)end end end end end function ag.setActive(aj:string?):string ag.current=if type(aj)=='string'and aj~=''then string.
lower(aj)else'en'return ag.current end function ag.detect():string local aj=ae.localizationService.RobloxLocaleId if
type(aj)=='string'and aj~=''then return string.lower(aj)end return'en'end return ag end)()end,[56]=function()local aa,ab
,ac=a(56)local ad return(function(...)local function ae<T>(af:T):T local ag=af::any function ag.Lock(ah,ai:string?)ah.
window:_setElementLocked(ah,true,ai)end function ag.Unlock(ah)ah.window:_setElementLocked(ah,false)end function ag.
IsLocked(ah):boolean return ah.locked==true end return af end return ae end)()end,[57]=function()local aa,ab,ac=a(57)
local ad return(function(...)local ae,af=ac(ab.Parent.runtime),{}type SuppressPredicate=()->boolean local function ag():
boolean return ae.secureMode end local ah:SuppressPredicate,ai:SuppressPredicate?=ag function af.setSecureModeSource(aj:
SuppressPredicate?)ah=if type(aj)=='function'then aj else ag end function af.setSuppressPredicate(aj:SuppressPredicate?)
ai=if type(aj)=='function'then aj else nil end local function aj():boolean if ai and ai()then return true end return ah(
)end function af.warn(...)if aj()then return end warn(...)end function af.print(...)if aj()then return end print(...)end
return af end)()end,[58]=function()local aa,ab,ac=a(58)local ad return(function(...)local function ae<T>(af:T):T local
ag=af::any function ag.MoveTo(ah,ai:number)ah.tab:_moveElement(ah,ai)end function ag.MoveToTop(ah)ah.tab:_moveElement(ah
,1)end function ag.MoveToBottom(ah)ah.tab:_moveElement(ah,#ah.tab.elements)end function ag.MoveUp(ah)local ai=table.
find(ah.tab.elements,ah)if ai then ah.tab:_moveElement(ah,ai-1)end end function ag.MoveDown(ah)local ai=table.find(ah.
tab.elements,ah)if ai then ah.tab:_moveElement(ah,ai+1)end end return af end return ae end)()end,[59]=function()local aa
,ab,ac=a(59)local ad return(function(...)local ae={}ae.__index=ae export type RequestFn=(...any)->any function ae.
getRequestFn(af:any?):RequestFn?af=af or getfenv()return af.request or af.http_request or(af.http and af.http.request)or
(af.syn and af.syn.request)or(af.fluxus and af.fluxus.request)end return ae end)()end,[60]=function()local aa,ab,ac=a(60
)local ad return(function(...)local ae=ac(ab.Parent.variables)local af,ag=ae.textService,{}ag.__index=ag local ah=20
local function ai(aj,ak,al)local am=Instance.new'GetTextBoundsParams'am.Text=al am.Font=aj am.Size=ak am.Width=math.huge
local b,c=pcall(af.GetTextBoundsAsync,af,am)return if b then c else Vector2.new(ak*0.6,ak)end local aj={}local function 
ak(al,am)local b=tostring(al.Family)..'|'..tostring(al.Weight)..'|'..tostring(al.Style)..'|'..tostring(am)local c=aj[b]
if c then return c end local d,e={},0 for f=0,9 do local g=math.ceil(ai(al,am,tostring(f)).X)d[f]=g if g>e then e=g end
end c={advance=d,maxWidth=e}aj[b]=c return c end function ag.new(al,am,b)b=b or{}local c=setmetatable({window=al,
container=am,textSize=b.textSize or 16,transparency=b.transparency or 1,duration=b.duration or 0.55,slots={},length=0},
ag)c.roll=TweenInfo.new(c.duration,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)c.zIndex=math.max(am.ZIndex+1,6)c.
height=math.ceil(c.textSize)local d=ak(al.theme.Font,c.textSize)c.advance=d.advance c.maxWidth=d.maxWidth al:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=b.alignment or Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,0),Parent=am})return c end function ag._reel(al,am)local b=al.slots[am]if b.reel then return b.reel end local c=al.
window:Create('Frame',{Name='Reel',Size=UDim2.fromOffset(al.maxWidth,al.height),BackgroundTransparency=1,BorderSizePixel
=0,ClipsDescendants=true,ZIndex=al.zIndex,Parent=al.container})local d=al.window:Create('Frame',{Size=UDim2.fromOffset(
al.maxWidth,al.height),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,0),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=al.zIndex,Parent=c})for e=0,ah-1 do al.window:Create('TextLabel',{Text=tostring(e%10),Position=
UDim2.fromOffset(0,e*al.height),Size=UDim2.fromOffset(al.maxWidth,al.height),BackgroundTransparency=1,BorderSizePixel=0,
TextSize=al.textSize,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,
TextTransparency=al.transparency,ZIndex=al.zIndex,Parent=d},{TextColor3='ContentColor',FontFace='Font'})end local e={
cell=c,strip=d,digit=0,target=0,stripTween=nil,sizeTween=nil}b.reel=e return e end function ag._static(al,am)local b=al.
slots[am]if b.static then return b.static end local c=al.window:Create('TextLabel',{Name='Static',Size=UDim2.fromOffset(
0,al.height),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,TextSize=al.textSize,
TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,TextTransparency=al.transparency,
ZIndex=al.zIndex,Parent=al.container},{TextColor3='ContentColor',FontFace='Font'})b.static=c return c end local function 
al(am)if am.stripTween then am.stripTween:Cancel()am.stripTween=nil end if am.sizeTween then am.sizeTween:Cancel()am.
sizeTween=nil end end function ag._reelSnap(am,b,c)al(b)b.cell.Size=UDim2.fromOffset(am.advance[c],am.height)b.strip.
Position=UDim2.new(0.5,0,0,-c*am.height)b.digit=c b.target=c end function ag._reelRoll(am,b,c,d)if b.stripTween or b.
sizeTween then am:_reelSnap(b,b.target)end local e=b.digit if e==c then return end local f,g if d then f=e g=e+(c-e)%10
else f=e+10 g=f-(e-c)%10 end b.strip.Position=UDim2.new(0.5,0,0,-f*am.height)b.target=c local h,i=ae.tweenService:
Create(b.strip,am.roll,{Position=UDim2.new(0.5,0,0,-g*am.height)}),ae.tweenService:Create(b.cell,am.roll,{Size=UDim2.
fromOffset(am.advance[c],am.height)})b.stripTween=h b.sizeTween=i h.Completed:Connect(function(j)if j==Enum.
PlaybackState.Completed and b.stripTween==h then am:_reelSnap(b,c)end end)h:Play()i:Play()b.digit=c end function ag.
_putDigit(am,b,c,d,e)local f=am:_reel(b)local g=not f.cell.Visible f.cell.Visible=true f.cell.LayoutOrder=-b if am.slots
[b].static then am.slots[b].static.Visible=false end if e and not g then am:_reelRoll(f,c,d)else am:_reelSnap(f,c)end
end function ag._putStatic(am,b,c)local d=am:_static(b)if not d.Visible then d.TextTransparency=am.transparency end d.
Text=c d.Visible=true d.LayoutOrder=-b if am.slots[b].reel then am.slots[b].reel.cell.Visible=false end end function ag.
_hide(am,b)local c=am.slots[b]if not c then return end if c.reel then c.reel.cell.Visible=false end if c.static then c.
static.Visible=false end end function ag._render(am,b,c,d)b=tostring(b)if b==am._lastText then return end am._lastText=b
local e={}for f,g in utf8.codes(b)do table.insert(e,utf8.char(g))end local f=#e for g=0,math.max(f,am.length)-1 do am.
slots[g]=am.slots[g]or{}if g<f then local h=e[f-g]if h:match'%d'then am:_putDigit(g,tonumber(h),d,c)else am:_putStatic(g
,h)end else am:_hide(g)end end am.length=f end function ag.to(am,b,c)am:_render(b,true,c)end function ag.snap(am,b)am:
_render(b,false,true)end function ag.reveal(am,b,c,d)am.transparency=b for e,f in am.slots do if f.static and f.static.
Visible then am.window:_reveal(f.static,{TextTransparency=b},c,d)end if f.reel then for g,h in f.reel.strip:GetChildren(
)do if h:IsA'TextLabel'then am.window:_reveal(h,{TextTransparency=b},c,d)end end end end end return ag end)()end,[61]=
function()local aa,ab,ac=a(61)local ad return(function(...)type OrderedElement={main:GuiObject,descriptor:{main:
GuiObject}?}local function ae(af:OrderedElement,ag:number)af.main.LayoutOrder=ag if af.descriptor then af.descriptor.
main.LayoutOrder=ag+1 end end return ae end)()end,[62]=function()local aa,ab,ac=a(62)local ad return(function(...)local
ae={}local function af(ag)while ag and ag.__type=='Group'do ag=ag.tab end return ag end local function ag(ah)return
string.lower((tostring(ah or''):match'^%s*(.-)%s*$'))end function ae.matches(ah,ai)local aj=af(ah)if not aj or not aj.
window or aj.window.layout.mode~='sidebar'then return false end local ak=ag(if aj.pageTitle then aj.pageTitle.Text else
aj.name)if ak==''then return false end if ai.title and ag(ai.title.Text)==ak then return ai.__type=='Section'or ai.
__type=='Text'end local al,am=ag(ai.name),ag(ai.text)if ai.__type=='Section'then return al==ak elseif ai.__type=='Text'
then return(al==ak and(am==''or am==ak))or(al==''and am==ak)end return false end function ae.collapse(ah,ai)if not ae.
matches(ah,ai)then return false end ai._isTabHeading=true if ai.main then ai.main.Visible=false local aj=ai.main.Size ai
.main.Size=UDim2.new(aj.X.Scale,aj.X.Offset,0,0)ai.main.AutomaticSize=Enum.AutomaticSize.None end return true end return
ae end)()end,[63]=function()local aa,ab,ac=a(63)local ad return(function(...)local ae={}function ae.join(af:string,ag:
string?):string if not ag or ag==''then return af end return af..'/'..ag end local function af(ag:string):string local
ah repeat ah=ag ag=ag:gsub('%.%.','')until ag==ah return ag end function ae.sanitizeFolder(ag:unknown):string local ah=
tostring(ag):gsub('\\','/'):gsub('[:<>"|?*%c]','')ah=af(ah):gsub('/+','/')return(ah:gsub('^/+',''))end function ae.
sanitizeFile(ag:unknown):string local ah=tostring(ag):gsub('[/\\]',''):gsub('[:<>"|?*%c]','')return af(ah)end function
ae.basename(ag:unknown):string return tostring(ag):match'[^/\\]+$'or tostring(ag)end function ae.stripExtension(ag:
unknown,ah:string?):string if ah and ah~=''then local ai=tostring(ag)if ai:sub(-#ah)==ah then return ai:sub(1,-#ah-1)end
return ai end local ai=tostring(ag):match'^(.+)%.%w+$'return ai or tostring(ag)end return ae end)()end,[64]=function()
local aa,ab,ac=a(64)local ad return(function(...)local ae,af,ag={},ac(ab.Parent.persistenceConfig),ac(ab.Parent.
persistenceSettings)ae.getPath=af.getPath ae.save=af.save ae.load=af.load ae.applyTo=af.applyTo ae.list=af.list ae.
delete=af.delete ae.getSettingsPath=ag.getSettingsPath ae.saveSettings=ag.saveSettings ae.loadSettings=ag.loadSettings
return ae end)()end,[65]=function()local aa,ab,ac=a(65)local ad return(function(...)local ae,af,ag,ah,ai,aj,ak=ac(ab.
Parent.variables),ac(ab.Parent.filesystem),ac(ab.Parent.log),ac(ab.Parent.path),ac(ab.Parent.persistencePaths),ac(ab.
Parent.persistenceWrite),{}type PersistedControl={value:unknown,flag:string?,_canBeNil:boolean?,_serialize:((
PersistedControl)->unknown)?,_deserialize:((PersistedControl,unknown)->())?,Set:(PersistedControl,unknown)->()}type
ConfigWindow={controls:{[string]:PersistedControl},configuration:{fileName:string?,customFolder:string?},name:string,
_loading:boolean?,_loadedConfig:{[string]:unknown}?,_loadedConfigPath:string?}function ak.getPath(al:ConfigWindow,am:
unknown?):(string?,string?)return ai.getConfigPath(al,am)end function ak.save(al:ConfigWindow,am:unknown?):boolean local
b,c=ak.getPath(al,am)if not b or not c then ag.warn("Rayfield: configuration name '"..tostring(am)..
"' has no usable characters")return false end if typeof(af.writefile)~='function'then return false end local d:{[string]
:unknown}={}for e,f in al.controls do local g,h=pcall(function()local g=f._serialize if g then return g(f)end return f.
value end)if g then d[e]=h else ag.warn("Rayfield: Failed to serialize flag '"..tostring(e).."' - "..tostring(h))end end
local e=al._loadedConfig if e and al._loadedConfigPath==c then for f,g in e do if al.controls[f]==nil then d[f]=g end
end end local f,g=pcall(ae.httpService.JSONEncode,ae.httpService,d)if not f then ag.warn(
'Rayfield: Failed to encode configuration - '..tostring(g))return false end local h,i=pcall(function()aj.write(b,c,g)end
)if not h then ag.warn('Rayfield: Failed to save configuration - '..tostring(i))return false end if al._loadedConfigPath
==nil or al._loadedConfigPath==c then al._loadedConfig=d al._loadedConfigPath=c end return true end local function al(am
:string):({[string]:unknown}?,string?)if not af.isfile(am)then return nil,nil end local b,c=pcall(af.readfile,am)if not
b or type(c)~='string'then ag.warn'Rayfield: Failed to read configuration file'return nil,nil end local d,e=pcall(ae.
httpService.JSONDecode,ae.httpService,c)if not d or type(e)~='table'then return nil,c end return e::{[string]:unknown},c
end local function am(b:string):string local c=ah.stripExtension(b,'.rfld')local d,e=c..' (Incorrect Format).rfld',2
while e<=100 and af.isfile(d)do d=c..' (Incorrect Format '..e..').rfld'e+=1 end return d end function ak.load(b:
ConfigWindow,c:unknown?):boolean local d,e=ak.getPath(b,c)if not d or not e then ag.warn(
"Rayfield: configuration name '"..tostring(c).."' has no usable characters")return false end if typeof(af.isfile)~=
'function'then return false end local f,g=al(e)if not f and af.isfile(e)then local h,i=al(aj.tempPathFor(e))if h and i
then f=h pcall(aj.write,d,e,i)end end if not f then if g then ag.warn
[[Rayfield: Configuration file has an invalid format, backing up and resetting]]local h=am(e)pcall(function()af.
ensureDir(d)af.writefile(h,g)af.delfile(e)end)end return false end local h,i=f::{[string]:unknown},b._loading b._loading
=true local j,k=pcall(function()for j,k in b.controls do ak.applyTo(k,h[j])end end)b._loading=i if not j then ag.warn(
'Rayfield: Failed to apply configuration - '..tostring(k))end b._loadedConfig=h b._loadedConfigPath=e return true end
function ak.applyTo(b:PersistedControl,c:unknown)if c==nil and not b._canBeNil then return end local d,e=pcall(function(
)local d=b._deserialize if d then d(b,c)else b:Set(c)end end)if not d then ag.warn("Rayfield: Failed to restore flag '"
..tostring(b.flag).."' - "..tostring(e))end end function ak.list(b:ConfigWindow):{string}local c,d:{string}=ak.getPath(b
),{}if not c then return d end local e,f=pcall(af.listfiles,c)if not e or type(f)~='table'then return d end for g,h in f
do local i=ah.basename(h)if i:sub(-5)=='.rfld'then local j=ah.stripExtension(i,'.rfld')if j and j~=''and not j:find
' %(Incorrect Format[^%)]*%)$'then table.insert(d,j)end end end table.sort(d)return d end function ak.delete(b:
ConfigWindow,c:unknown):boolean if type(c)~='string'or c==''then return false end local d,e=ak.getPath(b,c)if not e then
return false end if typeof(af.isfile)~='function'or not af.isfile(e)then return false end pcall(af.delfile,aj.
tempPathFor(e))return(pcall(af.delfile,e))end return ak end)()end,[66]=function()local aa,ab,ac=a(66)local ad return(
function(...)local ae,af,ag=ac(ab.Parent.variables),ac(ab.Parent.path),{}type ConfigWindow={configuration:{fileName:
string?,customFolder:string?},name:string}function ag.getConfigPath(ah:ConfigWindow,ai:unknown?):(string?,string?)local
aj=ae.fileSystemManager:getPath'Configurations'if ah.configuration.customFolder then aj=af.join(aj,af.sanitizeFolder(ah.
configuration.customFolder))end if ai~=nil then local ak=af.sanitizeFile(ai)if ak==''then return nil,nil end return aj,
af.join(aj,ak..'.rfld')end local ak=af.sanitizeFile(ah.configuration.fileName or ah.name)if ak==''then ak=af.
sanitizeFile(ah.name)end if ak==''then ak='Configuration'end return aj,af.join(aj,ak..'.rfld')end function ag.
getSettingsPath():(string,string)local ah=ae.fileSystemManager:getPath'Settings'return ah,af.join(ah,'rayfield.rfld')end
return ag end)()end,[67]=function()local aa,ab,ac=a(67)local ad return(function(...)local ae,af,ag,ah,ai,aj=ac(ab.Parent
.variables),ac(ab.Parent.filesystem),ac(ab.Parent.persistencePaths),ac(ab.Parent.persistenceWrite),ac(ab.Parent.enums),{
}type SettingsWindow={layout:{mode:string},settings:{toggleKeybind:EnumItem,mouseOverride:boolean,keepOnScreen:boolean,
welcomeToast:boolean,haptics:boolean,showProfile:boolean,usageAnalytics:boolean}}type DecodedSettings={toggleKeybind:{[
number]:unknown}?,mouseOverride:unknown?,keepOnScreen:unknown?,welcomeToast:unknown?,haptics:unknown?,showProfile:
unknown?,usageAnalytics:unknown?,sidebarStyle:unknown?}function aj.getSettingsPath():(string,string)return ag.
getSettingsPath()end function aj.saveSettings(ak:SettingsWindow):boolean local al,am=aj.getSettingsPath()local b:{[
string]:unknown}={toggleKeybind={tostring(ak.settings.toggleKeybind.EnumType),ak.settings.toggleKeybind.Value}::{unknown
},mouseOverride=ak.settings.mouseOverride,keepOnScreen=ak.settings.keepOnScreen,welcomeToast=ak.settings.welcomeToast,
haptics=ak.settings.haptics,showProfile=ak.settings.showProfile,usageAnalytics=ak.settings.usageAnalytics,sidebarStyle=
if ak.layout.mode=='sidebar'then'apollo-reference-v1'else nil}local c,d=pcall(ae.httpService.JSONEncode,ae.httpService,b
)if not c then return false end local e=pcall(ah.write,al,am,d)if not e then return false end return true end local 
function ak(al:string):(DecodedSettings?,string?)local am=false pcall(function()am=af.isfile(al)end)if not am then
return nil,nil end local b,c=pcall(af.readfile,al)if not b or type(c)~='string'then return nil,nil end local d,e=pcall(
ae.httpService.JSONDecode,ae.httpService,c)if not d or type(e)~='table'then return nil,c end return e::DecodedSettings,c
end function aj.loadSettings(al:SettingsWindow):boolean local am,b=aj.getSettingsPath()local c=ak(b)if not c then local
d,e=ak(ah.tempPathFor(b))if d and e then c=d pcall(ah.write,am,b,e)end end if not c then return false end if c.
toggleKeybind then pcall(function()local d=tostring(c.toggleKeybind[1]):gsub('^Enum%.','')local e=(Enum::any)[d]if e
then local f=ai.itemFromValue(e,c.toggleKeybind[2])if f then al.settings.toggleKeybind=f end end end)end if type(c.
mouseOverride)=='boolean'then al.settings.mouseOverride=c.mouseOverride end if type(c.keepOnScreen)=='boolean'then al.
settings.keepOnScreen=c.keepOnScreen end if type(c.welcomeToast)=='boolean'then al.settings.welcomeToast=c.welcomeToast
end if type(c.haptics)=='boolean'then al.settings.haptics=c.haptics end if type(c.showProfile)=='boolean'then al.
settings.showProfile=c.showProfile end if al.layout.mode=='sidebar'and c.sidebarStyle~='apollo-reference-v1'then al.
settings.showProfile=false end if type(c.usageAnalytics)=='boolean'then al.settings.usageAnalytics=c.usageAnalytics end
return true end return aj end)()end,[68]=function()local aa,ab,ac=a(68)local ad return(function(...)local ae,af,ag=ac(ab
.Parent.filesystem),{},'.saving'function af.tempPathFor(ah:string):string return ah..ag end function af.write(ah:string,
ai:string,aj:string)local ak=af.tempPathFor(ai)ae.ensureDir(ah)ae.writefile(ak,aj)if ae.readfile(ak)~=aj then error
'parked copy did not write cleanly'end ae.writefile(ai,aj)pcall(ae.delfile,ak)end return af end)()end,[69]=function()
local aa,ab,ac=a(69)local ad return(function(...)local ae=ac(ab.Parent.services)export type RuntimeState={secureMode:
boolean,coreGui:CoreGui,workspace:Workspace,runService:RunService,userInputService:UserInputService,guiService:
GuiService,localPlayer:Player?,tweenService:TweenService,httpService:HttpService,textService:TextService,
replicatedStorage:ReplicatedStorage,localizationService:LocalizationService,guiContainer:Instance}local af={}::
RuntimeState af.secureMode=(function()if typeof(getgenv)~='function'then return false end local ag,ah=pcall(function()
return getgenv().RAYFIELD_SECURE end)return ag and ah==true end)()af.coreGui=ae.getService'CoreGui'::CoreGui af.
workspace=ae.getService'Workspace'::Workspace af.runService=ae.getService'RunService'::RunService af.userInputService=ae
.getService'UserInputService'::UserInputService af.guiService=ae.getService'GuiService'::GuiService af.localPlayer=(ae.
getService'Players'::Players).LocalPlayer af.tweenService=ae.getService'TweenService'::TweenService af.httpService=ae.
getService'HttpService'::HttpService af.textService=ae.getService'TextService'::TextService af.replicatedStorage=ae.
getService'ReplicatedStorage'::ReplicatedStorage af.localizationService=ae.getService'LocalizationService'::
LocalizationService af.guiContainer=(function():Instance if af.runService:IsStudio()then local ag=af.localPlayer if ag
then return ag.PlayerGui end return af.coreGui end if typeof(gethui)=='function'then local ag,ah=pcall(gethui)if ag and
ah then return ah end end return af.coreGui end)()return af end)()end,[70]=function()local aa,ab,ac=a(70)local ad return
(function(...)local ae={}function ae.getService(af)local ag=game:GetService(af)return if cloneref then cloneref(ag)else
ag end return ae end)()end,[71]=function()local aa,ab,ac=a(71)local ad return(function(...)local ae,af,ag=
'https://sia.sirius.menu',1,50 local function ah(ai)local aj=game:GetService(ai)return if cloneref then cloneref(aj)else
aj end local ai,aj,ak,al,am,b=ah'Players',ah'UserInputService',ah'GuiService',ah'HttpService',ah'RunService',ah
'Workspace'local function c(d)return if cloneref and d then cloneref(d)else d end local function d()return c(ai.
LocalPlayer)end local function e(f,g)return f:Connect(function(...)pcall(g,...)end)end local f=(syn and syn.request)or(
fluxus and fluxus.request)or(http and http.request)or http_request or request local function g(h,i)local j=i or
0x811c9dc5 for k=1,#h do j=bit32.bxor(j,string.byte(h,k))j=(j*0x1000193)%0x100000000 end return j end local function h(i
)return string.format('%08x%08x',g(i),g(i,0x50c5d1f))end local function i(j)local k,l,m=g(j),'',
'0123456789abcdefghijklmnopqrstuvwxyz'repeat local n=k%36 l=string.sub(m,n+1,n+1)..l k=(k-n)/36 until k==0 return l end
local j={{'silentaim',{'silent aim','silentaim'}},{'aimbot',{'aimbot','aim bot','aimlock','aim lock','lock on','lockon',
'triggerbot'}},{'esp',{'esp','chams','tracer','highlight','wallhack','box esp','name esp'}},{'killaura',{'kill aura',
'killaura','kill all','auto kill','autokill'}},{'autofarm',{'auto farm','autofarm','farm','auto collect','autocollect',
'auto grind','auto quest','auto level'}},{'autobuy',{'auto buy','autobuy','auto purchase','auto hatch','auto roll',
'auto spin'}},{'autosell',{'auto sell','autosell','sell all'}},{'autoequip',{'auto equip','equip best','autoequip'}},{
'fly',{'fly','flight'}},{'speed',{'speed','walkspeed','walk speed','jump power','jumppower'}},{'noclip',{'noclip',
'no clip'}},{'teleport',{'teleport','tp to',' tp','goto','go to'}},{'godmode',{'god mode','godmode','invincib',
'no damage','infinite health'}},{'infinitejump',{'infinite jump','inf jump','infjump'}},{'dupe',{'dupe','duplicate'}},{
'trade',{'trade','freeze trade'}},{'visual',{'fov','fullbright','full bright','no fog','nofog','xray','x-ray'}},{
'settings',{'setting','config','keybind','save','load','theme','destroy ui','unload','menu'}}}local function k(l)local m
=' '..string.lower(tostring(l or''))..' 'for n,o in j do for p,q in o[2]do if string.find(m,q,1,true)then return o[1]end
end end return'misc'end local function l()local m,n='computer','keyboard'pcall(function()if ak:IsTenFootInterface()then
m,n='console','gamepad'elseif aj.VREnabled then m,n='vr','vr'elseif aj.TouchEnabled and not aj.KeyboardEnabled then
local o=c(b.CurrentCamera).ViewportSize m=if math.min(o.X,o.Y)>=600 then'tablet'else'phone'n='touch'end end)local o,p,q,
r='unknown',0,'unknown',0 pcall(function()local s=c(b.CurrentCamera).ViewportSize local t=math.max(s.X,s.Y)o=if t<900
then's'elseif t<1400 then'm'elseif t<2000 then'l'else'xl'end)pcall(function()p=c(UserSettings():GetService
'UserGameSettings').SavedQualityLevel.Value end)pcall(function()q=string.sub(tostring(d().LocaleId),1,16)end)pcall(
function()local s=os.time()local t,u=os.date('!*t',s),os.date('*t',s)r=math.floor((os.time(u)-os.time(t))/60+0.5)end)
return{m,n,o,p,q,r}end local function m(n)pcall(function()local o={}for p,q in ai:GetPlayers()do table.insert(o,q.Name)
table.insert(o,q.DisplayName)end table.sort(o,function(p,q)return#p>#q end)for p,q in o do if#q>=3 then n=string.gsub(n,
string.gsub(q,'%p','%%%0'),'<player>')end end end)return n end local function n(o,p)local q=string.gsub(tostring(o or'')
,'<[^>]*>','')q=m(q)q=string.gsub(q,'%d+','#')q=string.gsub(q,'%s+',' ')q=string.match(q,'^%s*(.-)%s*$')or''return
string.sub(q,1,p or 60)end local function o(p)local q=m(tostring(p or''))q=string.gsub(q,'%d+','#')q=string.gsub(q,'%s+'
,' ')q=string.sub(q,1,160)local r,s=string.lower(q),'game'if string.find(r,'ban')then s='ban'elseif string.find(r,
'exploit')or string.find(r,'cheat')or string.find(r,'hack')or string.find(r,'detect')or string.find(r,'suspicious')or
string.find(r,'unusual')or string.find(r,'anti')then s='anticheat'elseif string.find(r,'idle')or string.find(r,'afk')or
string.find(r,'inactiv')then s='idle'elseif string.find(r,'shut')or string.find(r,'restart')or string.find(r,'server')or
string.find(r,'update')then s='server'end return q,s,h(r)end local p={}p.__index=p local function q(r)local s={}for t=1,
r do s[t]=string.format('%x',math.random(0,15))end return table.concat(s)end function p.new(r)local s=setmetatable({},p)
s._token=r.token s._lib={tostring(r.lib or'other'),tostring(r.libVersion or'')}s._theme=if r.theme~=nil then string.sub(
tostring(r.theme),1,32)else nil s._tabs={}s._sections={}s._subtitle=if r.subtitle~=nil then r.subtitle else nil s.
_script=r.script or{}s._run=q(16)s._seq=0 s._start=os.clock()s._elements={}s._order={}s._ordered={}s._session={inView=0,
viewSince=os.clock(),minimised=0,reopened=0,closed=false,idle=0}s._lastInput=os.clock()s._lastUsed=nil s._lastUsedAt=0 s
._errors=0 s._events={}s._key={0,0,0,0,0}s._keyAwaySince=nil s._request=r.request or f s._disabled=s._request==nil s.
_config=nil s._detail=false s._fps=0 pcall(function()s._device=l()end)if r.config then s:_apply(r.config)end if not s.
_disabled and not r.manual then task.spawn(function()s:_start_()end)end return s end function p._apply(r,s)if type(s)~=
'table'or s.on==false then r._disabled=true return false end r._config=s r._detail=math.random()<(tonumber(s.detail)or
0.1)return true end function p._start_(r)if not r._config then local s pcall(function()local t=r._request{Url=ae..
'/v1/config?k='..r._token,Method='GET'}s=al:JSONDecode(t.Body)end)if not r:_apply(s)then return end end local s=r.
_config if not r:_inSample()then r:_startBatch()r._disabled=true return end pcall(function()e(aj.InputBegan,function()
local t=os.clock()if t-r._lastInput>60 then r._session.idle+=t-r._lastInput end r._lastInput=t end)e(aj.
WindowFocusReleased,function()r:_viewStop()if r._keyAwaySince==nil and r._key[2]==1 and r._key[5]==0 then r.
_keyAwaySince=os.clock()end end)e(aj.WindowFocused,function()r._session.viewSince=os.clock()if r._keyAwaySince then r.
_key[3]+=os.clock()-r._keyAwaySince r._keyAwaySince=nil end end)end)pcall(function()e(d().OnTeleport,function(t)if t==
Enum.TeleportState.Started then r:_flush(true)end end)end)r:_watchKicks()r:_startBatch()r:_waitFor(tonumber(s.firstBatch
)or 60)while not r._disabled and not r._session.closed do r:_sampleFrames()r:_flush(false)r:_waitFor(tonumber(s.every)or
300)end end function p._inSample(r)local s=tonumber(r._config and r._config.sample)or 1 r._countOnly=math.random()>=s if
r._countOnly then r._detail=false end return not r._countOnly end function p._startBatch(r)if r._config and r._config.
start~=false then r:_flush(false)end end function p._waitFor(r,s)local t=s while t>0 and not r._disabled and not r.
_session.closed do local u=math.min(t,5)task.wait(u)t-=u end end function p._viewStop(r)if r._session.viewSince then r.
_session.inView+=os.clock()-r._session.viewSince r._session.viewSince=nil end end function p._sampleFrames(r)pcall(
function()local s,t=0,0 local u=e(am.RenderStepped,function(u)s+=1 t+=u end)task.wait(5)u:Disconnect()if t>0 then r._fps
=math.floor(s/t+0.5)end end)end function p.section(r,s,t)pcall(function()r._sections[tonumber(s)or 0]=t end)end function
p.describe(r,s,t)pcall(function()local u=r._elements[s]if u and t and t~=''and u.description~=t then u.description=t u.
labelSent=false end end)end function p.element(r,s,t,u)local v,w=pcall(function()local v=tostring(s)..'|'..tostring(t)..
'|'..tostring(u or 0)local w=i(v)if not r._elements[w]then r._elements[w]={type=tostring(s),tab=tonumber(u)or 0,category
=k(t),label=t,labelSent=false,section=r._sections[tonumber(u)or 0],uses=0,onSince=nil,onSeconds=0,value=0,seen=false,
rage=0,presses={}}table.insert(r._order,w)end return w end)return if v then w else nil end function p.used(r,s,t,u)
pcall(function()local v=s and r._elements[s]if not v then return end local w=os.clock()v.uses+=1 v.seen=true if u~=nil
then r:state(s,u)end table.insert(v.presses,w)if#v.presses>3 then table.remove(v.presses,1)end if#v.presses==3 and v.
presses[3]-v.presses[1]<=1 then v.rage+=1 v.presses={}end r._lastUsed,r._lastUsedAt=s,w if r._detail and#r._ordered<ag
then table.insert(r._ordered,{math.floor(w-r._start),s,tostring(t or'use')})end end)end function p.state(r,s,t)pcall(
function()local u=s and r._elements[s]if not u then return end local v=math.clamp(tonumber(t)or 0,0,1)if u.type==
'toggle'then if v>=1 and not u.onSince then u.onSince=os.clock()elseif v<1 and u.onSince then u.onSeconds+=os.clock()-u.
onSince u.onSince=nil end end u.value=v end)end function p.tabName(r,s,t)pcall(function()local u=tonumber(s)if u and not
r._tabs[u]then r._tabs[u]={name=t,sent=false}end end)end function p.tab(r,s)pcall(function()for t,u in r._elements do if
u.tab==s then u.seen=true end end end)end function p.window(r,s)pcall(function()local t=r._session if s=='minimise'then
t.minimised+=1 r:_viewStop()elseif s=='restore'or s=='open'then if s=='restore'then t.reopened+=1 end t.viewSince=t.
viewSince or os.clock()elseif s=='close'then r:_viewStop()t.closed=true task.spawn(function()r:_flush(true)end)end end)
end function p.keyScreen(r,s)pcall(function()local t=r._key if s=='shown'then t[1]=1 elseif s=='copied'then t[2]=1
elseif s=='attempt'then t[4]+=1 elseif s=='accepted'then t[5]=1 end end)end function p.error(r,s)r._errors+=1 end
function p.track(r,s)pcall(function()local t=string.lower(string.sub(tostring(s),1,32))t=string.gsub(t,'[^%w_.-]','_')r.
_events[t]=(r._events[t]or 0)+1 end)end function p.disable(r)r._disabled=true end function p._watchKicks(r)task.spawn(
function()local s=ah'CoreGui'for t=1,7200 do task.wait(1)if r._disabled then return end local u pcall(function()u=s.
RobloxPromptGui.promptOverlay:FindFirstChild'ErrorPrompt'end)if u then local v=''pcall(function()v=u.MessageArea.
ErrorFrame.ErrorMessage.Text end)local w,x,y,z=tonumber(string.match(v,'(%d%d%d+)%)?%s*$'))or tonumber(string.match(v,
'[Cc]ode%s*:?%s*(%d+)'))or 0,o(v)local A={}for B,C in r._elements do if C.onSince then table.insert(A,B)end end r._kick=
{c=w,k=y,h=z,w=x,l=r._lastUsed,a=if r._lastUsed then math.floor(os.clock()-r._lastUsedAt)else 0,n=A,s=math.floor(os.
clock()-r._start)}r:_flush(true)return end end end)end function p._title(r)return m(tostring(r._script.name or''))end
function p._fingerprint(r)local s=table.clone(r._order)table.sort(s)return h(r:_title()..'|'..table.concat(s,','))end
function p._flush(r,s)if r._disabled or not r._config then return end pcall(function()local t,u=os.clock(),r._session
local v,w,x,y=u.inView+(if u.viewSince then t-u.viewSince else 0),t-r._lastInput,{},{}for z,A in r._elements do local B=
A.onSeconds+(if A.onSince then t-A.onSince else 0)if A.uses>0 or A.seen or r._seq==0 or not A.labelSent then table.
insert(x,{z,A.type,A.tab,A.category,A.uses,math.floor(B),A.value,if A.seen then 1 else 0,A.rage})end if s and r._detail
then table.insert(y,{z,A.value})end A.uses,A.rage,A.onSeconds=0,0,0 if A.onSince then A.onSince=t end end local z,A,B={}
,{},{}for C,D in r._elements do if not D.labelSent and#z<300 then D.labelSent=true table.insert(z,{C,n(D.label)})if D.
section or D.description then table.insert(B,{C,if D.section then n(D.section)else'',if D.description then n(D.
description,140)else''})end end end for C,D in r._tabs do if not D.sent then D.sent=true table.insert(A,{C,n(D.name)})
end end local C={}for D,E in r._events do table.insert(C,{D,E})end r._events={}local D={game.PlaceId,game.GameId,0}
pcall(function()D[3]=game.PlaceVersion end)local E=0 pcall(function()E=d().UserId end)local F,G='unknown',''pcall(
function()local H,I=identifyexecutor()F,G=tostring(H or'unknown'),tostring(I or'')end)local H={v=af,k=r._token,s=r._run,
q=r._seq,u=if E>0 then E else nil,g=D,x={F,G},l=r._lib,c={i=r._script.id,t=r._script.token,f=r:_fingerprint(),n=r:
_title()},d=r._device,f=if r._detail then 1 else 0,co=if r._countOnly then 1 else nil,e={math.floor(t-r._start),math.
floor(v),u.minimised,u.reopened,if u.closed then 1 else 0,math.floor(u.idle+(if w>60 then w else 0)),if w>7200 then 1
else 0},t=x,o=if r._detail then r._ordered else nil,z=if#y>0 then y else nil,kk=r._kick,ks=if r._key[1]==1 then r._key
else nil,h={r._errors,r._fps or 0},ev=if#C>0 then C else nil,lb=if#z>0 then z else nil,tn=if#A>0 then A else nil,th=if r
._seq==0 then r._theme else nil,sb=if r._seq==0 and r._subtitle then n(r._subtitle)else nil,ex=if#B>0 then B else nil}r.
_seq+=1 r._ordered={}r._errors=0 r._kick=nil local I=al:JSONEncode(H)task.spawn(function()pcall(function()local J=r.
_request{Url=ae..'/v1/batch',Method='POST',Headers={['Content-Type']='application/json'},Body=I}if J and J.StatusCode==
403 then r._disabled=true end end)end)end)end p._kickTemplate=o p._categoryOf=k return p end)()end,[72]=function()local
aa,ab,ac=a(72)local ad return(function(...)local ae=ac(ab.Parent.variables)local af,ag,ah:{[string]:number},ai,aj=ae.
textService,{},{},0,1024 local function ak(al:GetTextBoundsParams):unknown local am,b=pcall(function()return af:
GetTextBoundsAsync(al)end)return if am then b else nil end local function al(am:unknown,b:'X'|'Y'):number?if typeof(am)
=='Vector2'then return if b=='X'then am.X else am.Y end if type(am)=='table'and type((am::any)[b])=='number'then return(
am::any)[b]end return nil end function ag.textWidth(am:Font,b:number,c:any):number c=tostring(c)local d=tostring(am.
Family)..'|'..tostring(am.Weight)..'|'..tostring(am.Style)..'|'..tostring(b)..'|'..c local e=ah[d]if e then return e end
local f=Instance.new'GetTextBoundsParams'f.Text=c f.Font=am f.Size=b f.Width=math.huge local g=al(ak(f),'X')if not g
then local h=utf8.len(c)or#c return math.ceil(b*0.55*h)end local h=math.ceil(g)if ai>=aj then ah={}ai=0 end ah[d]=h ai+=
1 return h end function ag.textHeight(am:Font,b:number,c:any,d:number):number local e=Instance.new'GetTextBoundsParams'e
.Text=tostring(c)e.Font=am e.Size=b e.Width=d local f=al(ak(e),'Y')return if f then math.ceil(f)else b end return ag end
)()end,[73]=function()local aa,ab,ac=a(73)local ad return(function(...)local ae,af,ag,ah,ai,aj=ac(ab.Parent.runtime),ac(
ab.Parent.constants),ac(ab.Parent.log),ac(ab.Parent.filesystemManager),ac(ab.Parent.assetResolver),ac(ab.Parent.
fontManager)type RuntimeState=ae.RuntimeState type FileSystemManager=ah.FileSystemManager type AssetResolver=ai.
AssetResolver type FontManager=aj.FontManager export type VariablesState=RuntimeState&{fallbackFont:Font,
fileSystemManager:FileSystemManager,assetResolver:AssetResolver,fontManager:FontManager,setFallbackFont:(font:Enum.Font|
Font)->(),brandFont:(weight:Enum.FontWeight?)->Font}local ak=table.clone(ae)::VariablesState ag.setSecureModeSource(
function()return ak.secureMode end)ak.fallbackFont=Font.fromEnum(Enum.Font.BuilderSans)ak.fileSystemManager=ah.new()ak.
assetResolver=ai.new(true,ai.Enum.AssetDownloadUrl.RoProxyDownloadUrl)::AssetResolver ak.fontManager=aj.new(ak.
fileSystemManager:getAssetsFolder'fonts',false,true,ai.Enum.AssetDownloadUrl.RoProxyDownloadUrl,{saveToDisk=true,
skipCache=false,fallbackFont=ak.fallbackFont})::FontManager function ak.setFallbackFont(al:Enum.Font|Font)if typeof(al)
=='EnumItem'then al=Font.fromEnum(al)end if typeof(al)=='Font'then ak.fallbackFont=al ak.fontManager.defaultOptions.
fallbackFont=al end end function ak.brandFont(al:Enum.FontWeight?):Font if ak.secureMode then return Font.new(ak.
fallbackFont.Family,al)end return Font.new(af.fontAsset,al)end return ak end)()end,[74]=function()local aa,ab,ac=a(74)
local ad return(function(...)local ae,af=ac(ab.Parent.layouts),{}export type Profile={defaultSize:Vector2,minSize:
Vector2,maxOccupancyX:number,maxOccupancyY:number?,marginFloorX:number,marginFloorY:number,topbarClearance:number?,
maxAspectRatio:number,minAspectRatio:number?,widthCompensation:number?,chromeHeight:number}local ag,ah=200,{top={
defaultSize=Vector2.new(475,500),minSize=Vector2.new(300,285),maxOccupancyX=0.86,topbarClearance=36,marginFloorX=24,
marginFloorY=28,maxAspectRatio=2.3,widthCompensation=130,chromeHeight=ae.top.chromeHeight}::Profile,sidebar={defaultSize
=Vector2.new(620,480),minSize=Vector2.new(560,350),maxOccupancyX=0.92,maxOccupancyY=0.8,marginFloorX=24,marginFloorY=28,
maxAspectRatio=2.6,minAspectRatio=1.2,chromeHeight=ae.sidebar.chromeHeight}::Profile}function af.profile(ai:ae.Mode?):
Profile if ai=='sidebar'then return ah.sidebar end return ah.top end function af.pageHeight(ai:number?,aj:ae.Mode?):
number local ak=af.profile(aj)local al=if ai and ai>0 then ai else ak.minSize.Y return math.max(al-ak.chromeHeight,0)end
local function ai(aj:Profile,ak:number):number local al=ak-aj.marginFloorY if aj.topbarClearance then al=math.min(al,ak-
aj.topbarClearance*2)end if aj.maxOccupancyY then al=math.min(al,ak*aj.maxOccupancyY)end return al end local function aj
(ak:number,al:number,am:number):number return math.clamp((al-ak)/(al-am),0,1)end local function ak(al:Profile,am:number,
b:number):UDim2 local c=math.floor(math.min(math.clamp(b,al.minSize.Y,al.defaultSize.Y),b))local d=aj(c,al.defaultSize.Y
,al.minSize.Y)local e=math.max(al.defaultSize.X+(al.widthCompensation::number)*d,al.minSize.X)return UDim2.fromOffset(
math.floor(math.min(e,am,c*al.maxAspectRatio)),c)end local function al(am:Profile,b:number,c:number):UDim2 local d,e=
math.min(math.clamp(b,am.minSize.X,am.defaultSize.X),b),math.min(math.clamp(c,am.minSize.Y,am.defaultSize.Y),c)e=math.
floor(math.min(e,d/(am.minAspectRatio::number)))d=math.floor(math.min(d,e*am.maxAspectRatio))return UDim2.fromOffset(d,e
)end function af.fit(am:Vector2?,b:ae.Mode?,c:Vector2?):UDim2 local d=af.profile(b)if c and c.X>0 and c.Y>0 then d=table
.clone(d)d.defaultSize=c d.minSize=Vector2.new(math.min(d.minSize.X,c.X),math.min(d.minSize.Y,c.Y))if d.minAspectRatio
then d.minAspectRatio=math.min(d.minAspectRatio,c.X/c.Y)end end if not am or am.X<ag or am.Y<ag then return UDim2.
fromOffset(d.defaultSize.X,d.defaultSize.Y)end local e,f=math.min(am.X*d.maxOccupancyX,am.X-d.marginFloorX),ai(d,am.Y)if
d.minAspectRatio then return al(d,e,f)end return ak(d,e,f)end return af end)()end},{{1,2,{'Rayfield'},{{2,2,{'apollo'}},
{40,1,{'utility'},{{56,2,{'lockable'}},{48,2,{'flagNames'}},{63,2,{'path'}},{73,2,{'variables'}},{57,2,{'log'}},{66,2,{
'persistencePaths'}},{61,2,{'ordering'}},{53,2,{'imageCache'}},{51,2,{'heartbeat'}},{50,2,{'functions'}},{58,2,{
'moveable'}},{68,2,{'persistenceWrite'}},{41,2,{'HapticEngine'}},{71,2,{'sia'}},{44,2,{'constants'}},{46,2,{'filesystem'
}},{47,2,{'filesystemManager'}},{59,2,{'network'}},{74,2,{'windowSizing'}},{72,2,{'textMetrics'}},{43,2,{'colors'}},{70,
2,{'services'}},{49,2,{'fontManager'}},{65,2,{'persistenceConfig'}},{60,2,{'odometer'}},{69,2,{'runtime'}},{67,2,{
'persistenceSettings'}},{55,2,{'locale'}},{42,2,{'assetResolver'}},{64,2,{'persistence'}},{45,2,{'enums'}},{54,2,{
'layouts'}},{52,2,{'image'}},{62,2,{'pageHeading'}}}},{32,1,{'themes'},{{36,2,{'ember'}},{34,2,{'cobalt'}},{38,2,{'rose'
}},{35,2,{'default'}},{37,2,{'frost'}},{33,2,{'amethyst'}}}},{3,1,{'components'},{{13,2,{'group'}},{23,2,{'stat'}},{19,2
,{'search'}},{6,2,{'chrome'}},{21,2,{'sidebar'}},{11,2,{'drag'}},{20,2,{'section'}},{14,2,{'input'}},{16,2,{
'notification'}},{30,2,{'toggle'}},{31,2,{'window'}},{24,2,{'tab'}},{29,2,{'toast'}},{28,2,{'text'}},{5,2,{'button'}},{
22,2,{'slider'}},{12,2,{'dropdown'}},{26,2,{'tabSelector'}},{10,2,{'divider'}},{18,2,{'progress'}},{9,2,{'descriptor'}},
{17,2,{'popup'}},{7,2,{'colorpicker'}},{8,2,{'console'}},{27,2,{'tag'}},{4,2,{'action'}},{15,2,{'keybind'}},{25,2,{
'tabSection'}}}},{39,2,{'types'}}}}},'0.4.2','Rayfield',string,task,setmetatable,error,next,table,unpack,coroutine,
script,type,require,pcall,tostring,tonumber,_VERSION local i,j,k,l,m,n,o=aj.insert,aj.remove,aj.freeze or function(i)
return i end,al.wrap,ae.sub,ae.match,ae.gmatch if g and m(g,1,4)=='Lune'then local p,q=d(c,'@lune/task')if p and q then
af=q end end local p=af and af.defer local q,r,s,t,u,v,w,x,y=p or function(q,...)l(q)(...)end,{[1]='Folder',[2]=
'ModuleScript',[3]='Script',[4]='LocalScript',[5]='StringValue'},{},{},{},{},{},{},{}local z,A={GetFullName={{},function
(z)local A,B=z.Name,z.Parent while B do A=B.Name..'.'..A B=B.Parent end return A end},GetChildren={{},function(z)local A
={}for B in ai,y[z]do i(A,B)end return A end},GetDescendants={{},function(z)local A={}for B in ai,y[z]do i(A,B)for C,D
in ai,B:GetDescendants()do i(A,D)end end return A end},FindFirstChild={{'string','boolean?'},function(z,A,B)local C=y[z]
for D in ai,C do if D.Name==A then return D end end if B then for D in ai,C do return D:FindFirstChild(A,true)end end
end},FindFirstAncestor={{'string'},function(z,A)local B=z.Parent while B do if B.Name==A then return B end B=B.Parent
end end},WaitForChild={{'string','number?'},function(z,A)return z:FindFirstChild(A)end}},{}for B,C in ai,z do local D,E,
F=C[1],C[2],{}for G,H in ai,D do local I,J=n(H,'^([^%?]+)(%??)')F[G]={I,J}end A[B]=function(G,...)if not y[G]then ah(
"Expected ':' not '.' calling member function "..B,2)end local H={...}for I,J in ai,F do local K=H[I]local L,M,N=b(K),J[
1],J[2]if K==nil and not N then ah('Argument '..K..' missing or nil',3)end if M~='any'and L~=M and not(L=='nil'and N)
then ah('Argument '..I..' expects type "'..M..'", got "'..L..'"',2)end end return E(G,...)end end local function B(C,D,E
)local F,G=(ag({},{__mode='k'}))local function H(I)ah(I..' is not a valid (virtual) member of '..C..' "'..D..'"',3)end
local function I(J)ah('Unable to assign (virtual) property '..J..'. Property is read only',3)end local J,K={},{}K.
__metatable=false K.__index=function(L,M)if M=='ClassName'then return C elseif M=='Name'then return D elseif M=='Parent'
then return E elseif C=='StringValue'and M=='Value'then return G else local N=A[M]if N then return N end end for N in ai
,F do if N.Name==M then return N end end H(M)end K.__newindex=function(L,M,N)if M=='ClassName'then I(M)elseif M=='Name'
then D=N elseif M=='Parent'then if N==J then return end if E~=nil then y[E][J]=nil end E=N if N~=nil then y[N][J]=true
end elseif C=='StringValue'and M=='Value'then G=N else H(M)end end K.__tostring=function()return D end ag(J,K)y[J]=F if
E~=nil then y[E][J]=true end return J end local function C(D,E)local F,G,H,I=D[1],D[2],D[3],D[4]local J=r[G]local K=H
and j(H,1)or J local L=B(J,K,E)s[F]=L if H then for M,N in ai,H do L[M]=N end end if I then for M,N in ai,I do C(N,L)end
end return L end local D=B('Folder','['..ad..']')for E,F in ai,ab do C(F,D)end for E,F in ai,aa do local G=s[E]t[G]=F u[
G]=E local H=G.ClassName if H=='LocalScript'or H=='Script'then i(w,G)end end local function E(F)local G,H=F.ClassName,v[
F]if H and G=='ModuleScript'then return ak(H)end local I=t[F]local function J(K)K=e(K)local L,M,N=F:GetFullName(),n(K,
'[^:]+:(%d+): (.+)')if not M or not h then return L..':*: '..(N or K)end M=f(M)local O=u[F]local P=h[O]local Q=M-P+1 if
Q<0 then Q='?'end return L..':'..Q..': '..N end if G=='LocalScript'or G=='Script'then local K,L=d(I)if not K then ah(J(L
),0)end else local K={d(I)}local L=j(K,1)if not L then local M=j(K,1)ah(J(M),0)end v[F]=K return ak(K)end end function a
(F)local G=s[F]local function H(I,...)local J={d(I,...)}local K=j(J,1)if not K then ah(J[1],3)end return ak(J)end local
I=k(ag({},{__index=x,__newindex=function(I,J,K)x[J]=K end,__len=function()return#x end,__iter=function()return ai,x end}
))local J,K=k{version=ac,envname=ad,shared=I,script=am,require=c},G local function L(M,...)local N,O,P=b(M),
'Attempted to call require with a non-ModuleScript','Attempted to call require with self'if N=='table'and y[M]then if M.
ClassName~='ModuleScript'then ah(O,2)elseif M==G then ah(P,2)end return E(M)elseif N=='string'and m(M,1,1)~='@'then if#M
==0 then ah('Attempted to call require with empty string',2)end local Q=G if m(M,1,1)=='/'then Q=D elseif m(M,1,2)=='./'
then M=m(M,3)end local R for S in o(M,'([^/]*)/?')do local T=S if S=='..'then T='Parent'end if T~=''then local U=Q:
FindFirstChild(T)if not U then local V=Q.Parent if V then U=V:FindFirstChild(T)end end if U then Q=U elseif S~=R and S~=
'init'and S~='init.server'and S~='init.client'then ah('Virtual script path "'..M..'" not found',2)end end R=S end if Q.
ClassName~='ModuleScript'then ah(O,2)elseif Q==G then ah(P,2)end return E(Q)end return H(c,M,...)end return J,K,L end
for F,G in ai,w do q(E,G)end return E(D:GetChildren()[1])
