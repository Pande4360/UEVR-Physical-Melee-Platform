require(".\\Subsystems\\MeleePower")
local controllers = require('libs/controllers')
--require(".\\Config\\CONFIG")
require(".\\Subsystems\\GlobalData")
require(".\\Subsystems\\HelperFunctions")
require(".\\Subsystems\\GlobalDataCustom")

local LastMesh=nil

--local GameplayCue_C= find_required_object("GameplayCueNotify_HitImpact /Script/GameplayAbilities.Default__GameplayCueNotify_HitImpact")

local function GetCollisionObjects(dpawn, CurrentWeaponM)
	local CurrentWeapon =CurrentWeaponM	-- GetCurrentWeaponMesh(dpawn)
	local Collision = nil
		if CurrentWeapon~= nil then
			Collision = CurrentWeapon.WeaponBuffVFXEmitter
		end
	return Collision
end

	

local LastMeshPos = Vector3d.new(0,0,0)
local function GetWeaponSpeed(dDelta,dpawn)
	local CurrentPos = GetCurrentWeaponMesh(dpawn):K2_GetComponentLocation()
	local VecDiff = kismet_math_library:Subtract_VectorVector(CurrentPos,LastMeshPos)
	local VecSize = kismet_math_library:VSize(VecDiff)
	local CurrentSpeed = VecSize/dDelta
	LastMeshPos = CurrentPos
	return CurrentSpeed
end	

local function GetForce(dDelta,dpawn)
	local WpnWeight = GetStats(dpawn).WpnWt
	local Speed = GetWeaponSpeed(dDelta,dpawn)
	local Force = 0.5*WpnWeight*Speed^2
	if DebugForce then
	--	print(Force)
	end
	return Force
	
end

--local SendAttack=false
--local SendBlock=false
--local isBlocking=false
--local isAttacking=false
--local ACount=0
local BCount=0
local wasPlayed=false
local test=false
local TestDelta=0
local IgnArTargets= {}
local IgnArEnv    = {}
local IgnArFinal  = {}
local IgnBlock = {}
local HitResult = StructObject.new(hitresult_c)
local HitResult2 = StructObject.new(hitresult_c)
local Vector_C = find_required_object("ScriptStruct /Script/CoreUObject.Vector")
VecNew= StructObject.new(Vector_C)


--local TestStick= find_required_object("BP_WPN_FOE_SP_CorruptedPilgrimStick_C /Game/World/LVL_World.LVL_World.PersistentLevel.BP_WPN_FOE_SP_CorruptedPilgrimStick_C_2147276238")
--TestStick.RootComponent:SetCollisionEnabled(1)
--TestStick.RootComponent:SetCollisionObjectType(28)


Attack=false
Block =false

--local CurrWpnM = GetCurrentWeaponMesh(pawn)

function GenerateCollisionLogic(pawn)
	local WpnM = GetCurrentWeaponMesh(pawn)
	if WpnM~=nil and pawn~=nil and AffectedMesh~=nil then
		--print("GeneratingCollLogic")
		CurrentCollision = nil
		local Comps2 = {}
			Comps2 = WpnM:get_outer():K2_GetComponentsByClass(VHitBoxClass)
			if Comps2~=nil and  #Comps2 > 0 then
				for i, comp in ipairs(Comps2) do
					if string.find(comp:get_full_name(), "BoxComponent" ) then
						CurrentCollision = comp
						CurrentCollision:SetHiddenInGame(false)
						--if CurrentCollision.AttachParent == pawn.CapsuleComponent then
						CurrentCollision:K2_AttachToComponent(AffectedMesh,"",0,0,2,true)
						--end
						print(comp:get_full_name())
					end
				end			
			else 				
				CurrentCollision= api:add_component_by_class(WpnM:get_outer(),VHitBoxClass)
				CurrentCollision:K2_AttachToComponent(AffectedMesh,"",0,0,2,true)
				--K2_SetWorldLocation(AffectedMesh:K2_GetComponentLocation(),false,HItRes,true)--
			
			print("not found, Creating...")
			end
	
		local CurrWpnBoundsExtnd = nil
		if WpnM.StaticMesh then
			CurrWpnBoundsExtnd = WpnM.StaticMesh.ExtendedBounds.BoxExtent--:GetBounds()
		elseif WpnM.SkeletalMesh then
			CurrWpnBoundsExtnd = WpnM.SkeletalMesh.ExtendedBounds.BoxExtent
		end
		if CurrentCollision ~=nil then
			CurrentCollision.bAbsoluteScale=true
			CurrentCollision.RelativeScale3D.X = CurrWpnBoundsExtnd.X/50
			CurrentCollision.RelativeScale3D.Y = CurrWpnBoundsExtnd.Y/50*0.9
			CurrentCollision.RelativeScale3D.Z = CurrWpnBoundsExtnd.Z/50--* 1.1
			CurrentCollision.RelativeLocation.X = 0--CurrWpnBoundsExtnd.X  
			CurrentCollision.RelativeLocation.Y = 0--CurrWpnBoundsExtnd.Y  
			CurrentCollision.RelativeLocation.Z = CurrWpnBoundsExtnd.Z /2
			CurrentCollision.RelativeRotation.Pitch= 0
			--CurrentCollision.RelativeRotation.Roll= 90
			--CurrentCollision:SetCollisionEnabled(1)
			CurrentCollision:SetCollisionEnabled(1)
			--CurrentCollision:SetCollisionProfileName("OverlapAll")
			CurrentCollision:SetCollisionObjectType(0)
			CurrentCollision:SetCollisionResponseToChannel(28,1)
			CurrentCollision:SetCollisionResponseToChannel(4,0)
			CurrentCollision:SetCollisionResponseToChannel(2,0)
			CurrentCollision:SetHiddenInGame(false)
			CurrentCollision:SetGenerateOverlapEvents(true)
		end
	end
end


function AttackLogic(pawn,delta)
	if CurrentCollision~=nil and CurrWpnM~=nil then
		
		local ForcekN = GetForce(delta,pawn)/1000
		print(ForcekN)
			if ForcekN and ForcekN> 500 then
		
				local CollAray = {}
				CurrentCollision:GetOverlappingComponents(CollAray)
				Attack=false
				Block =false
				if #CollAray > 0 then
					
					for i, comp in ipairs(CollAray) do
						local Name = comp:get_full_name()
						--print(Name)
						if string.find(Name, "AI") or string.find(Name, "Destructible")  then--not (string.find(comp:get_full_name(), "Player") or 
							--comp:GetOwner() == CurrWpnM:get_outer()) then
							print(comp:GetOwner():get_full_name())
							local Primary = comp
							print(comp:get_full_name())
							
							Attack=true
							print("Attack")
						end
						if string.find(Name, "BoxComponent") then
							Block=true
							print("blocked")
						end
					end
				end
			end
			--if Attack then
			--	--if GetWeaponSpeed(delta,pawn) > 10 then
			--			pawn:SetRootMotionEnabled(false)
			--			--pawn.Mesh.GlobalAnimRateScale = 1
			--			SendAttack=true
			--	--end
			--else
			--	if Block then
			--		SendBlock = true
			--	end
			--	--pawn.Mesh.GlobalAnimRateScale = 1
			--end
			--else
			--	if CurrWpnM~=nil and AffectedMesh~=nil then
			--		CurrentCollision= api:add_component_by_class(pawn,VHitBoxClass)
			--		
			--		CurrentCollision:K2_AttachToComponent(AffectedMesh,"",0,0,2,true)
			--	end--K2_SetWorldLocation(AffectedMesh:K2_GetComponentLocation(),false,HItRes,true)--
			--end
				--local Montage2 =pawn.Mesh.AnimScriptInstance:GetCurrentActiveMontage()
				--	if Montage2~=nil then
				--			ACount=ACount+delta
				--			print(Montage2:get_full_name())
				--	end
			
			
			
			local SourceComp = AffectedMesh
			--print(SourceComp)
			if SourceComp~=nil then
				--Attack=false
				--Block = false
				local SourceLoc = SourceComp:K2_GetComponentLocation()
				--local HitResult = {}
				local SourceRot = SourceComp:K2_GetComponentRotation()
				local CurrWpnBoundsExtnd = nil
					if CurrWpnM.StaticMesh then
						CurrWpnBoundsExtnd = CurrWpnM.StaticMesh.ExtendedBounds.BoxExtent--:GetBounds()
					elseif CurrWpnM.SkeletalMesh then
						CurrWpnBoundsExtnd = CurrWpnM.SkeletalMesh.ExtendedBounds.BoxExtent
					end
				
				--	CurrentCollision.RelativeLocation.X = CurrWpnBoundsExtnd.X  * 1.1
				--	CurrentCollision.RelativeLocation.Y = CurrWpnBoundsExtnd.Y  * 1.
				local WpnX = CurrWpnBoundsExtnd.X/32* 1.1 *5
				local WpnY = CurrWpnBoundsExtnd.Y/64* 1.7 *5
				local WpnZ = CurrWpnBoundsExtnd.Z/64* 1.1 *5
				local FinalLoc  = kismet_math_library:Add_VectorVector(SourceLoc,SourceComp:GetForwardVector()*500)
				local HalfSize  = Vector3d.new(200,220,200)--WpnX/2,WpnY/2,WpnZ/2)
				IgnArFinal= {}
				if #IgnArTargets> 0 then
					for i = 1 , #IgnArTargets, 1 do
						table.insert(IgnArFinal, IgnArTargets[i])
					end
				end
				if #IgnArEnv>0 then
					for i= 1, #IgnArEnv, 1 do
						table.insert(IgnArFinal, IgnArEnv[i])
					end
				end
				--local test22 = {}
					
				
				kismet_system_library:BoxTraceSingle( world, SourceLoc, FinalLoc, HalfSize,SourceRot,28,false, IgnArFinal, 0, HitResult, false,{},{},1)
				--kismet_system_library:BoxTraceSingle( world, SourceLoc, FinalLoc, HalfSize,SourceRot,28,false, IgnBlock, 0, HitResult2, false,{},{},1)
				--print(HitResult.Distance)
				--local VecNew = {}
				local bBlockhit=false
				local bInitialOverlap=false
				local FloatTime=0
				local location = 	VecNew
				local Distance =0
				local ImpactPoint = VecNew
				local Normal = 		VecNew
				local ImpNormal = 	VecNew
				local PhysMat={}
				local Actor={}
				local Component ={}
				local Name={}--"test"
				local Name2 = {}
				local HitItem=1
				local ElementIndex=1
				local FaceIndex=1
				local TraceStart= VecNew
				local TraceEnd=   VecNew	
				
				
				Statics:BreakHitResult(HitResult,bBlockhit,bInitialOverlap,FloatTime,Distance,location,ImpactPoint,Normal,ImpNormal,PhysMat,Actor,Component,Name,Name2,HitItem,ElementIndex,FaceIndex,TraceStart,TraceEnd)
				
				--print(Component.result)
				if Component.result~=nil  then
				local CompName = Component.result:get_full_name()
				--print(Component.result:get_full_name())
				--print(Name.result)
					if string.find(Actor.result:get_full_name(),"Enemy") or string.find(Actor.result:get_full_name(), "Destructible")  then
						--print(Component.result:get_full_name())
						local SimilarFound = false
						for i, comp in ipairs(IgnArTargets) do 
							if comp == Actor.result then
								SimilarFound=true
							break
							end
						end
						if not SimilarFound then
							--print(Component.result:get_full_name())
							table.insert(IgnArTargets,Actor.result)
							if  string.find(Actor.result:get_full_name(),"Coward") then
								local ActorHitBoxComp =  Actor.result:K2_GetComponentsByClass(VHitBoxClass)
								if ActorHitBoxComp~=nil then
									local Hit  = ActorHitBoxComp[1]
									Hit:SetCollisionProfileName("OverlapAll")
									Hit:SetCollisionObjectType(28)
									Hit:SetGenerateOverlapEvents(true)
									Hit.bHiddenInGame=false
									Hit:K2_AttachToComponent(Actor.result.Mesh,"weapon_jnt",0,0,0,false)
								else
									local Hit = api:add_component_by_class(Actor.result,VHitBoxClass)
									Hit:SetCollisionProfileName("OverlapAll")
									Hit:SetCollisionObjectType(28)
									Hit:SetGenerateOverlapEvents(true)
									Hit.bHiddenInGame=false					
									Hit:K2_AttachToComponent(Actor.result.Mesh,"weapon_jnt",0,0,0,false)
								end				
								
							else 
								local ChildArray = Actor.result.Children
								if ChildArray then
									for i ,comp in ipairs(ChildArray) do
										if string.find( comp:get_full_name(), "WPN") then
																	
											local HitboxComp = comp:K2_GetComponentsByClass(VHitBoxClass)
											if HitboxComp~=nil then
												local Hit  = HitboxComp[1]
												Hit:SetCollisionProfileName("OverlapAll")
												Hit:SetCollisionObjectType(28)
												Hit:SetGenerateOverlapEvents(true)
												Hit.bHiddenInGame=false
												break
											else
												local Hit = api:add_component_by_class(comp,VHitBoxClass)
												Hit:SetCollisionProfileName("OverlapAll")
												Hit:SetCollisionObjectType(28)
												Hit:SetGenerateOverlapEvents(true)
												Hit.bHiddenInGame=false
												break
												
											end
										end
									end
								end
						
							end
						end	
							
							--Attack=true
						
					--elseif string.find(Component.result:get_full_name(),"BoxComponent") or string.find(Actor.result:get_full_name(),"WPN") then
					--	Block=true
					--	print("Blockingtrue")
					--
					--
					--	local SimilarFound = false
					--	for i, comp in ipairs(IgnArEnv) do 
					--		if comp == Actor.result then
					--			SimilarFound=true
					--		break
					--		end
					--	end
					--	if not SimilarFound then
					--		--print(Component.result:get_full_name())
					--		table.insert(IgnArEnv,Actor.result)
					--	end
					else
						local SimilarFound = false
						for i, comp in ipairs(IgnArEnv) do 
							if comp == Actor.result then
								SimilarFound=true
							break
							end
						end
						if not SimilarFound then
							--print(Component.result:get_full_name())
							table.insert(IgnArEnv,Actor.result)
						end
					end
				
				end
				--Statics:BreakHitResult(HitResult2,bBlockhit,bInitialOverlap,FloatTime,Distance,location,ImpactPoint,Normal,ImpNormal,PhysMat,Actor,Component,Name,Name2,HitItem,ElementIndex,FaceIndex,TraceStart,TraceEnd)
				--
				----print(Component.result)
				--if Component.result~=nil  then
				--	
				--	if  string.find(Component.result:get_full_name(),"BoxComponent") or string.find(Actor.result:get_full_name(),"WPN") then
				--	print(Component.result:get_full_name())
				--		Block=true
				--		local SimilarFound = false
				--		for i, comp in ipairs(IgnBlock) do 
				--			if comp == Actor.result then
				--				SimilarFound=true
				--			break
				--			end
				--		end
				--		if not SimilarFound then
				--			--print(Component.result:get_full_name())
				--			table.insert(IgnBlock,Actor.result)
				--			Block=true
				--		end
				--	end
				--end
				
				
				if Block then
						SendBlock = true
						print("Block")
				end
				if Attack and ACount >1 then
					--if GetWeaponSpeed(delta,pawn) > 10 then
--					pawn:SetRootMotionEnabled(false)
							--pawn.Mesh.GlobalAnimRateScale = 1
							SendAttack=true
					--end
				end
					
				
				
			
			--pawn:StartBlocking(1,4)
				if isBlocking then 
					BCount = BCount+delta
					
					if BCount> 3 then
						BCount = 0 
						isBlocking=false
						
					end
				end
				
				
				
				
				
				if isAttacking or test then 
				
--					pawn:SetRootMotionEnabled(false)
					local Montage1 =pawn.Mesh.AnimScriptInstance:GetCurrentActiveMontage()
					if Montage1~=nil and string.find(Montage1:get_full_name(), "Attack") then
						ACount=ACount+delta
						print(Montage1:get_full_name())
						if not wasPlayed then
							pawn.Mesh.AnimScriptInstance:Montage_JumpToSection("Hit",Montage1)--Montage_Play(Montage1,3,1,0.69, true)
							
							pawn.Mesh.GlobalAnimRateScale = 1
							wasPlayed=true
						--else
						end
						
					end
					if wasPlayed  then
						local CurrentSection = pawn.Mesh.AnimScriptInstance:Montage_GetCurrentSection(Montage1)
						if CurrentSection:to_string() ~= "Hit" then
							--print("Stopped at ".. CurrentSection:to_string())
							wasPlayed=false
							--isAttacking=false
							pawn.Mesh.AnimScriptInstance:Montage_Stop(0,Montage1)
							isAttacking= false
							pawn.Mesh.GlobalAnimRateScale = 1
						end
					end
					
					--ACount=ACount+delta
					--if ACount> 1 then
					--	isAttacking=false
					--	ACount=0
					--	IgnArTargets={}
					--	--IgnArEnv={}
					--end
					
					
				end
				--print(#IgnArTargets)
				--AttackRegCount =AttackRegCount +delta
				ACount=ACount+delta
				if ACount> 1 then
					isAttacking=false
					ACount=0
					IgnArTargets={}
					--IgnArEnv={}
				end
				
			end
				
				
			
		--TestDelta=TestDelta+delta
	end

end
--uevr.sdk.callbacks.on_pre_engine_tick(
--	function(engine, delta)
--	
--local pawn = api:get_local_pawn(0)
--
--if pawn~=nil then
--	--if test then
--	--	pawn:SetRootMotionEnabled(false)
--	--else pawn:SetRootMotionEnabled(true)
--	--
--	--end
--		--local Montage2 = find_required_object("AnimMontage /Game/Characters/PlayerMale/PlayerWeapons_Animations/UltraGreatSword/1H/Montages/AS_US1H_LightAttack01_2_Montage.AS_US1H_LightAttack01_2_Montage")
--		--Game/Characters/PlayerMale/PlayerWeapons_Animations/UltraGreatSword/1H/Montages/AS_US1H_LightAttack01_2_Montage.AS_US1H_LightAttack01_2_Montage
--		
--	--	LastMesh=pawn.Mesh
--	--end
--	--local CurrWpnM = GetCurrentWeaponMesh(pawn)
--	
--	
----	if CurrWpnM~= nil then
--	
--		--print(GetWeaponSpeed(delta,pawn))
--		--pawn:SetRootMotionEnabled(false)
--		--local Montage1 =pawn.Mesh.AnimScriptInstance:GetCurrentActiveMontage()
--		--if Montage1~=nil  then
--		--	ACount=ACount+delta
--		--	print(Montage1:get_full_name())
--		--	if not wasPlayed then
--		--		pawn.Mesh.AnimScriptInstance:Montage_JumpToSection("Hit",Montage1)--Montage_Play(Montage1,3,1,0.69, true)
--		--		pawn.Mesh.GlobalAnimRateScale = 2
--		--		wasPlayed=true
--		--	--else
--		--	end
--		--	
--		--else --pawn.Mesh.AnimScriptInstance:Montage_Play(Montage2,1,1,0, true)
--		--	--pawn.Mesh.AnimScriptInstance:Montage_JumpToSection("Hit",Montage2)
--		--end
--		--if ACount>=0.2/2 then
--		--	ACount=0
--		--	 wasPlayed=false
--		--	 isAttacking=false
--		--		pawn.Mesh.AnimScriptInstance:Montage_Stop(0,Montage1)
--		--		--pawn.Mesh.GlobalAnimRateScale = 1
--		--end
--		
--	----if pawn.Mesh~=LastMesh then
--	
--		
--		
--		
--		--pawn.Mesh.GlobalAnimRateScale = 1
--	--	local ChildAr = CurrWpnM.AttachChildren
--	--	if #ChildAr > 2 then
--	--		ChildAr[3]:K2_AttachToComponent(CurrWpnM,"s_Hitbox_Tip",0,0,0,false)
--	--	end
--	
--	
--	
--	
--	--FOR TESTING ATTACH
--		--CurrWpnM:K2_AttachToComponent(pawn.Mesh,"",0,0,0,true)
--		--CurrWpnM.RelativeLocation.X = 100
--		--	CurrWpnM.RelativeLocation.Z = 77
--	--
--	
--	
--	
--
--end)





	--if TestDelta > 2 then
	--pressButton(state, XINPUT_GAMEPAD_RIGHT_SHOULDER)
	--TestDelta=0
	--end

		
