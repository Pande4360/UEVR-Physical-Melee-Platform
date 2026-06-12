local controllers = require('libs/controllers')
--require(".\\Main\\MainHandler")
require(".\\Subsystems\\MeleePower")
require(".\\Subsystems\\GlobalData")
require(".\\Subsystems\\HelperFunctions")
require(".\\Subsystems\\GlobalDataCustom")
--require(".\\Main\\MeleeCombat")








local ReusableHit={}




--	if PhysicsComp and not Grabbed then
--	--Grabbed=true
--		--PhysicsComp:GrabComponentAtLocationWithRotation(AffectedMesh, " ", dpawn:K2_GetActorLocation() + dpawn:GetActorForwardVector()*100 +dpawn:GetActorUpVector()*100,dpawn:K2_GetActorRotation())
--		--PhysicsComp:SetLinearDamping(2)
--		--PhysicsComp:SetLinearStiffness(2)
--		--PhysicsComp:SetAngularDamping(2)
--		--PhysicsComp:SetAngularStiffness(2)
--		
--		--AffectedMesh:SetLinearDamping(0)
--	end
	
		
	
		
	
		
		
		
	--	AnchorMesh:SetMassOverrideInKg("",		1000,true)
	--	AnchorMesh:SetMassScale("",				1)
	--	AnchorMesh:SetCollisionEnabled(1)
	--	
	--	--AnchorMesh:SetSimulatePhysics(false)
	--	AffectedMesh:SetShouldUpdatePhysicsVolume(true)
	--	AffectedMesh:SetMassOverrideInKg("",10000.1,true)
	--	AffectedMesh:SetAllMassScale(		1.1)
	
		--AnchorMesh:K2_SetWorldLocation(AnchorMesh:K2_GetComponentLocation(),false,ReusableHit,false)	
		




--local  ftransform_c = find_required_object("ScriptStruct /Script/CoreUObject.Transform")
local zero_transform = StructObject.new(ftransform_c)
local zero_transform1 = {} 
 
 --local AtriClass = find_required_object("Class /Script/LOTF2.AnathemaAbilitySystemComponent")
 --local AtriSet_C = find_required_object("Class /Script/LOTF2.AttributesAttributeSet")




--INIT
	local dpawn=nil	
	dpawn=api:get_local_pawn(0)	

local TrueMeshLast = nil


	
local function SetMesh(pawn)

	if TrueMesh~=nil then
		TrueMesh = GetCurrentWeaponMesh(pawn)
		for i = 1, 30 ,1 do
			TrueMesh:SetCollisionResponsToChannel(i,i)
			end
		
		--TrueMesh:SetCollisionEnabled(1)
		
		
		
	end	
end
	--AffectedMesh:DetachFromParent(true)
function CreatePhysicsHandleLogic(dpawn)


	if dpawn == nil then return end
		--if not string.find(dpawn:get_full_name(), "AnathemaPlayerCharacter")  then return end
		local WpnMesh =GetCurrentWeaponMesh(dpawn)
		if WpnMesh==nil then return end
		--right_hand_component= controllers.getController(1)
		if right_hand_component~=nil then
					
			--return right_hand_Constraint
		--else 
		--	right_hand_component =	controllers.createController(1)
		end
		
		
		
		
		local CurrentWpnBP = WpnMesh:get_outer()
		local ConstraintAttach= right_hand_component:get_outer()
		AffectedMesh =nil
		--AnchorMesh=nil
		right_hand_Constraint=nil
		
			
		AffectedMesh = dpawn:AddComponentByClass(staic_mesh_component_c, false, zero_transform1, false)
		
		AffectedMesh:SetStaticMesh(plane)
		
		local Comps3 = dpawn:K2_GetComponentsByClass(PhysicsComp_C)
		if Comps3~=nil and  #Comps3 > 0 then
			right_hand_Constraint = Comps3[1]
		else
			right_hand_Constraint =  dpawn:AddComponentByClass(PhysicsComp_C, false, zero_transform1, false)	
		end
		AffectedMesh:K2_AttachToComponent(right_hand_component," ", 2,2,0,true)
		--right_hand_Constraint:K2_AttachToComponent(right_hand_component," ", 2,2,0,true)
		
		AffectedMesh.RelativeScale3D.X = 1.1
		AffectedMesh.RelativeScale3D.Y = 1.1
		AffectedMesh.RelativeScale3D.Z = 1.1
		AffectedMesh.RelativeRotation.Pitch= -40
	--	AffectedMesh.RelativeLocation.X  =0
	--	AffectedMesh.RelativeLocation.Y  =0
	--	AffectedMesh.RelativeLocation.Z  =0
		
	
		
		
		--AffectedMesh.BodyInstance.bAutoWeld=false
		--PhysMat = find_required_object("PhysicalMaterial /Game/Art/Materials/PhysicalMaterials/Metal.Metal")
		--AnchorMesh:SetPhysMaterialOverride(PhysMat)
		--AffectedMesh:SetPhysMaterialOverride(PhysMat)
		
		--AffectedMesh:SetShouldUpdatePhysicsVolume(true)
		--AffectedMesh:SetMassOverrideInKg("",0.001,true)
	--	AffectedMesh:SetAllMassScale(		0.001)
		
		
		AffectedMesh:SetEnableGravity(false)
		print("ConstraineMesh Configured")
end
	

 function CreateConstraintLogic(dpawn)	
		if dpawn == nil then return end
		--if not string.find(dpawn:get_full_name(), "AnathemaPlayerCharacter")  then return end
		local WpnMesh =GetCurrentWeaponMesh(dpawn)
		if WpnMesh==nil then return end
		--right_hand_component= controllers.getController(1)
		if right_hand_component~=nil then
					
			--return right_hand_Constraint
		--else 
		--	right_hand_component =	controllers.createController(1)
		end
		
		
		
		
		local CurrentWpnBP = WpnMesh:get_outer()
			local ConstraintAttach= right_hand_component:get_outer()
		AffectedMesh =nil
		AnchorMesh=nil
		AnchorMesh_parent=nil
		right_hand_Constraint=nil
		right_hand_Constraint_parent= nil
			
		AffectedMesh = dpawn:AddComponentByClass(staic_mesh_component_c, false, zero_transform1, false) --CANNOT BE ON WEAPON BP
		
		AnchorMesh = dpawn:AddComponentByClass(staic_mesh_component_c, false, zero_transform1, false)	
		AnchorMesh_parent= dpawn:AddComponentByClass(staic_mesh_component_c, false, zero_transform1, false)
		local Comps1 = dpawn:K2_GetComponentsByClass(staic_mesh_component_c)
		
		if Comps1~=nil and  #Comps1 > 0 then
		--	AffectedMesh = Comps1[1]
		--	print("Affect found")
		--else
		--	 AffectedMesh = dpawn:AddComponentByClass(staic_mesh_component_c, false, zero_transform1, false)
		--end
		--AffectedMesh:SetStaticMesh(plane)
		--if AffectedMesh==nil then print("Affect not found") return end
		--
		--
		--
		--print("weapon attached")
		--local ConstraintAttach= right_hand_component:get_outer()
		--print(ConstraintAttach:get_full_name())
		--local Comps2 = ConstraintAttach:K2_GetComponentsByClass(staic_mesh_component_c)
		--if Comps2~=nil and  #Comps2 > 0 then
		--	AnchorMesh = Comps2[1]
		--	print(AnchorMesh:get_full_name())
		--	print("Anchor found")
		--else
		--	 AnchorMesh =  ConstraintAttach:AddComponentByClass(staic_mesh_component_c, false, zero_transform1, false)
		end
		print("weapon attached")
		AnchorMesh:SetStaticMesh(Sphere)
		AnchorMesh_parent:SetStaticMesh(Sphere)
		AffectedMesh:SetStaticMesh(plane)
		if AnchorMesh == nil then  print("anchor not found") return end
		
		--if right_hand_component~=nil then
		
			print("right Constraint attached")
			local Comps3 = dpawn:K2_GetComponentsByClass(PhysicsConstraint_C)
			if Comps3~=nil and  #Comps3 > 1 then
				
				right_hand_Constraint = Comps3[1]
				right_hand_Constraint:SetTickGroup(0)
				right_hand_Constraint:AddTickPrerequisiteActor(dpawn)
				right_hand_Constraint_parent = Comps3[2]
				right_hand_Constraint_parent:SetTickGroup(0)
				right_hand_Constraint_parent:AddTickPrerequisiteActor(dpawn)
				
				
				
				--right_hand_Constraint:AddTickPrerequisiteActor(right_hand_component:GetOwner())
				
				print(right_hand_Constraint:GetOwner():get_full_name())
			else
				right_hand_Constraint =  dpawn:AddComponentByClass(PhysicsConstraint_C, false, zero_transform1, false)
				right_hand_Constraint:SetTickGroup(0)
				right_hand_Constraint:AddTickPrerequisiteActor(dpawn)
				right_hand_Constraint_parent =  dpawn:AddComponentByClass(PhysicsConstraint_C, false, zero_transform1, false)
				right_hand_Constraint_parent:SetTickGroup(0)
				right_hand_Constraint_parent:AddTickPrerequisiteActor(dpawn)
				
				--right_hand_Constraint:AddTickPrerequisiteActor(right_hand_component:GetOwner())
				
			end
		--end
		print(AffectedMesh:get_full_name())
		print(AnchorMesh:get_full_name())	
		print(right_hand_Constraint:get_full_name())
		print(right_hand_Constraint_parent:get_full_name())
end		
		
function ConfigureConstrainMeshes(bShow,ARel, BRel)		
		
		
		
	if not ARel or not BRel then	
		if not bShow then
			--AnchorMesh.bHiddenInGame=true
			AffectedMesh.bHiddenInGame=true
		end
		if AnchorMesh~=nil then
		AnchorMesh.RelativeLocation.Z= 0
		AnchorMesh.RelativeLocation.X= 0
		AnchorMesh.RelativeScale3D.X = 0.01
		AnchorMesh.RelativeScale3D.Y = 0.01
		AnchorMesh.RelativeScale3D.Z = 0.01
		AnchorMesh_parent.RelativeScale3D.X = 0.01
		AnchorMesh_parent.RelativeScale3D.Y = 0.01
		AnchorMesh_parent.RelativeScale3D.Z = 0.01
		--AnchorMesh.BodyInstance.bAutoWeld=false
		
		
		AnchorMesh:SetCollisionProfileName("IgnoreAll")--SetCollisionEnabled(1)
		AnchorMesh_parent:SetCollisionProfileName("PhysicsBody")
		AnchorMesh_parent:SetSimulatePhysics(false)
			AnchorMesh_parent:SetCollisionResponseToChannel(4,0)
			AnchorMesh_parent:SetCollisionResponseToChannel(2,0)
			AnchorMesh_parent:SetCollisionResponseToChannel(28,0)
		AnchorMesh_parent:SetCollisionResponseToChannel(1,0)
		
		AnchorMesh:SetCollisionResponseToChannel(4,0)
		AnchorMesh:SetCollisionResponseToChannel(2,0)
		AnchorMesh:SetCollisionResponseToChannel(28,0)
		AnchorMesh:SetCollisionResponseToChannel(1,0)
		AnchorMesh:SetTickGroup(0)
		--AnchorMesh:AddTickPrerequisiteActor(AnchorMesh:GetOwner())
		
		
		
		end
		--AffectedMesh.RelativeScale3D.X = 2
		--AffectedMesh.RelativeScale3D.Y = 2
		--AffectedMesh.RelativeScale3D.Z = 2
		--AffectedMesh.RelativeRotation.Pitch= 40
		
		
							--AffectedMesh:SetOwnerNoSee(true)
		
		
		
		
	--	AffectedMesh.RelativeLocation.X  =0
	--	AffectedMesh.RelativeLocation.Y  =0
	--	AffectedMesh.RelativeLocation.Z  =0
		AffectedMesh:SetTickGroup(0)
		--AffectedMesh:AddTickPrerequisiteActor(AffectedMesh:GetOwner())
		
		
		--AffectedMesh.BodyInstance.bAutoWeld=false
		--PhysMat = find_required_object("PhysicalMaterial /Game/Art/Materials/PhysicalMaterials/Metal.Metal")
		--AnchorMesh:SetPhysMaterialOverride(PhysMat)
		--AffectedMesh:SetPhysMaterialOverride(PhysMat)
		
		--AffectedMesh:SetShouldUpdatePhysicsVolume(true)
		AffectedMesh:SetMassOverrideInKg("Root",1.0,true)
		AffectedMesh:SetAllMassScale(		1.0)
		
		
		AffectedMesh:SetEnableGravity(false)
		print("ConstraineMesh Configured")
	end
end
	

 function SetPhysicsHandlerAttachLogic(dpawn)
		local WpnMesh =GetCurrentWeaponMesh(dpawn)
		--AffectedMesh:K2_AttachToComponent(right_hand_component," ", 2,2,0,true)
		--right_hand_Constraint:K2_AttachToComponent(right_hand_component," ", 2,2,0,true)
		--WpnMesh:SetCollisionEnabled(0)
		
		WpnMesh.bAbsoluteScale=true
		--AnchorMesh:DetachFromParent(true)
		WpnMesh:DetachFromParent(true)
		WpnMesh:K2_AttachToComponent(AffectedMesh," ", 2,2,0,true)
		WpnMesh:SetCollisionEnabled(1)
		--
	
		
		WpnMesh.RelativeLocation.X  =0
		WpnMesh.RelativeLocation.Y  =0
		WpnMesh.RelativeLocation.Z  =0
 
		AffectedMesh:SetSimulatePhysics(true)	
		--AffectedMesh:SetCollisionEnabled(1)
		AffectedMesh:SetCollisionProfileName("PhysicsBody")
		AffectedMesh:SetCollisionResponseToChannel(4,0)
		AffectedMesh:SetCollisionResponseToChannel(2,0)
 
 
 end

 function SetConstrainAttachLogic(dpawn)	
		
		--AffectedMesh:K2_SetWorldLocation(AnchorMesh:K2_GetComponentLocation(),false,ReusableHit,false)	
		
		local WpnMesh =  GetCurrentWeaponMesh(dpawn)
		
		--WpnMesh:K2_AttachToComponent(AffectedMesh," ", 2,2,0,false)
		--WpnMesh.bAbsoluteScale=true
		--AffectedMesh:DetachFromParent(true)
		
		--right_hand_component = controllers.getController(1)
		
		
		AffectedMesh:K2_AttachToComponent(right_hand_component," ", 2,2,0,false)
		
		AnchorMesh:K2_AttachToComponent(right_hand_component," ", 2,2,0,false)
		AnchorMesh_parent:K2_AttachToComponent(hmd_component," ", 0,0,0,true)
		right_hand_Constraint:K2_AttachToComponent(AnchorMesh," ", 2,2,0,true)
		right_hand_Constraint_parent:K2_AttachToComponent(right_hand_component," ", 2,2,0,false)
	--	AnchorMesh:K2_AttachToComponent(pawn.CapsuleComponet," ", 2,2,0,true)
	--	right_hand_Constraint:K2_AttachToComponent(pawn.CapsuleComponet," ", 2,2,0,false)
		
		WpnMesh:SetCollisionEnabled(0)
		WpnMesh:SetTickGroup(0)
		WpnMesh.bAbsoluteScale=true
		--AnchorMesh:DetachFromParent(true)
		WpnMesh:DetachFromParent(true)
		WpnMesh:K2_AttachToComponent(AffectedMesh," ", 2,2,0,true)
		WpnMesh:SetCollisionEnabled(0)
		--
		local BoxExtend= WpnMesh.StaticMesh.ExtendedBounds.BoxExtent
							
							AffectedMesh.RelativeScale3D.X = 1/50*BoxExtend.X*0.7
							AffectedMesh.RelativeScale3D.Y = 1/50*BoxExtend.Y*0.5
							AffectedMesh.RelativeScale3D.Z = 1/50*BoxExtend.Z
		
		WpnMesh.RelativeLocation.X  =0
		WpnMesh.RelativeLocation.Y  =0
		WpnMesh.RelativeLocation.Z  =-BoxExtend.Z*0.7
		--AffectedMesh.RelativeLocation.Z  =1110
		
		AnchorMesh.RelativeLocation.Z= 0
		AnchorMesh.RelativeLocation.X= 0
		
		AffectedMesh:SetSimulatePhysics(false)	
		AffectedMesh:SetTickGroup(0)
		
		
		
		
		
		--AffectedMesh:SetCollisionEnabled(3)
		AffectedMesh:SetCollisionProfileName("IgnoreAll")
		--AffectedMesh:SetCollisionObjectType(2)
		AffectedMesh:SetCollisionResponseToChannel(4,0)
		AffectedMesh:SetCollisionResponseToChannel(2,0)
		--AffectedMesh:SetCollisionResponseToChannel(0,0)
		AffectedMesh:SetCenterOfMass(Vector3d.new(0,0,0),"Root")
		print("Constraintattach logic applied")	
		
end				
		
-- function GetStats(dpawn)
--	
--	local Stats ={}
--	local WeaponPrimary = dpawn.EquipmentManagerComponent:GetPrimaryWeaponEquipment()
--	local WeaponSecondary = dpawn.EquipmentManagerComponent:GetSecondaryWeaponEquipment()
--	local WeaponRange = dpawn.EquipmentManagerComponent:GetRangedWeaponEquipment()
--
--	local WFac1	= 0--WeaponPrimary.SpawnedActorInstance
--	local WFac2 = 0
--
--	if WeaponPrimary.SpawnedActorInstance~=nil then
--		WFac1 = WeaponPrimary.SpawnedActorInstance:GetComponentByClass(AtriClass).SpawnedAttributes[5].Weight.CurrentValue
--		print(WeaponPrimary.SpawnedActorInstance:get_full_name())
--	end
--	if WeaponSecondary~=nil and WeaponSecondary.SpawnedActorInstance~=nil and dpawn.Mesh.AnimScriptInstance.CachedMeleeStance==2 then
--		WFac2 = WeaponSecondary.SpawnedActorInstance:GetComponentByClass(AtriClass).SpawnedAttributes[5].Weight.CurrentValue
--		
--	print(WeaponSecondary.SpawnedActorInstance:get_full_name())
--	
--	end
--	
--	
--	local CurrentWeaponWeight = WFac1 + WFac2
--	local AtriComp = dpawn:GetComponentByClass(AtriClass)
--	local NeededStrength = AtriComp:GetAttributeSet(WpnSet_C).RequirementStrength.CurrentValue
--	local Strength = AtriComp:GetAttributeSet(AtriSet_C).Strength.CurrentValue
--	
--	Stats.Str = Strength
--	Stats.WpnWt= CurrentWeaponWeight
--	Stats.ReqStr = NeededStrength
--	
--	
--	print(CurrentWeaponWeight)
--	print(Strength)	
--	return Stats
--end
local Grabbed=false
local PawnLocLast = nil		
function CounterMoveAffected(pawn)
	if pawn==nil then return end
	
	local PawnLoc = pawn:K2_GetActorLocation()--_GetComponentLocation()
	if PawnLocLast==nil then
		PawnLocLast=PawnLoc
	end
	local PawnLocDiff = kismet_math_library:Subtract_VectorVector(PawnLoc,PawnLocLast)
	--PawnLocLast = PawnLoc
	local AnchorMeshLoc = right_hand_component:K2_GetComponentLocation()
	local AffectedMeshLoc = AffectedMesh:K2_GetComponentLocation()
	local AnchLocDiff = kismet_math_library:Subtract_VectorVector(AnchorMeshLoc,AffectedMeshLoc)
	local AnchLocDist = math.sqrt(AnchLocDiff.x^2+AnchLocDiff.y^2+AnchLocDiff.z^2)
	
	
	if AffectedMesh~=nil and Grabbed then
		print("he")
	--	AffectedMesh:SetPhysicsLinearVelocity(PawnLocDiff*1000,true,"Root")--,{},false)
		--AffectedMesh:AddVelocityChangeImpulseAtLocation(PawnLocDiff*10000,AffectedMeshLoc,"Root")--,{},false)
		
		
		AnchorMesh:K2_SetWorldLocation(AnchorMeshLoc+PawnLocDiff*3.5,false,{},false)
	end
	PawnLocLast=PawnLoc
	
end		
 function ConfigureHandlerComp(dpawn)			
			
			local Stats = GetStats(dpawn)
			local StrDiff = (Stats.Str - Stats.ReqStr)
			if StrDiff>20 then StrDiff=20 end
			if StrDiff<0 then StrDiff=0 end
			local StrFactor = Stats.Str/Stats.ReqStr
			
			local AnchorMeshLoc = right_hand_component:K2_GetComponentLocation()
			local AffectedMeshLoc = AffectedMesh:K2_GetComponentLocation()
			local AnchLocDiff = kismet_math_library:Subtract_VectorVector(AnchorMeshLoc,AffectedMeshLoc)
			local AnchLocDist = math.sqrt(AnchLocDiff.x^2+AnchLocDiff.y^2+AnchLocDiff.z^2)
			
			
			
			
			local WpnMesh= GetCurrentWeaponMesh(dpawn)
			if right_hand_Constraint~=nil then	
				print("COnfighre ConstarintCOmp")
				local PowerMaxLinear		=((Stats.Str*1)/Stats.ReqStr + 20  * StrDiff/20	)
					--if PowerMaxLinear> 30 then PowerMaxLinear = 30 end
				local VeloMaxLinear 		= 1/AnchLocDist*10--PowerMaxLinear/Stats.ReqStr
				local MinPowerLinear 		=1
				local PowerMaxAngular	    =(Stats.Str*30) + 60*StrDiff/20
				local MinPowerAngular		=10
				local VeloMaxAngular		= 5-- PowerMaxAngular/10
				local PowerWantedAngular    =0
				
				right_hand_Constraint:SetLinearDamping(200) 	--break?
				right_hand_Constraint:SetLinearStiffness(10000)	--max speed
				right_hand_Constraint:SetAngularDamping(500)
				right_hand_Constraint:SetAngularStiffness(500)
				right_hand_Constraint:SetInterpolationSpeed(50) --max accel
				--right_hand_Constraint:SetLinearDamping
	
				WpnMesh.RelativeLocation.Z=-WpnMesh.StaticMesh.ExtendedBounds.BoxExtent.Z*0.5
				WpnMesh.RelativeRotation.Pitch =0--42
				WpnMesh.RelativeRotation.Yaw   =0
				WpnMesh.RelativeRotation.Roll  =0
				--right_hand_Constraint:SetConstrainedComponents(AnchorMesh,"None",AffectedMesh,"None")
				print("Costraint configured")
			end
			
end					


 function ConfigureConstraintComp(dpawn)			
			
			local Stats = GetStats(dpawn)
			local StrDiff = (Stats.Str - Stats.ReqStr)
			if StrDiff>20 then StrDiff=20 end
			if StrDiff<0 then StrDiff=0 end
			local StrFactor = Stats.Str/Stats.ReqStr
			
			local AnchorMeshLoc = right_hand_component:K2_GetComponentLocation()
			local AffectedMeshLoc = AffectedMesh:K2_GetComponentLocation()
			local AnchLocDiff = kismet_math_library:Subtract_VectorVector(AnchorMeshLoc,AffectedMeshLoc)
			local AnchLocDist = math.sqrt(AnchLocDiff.x^2+AnchLocDiff.y^2+AnchLocDiff.z^2)
			
			
			
			
			local WpnMesh= GetCurrentWeaponMesh(dpawn)
			if right_hand_Constraint~=nil then	
				print("COnfighre ConstarintCOmp")
				local PowerMaxLinear		=((Stats.Str*1)/Stats.ReqStr + 20  * StrDiff/20	)
				local InForceLinear 		= 600000 --(600 to 12000) 
					--if PowerMaxLinear> 30 then PowerMaxLinear = 30 end
				local VeloMaxLinear 		= 1/AnchLocDist*10--PowerMaxLinear/Stats.ReqStr
				local MinPowerLinear 		=1
				local PowerMaxAngular	    =(Stats.Str*30) + 60*StrDiff/20
				local MinPowerAngular		=10
				local VeloMaxAngular		=  PowerMaxAngular/10
				local PowerWantedAngular    =0
				right_hand_Constraint_parent:SetLinearXLimit(1,80)
				right_hand_Constraint_parent:SetLinearYLimit(1,80)
				right_hand_Constraint_parent:SetLinearZLimit(1,80)
				right_hand_Constraint_parent:SetAngularSwing1Limit(0,360)
				right_hand_Constraint_parent:SetAngularSwing2Limit(0,360)
				right_hand_Constraint_parent:SetAngularTwistLimit (0,360)
				right_hand_Constraint_parent:SetLinearVelocityDrive(false,false,false)
				right_hand_Constraint_parent:SetLinearPositionDrive(false,false,false)
				right_hand_Constraint_parent:SetDisableCollision(true)
				right_hand_Constraint_parent.ConstraintInstance.bScaleLinearLimits=false
				right_hand_Constraint_parent:SetProjectionEnabled(false)
				right_hand_Constraint_parent.ConstraintInstance.ProfileInstance.LinearLimit.ContactDistance =1000
				right_hand_Constraint_parent.ConstraintInstance.ProfileInstance.bParentDominates=false
				right_hand_Constraint_parent.ConstraintInstance.ProfileInstance.LinearLimit.bSoftConstraint=false
				
				right_hand_Constraint:SetDisableCollision(true)
			--	right_hand_Constraint:SetLinearXLimit(1,200)
			--	right_hand_Constraint:SetLinearYLimit(1,200)
			--	right_hand_Constraint:SetLinearZLimit(1,200)
				right_hand_Constraint:SetOrientationDriveSLERP(true)
				right_hand_Constraint:SetAngularVelocityDriveSLERP(true)
				right_hand_Constraint:SetAngularOrientationDrive(true,true)
				right_hand_Constraint:SetAngularDriveParams(PowerMaxAngular,VeloMaxAngular,00)		--(22,5,100)
				right_hand_Constraint:SetLinearDriveParams(20000,100,6000)--(PowerMaxLinear,VeloMaxLinear,InForceLinear)	---(200,10,600000)  -- Stiffness,Damping,InForceLimit
			--	right_hand_Constraint:SetLinearVelocityDrive(false,false,false)
			--	right_hand_Constraint:SetLinearPositionDrive(false,false,false)
				right_hand_Constraint:SetLinearVelocityDrive(true,true,true)
				right_hand_Constraint:SetLinearPositionDrive(true,true,true)
	--			right_hand_Constraint:SetLinearPlasticity(false,10,1)  -- trheshold, type
	--			
	--			
	--			right_hand_Constraint:SetProjectionEnabled(true)
	--			right_hand_Constraint:SetProjectionParams(1,1,10,10)
	--			
	--			
	--			--right_hand_Constraint:SetContactTransferScale(0)
				right_hand_Constraint:SetAngularSwing1Limit(0,20)
				right_hand_Constraint:SetAngularSwing2Limit(0,20)
				right_hand_Constraint:SetAngularTwistLimit (0,20)
				WpnMesh.RelativeRotation.Pitch =0
				WpnMesh.RelativeRotation.Yaw   =0
				WpnMesh.RelativeRotation.Roll  =0
				--right_hand_Constraint:SetConstrainedComponents(AnchorMesh,"None",AffectedMesh,"None")
				print("Costraint configured")
			end
			
end					


	
local MeshLocLast= Vector3d.new(0,0,0)

local isActive = false


function UpdatePhysicsConstraintLogic(pawn)
		if pawn~=nil then
			local WpnMesh= GetCurrentWeaponMesh(pawn)
			--TrueMesh=GetCurrentWeaponMesh(pawn)
			--print(WpnMesh)
			--print(AnchorMesh)
			--if WpnMesh==nil then return end
			
			if WpnMesh~=nil and (WpnMesh.AttachParent== pawn.Mesh or AnchorMesh==nil)  then
				--GenerateCollisionLogic(pawn) --FROM MELEECOMBAT.lUA, recheck collision
				
				print("found wpn and isnt attahced")
				--print(WpnMesh.AttachParent== pawn.Mesh)
				
				--
				--for i = 1, 30 ,1 do
				--WpnMesh:SetCollisionResponseToChannel(i,0)
				--end
				
					CreateConstraintLogic(pawn)	
				if AnchorMesh ~=nil and AffectedMesh~=nil and right_hand_Constraint~= nil then-- and right_hand_component~=nil then
					print("Continued attach")
					SetConstrainAttachLogic(pawn)
					ConfigureConstrainMeshes(false,nil,nil)						
					ConfigureConstraintComp(pawn)
				--	right_hand_Constraint:SetConstrainedComponents(AnchorMesh,"None",AffectedMesh,"None")
				end
				
				TrueMeshLast=WpnMesh
			elseif WpnMesh==nil then
				TrueMeshLast=nil
			end
			
			local newHit ={}
			--if not Grabbed then
				--print(rShoulder)
			if AnchorMesh ~=nil and AffectedMesh~=nil then		
				--print("done")
				--right_hand_Constraint:SetConstrainedComponents(AnchorMesh,"None",AffectedMesh,"None")
				if right_hand_Constraint~= nil and UEVR_UObjectHook.exists(AffectedMesh) then
					--print("done as well")
				
					if rShoulder and not Grabbed then--
						Grabbed=true	
						AffectedMesh:SetEnableGravity(false)
						--AffectedMesh:DetachFromParent(true)
						AffectedMesh:SetSimulatePhysics(false)	
						AnchorMesh:SetSimulatePhysics(false)
						--AffectedMesh:WakeRigidBody("None")
						AffectedMesh:SetMassOverrideInKg("None",10000.1,true)
					--	AnchorMesh:K2_SetWorldLocation(right_hand_component:K2_GetComponentLocation()+Vector3d.new(000,0,0),false,ReusableHit,true)	
						
						--AnchorMesh:K2_SetWorldRotation(right_hand_component:K2_GetComponentRotation(),false,ReusableHit,false)
						AffectedMesh:K2_SetWorldLocation(right_hand_component:K2_GetComponentLocation()+Vector3d.new(000,0,0),false,ReusableHit,true)	
						
						AffectedMesh:K2_SetWorldRotation(right_hand_component:K2_GetComponentRotation(),false,ReusableHit,false)
						
						--right_hand_Constraint:AddTickPrerequisiteActor(pawn)
						--AffectedMesh.bAbsoluteLocation=true
						AffectedMesh:SetSimulatePhysics(true)	
						AnchorMesh:SetSimulatePhysics(false)
						
						
						local BoxExtend= WpnMesh.StaticMesh.ExtendedBounds.BoxExtent
					
						
						--print(hmd_component:get_full_name())
						--hmd_component:SetCollisionProfileName("PhysicsBody")
						right_hand_Constraint_parent:SetConstrainedComponents(AnchorMesh_parent,"None",AffectedMesh,"None")
						right_hand_Constraint_parent:SetConstraintReferencePosition(0,Vector3d.new(0,0,0))
						
						
						
						
					--	right_hand_Constraint:SetLinearXLimit(1,200)
					--	right_hand_Constraint:SetLinearYLimit(1,200)
					--	right_hand_Constraint:SetLinearZLimit(1,200)
						
						--right_hand_Constraint.ConstraintInstance.ProfileInstance.LinearLimit.ContactDistance =1
						right_hand_Constraint.ConstraintInstance.ProfileInstance.LinearLimit.bSoftConstraint=false
						right_hand_Constraint.ConstraintInstance.bScaleLinearLimits=false
						
						right_hand_Constraint:SetLinearXLimit(0,10)
						right_hand_Constraint:SetLinearYLimit(0,10)
						right_hand_Constraint:SetLinearZLimit(0,10)
						right_hand_Constraint.ConstraintInstance.ProfileInstance.LinearLimit.ContactDistance =20000
						right_hand_Constraint.ConstraintInstance.ProfileInstance.LinearLimit.Stiffness =100
						right_hand_Constraint.ConstraintInstance.ProfileInstance.LinearLimit.Damping = 1
						right_hand_Constraint.ConstraintInstance.ProfileInstance.ContactTransferScale = 1
						right_hand_Constraint.ConstraintInstance.ProfileInstance.LinearBreakThreshold = 1000000
						right_hand_Constraint:SetProjectionEnabled(false)
						
						right_hand_Constraint:SetConstrainedComponents(AnchorMesh,"None",AffectedMesh,"None")
						right_hand_Constraint:SetConstraintReferencePosition(0,Vector3d.new(0,0,BoxExtend.Z*.7))
						--right_hand_Constraint.ConstraintInstance.ProfileInstance.LinearLimit
						--right_hand_Constraint.ConstraintInstance.ProfileInstance.LinearLimit.Limit = 500
						
						--AffectedMesh:AddImpulse(Vector3d.new(0.1,0,0),"Root",true)
						print("Applying constraint")
					elseif not rShoulder and Grabbed then
						Grabbed=false
							right_hand_Constraint:BreakConstraint()
							right_hand_Constraint_parent:BreakConstraint()
							AffectedMesh:SetEnableGravity(true)
						--	AnchorMesh:K2_SetWorldLocation(right_hand_component:K2_GetComponentLocation(),false,ReusableHit,true)	
						
					--	AnchorMesh:K2_SetWorldRotation(right_hand_component:K2_GetComponentRotation(),false,ReusableHit,false)
						--AffectedMesh:K2_SetWorldLocation(right_hand_component:K2_GetComponentLocation(),false,ReusableHit,true)	
						
						--AffectedMesh:K2_SetWorldRotation(right_hand_component:K2_GetComponentRotation(),false,ReusableHit,false)
							
							
							
							
							
							
						--AffectedMesh:SetSimulatePhysics(false)	
					end
					--local Hostspeed = dpawn.CapsuleComponent:GetComponentVelocity()
					--	AffectedMesh:SetPhysicsLinearVelocity(Hostspeed*-5,false,"Root")
						--local CurrLoc = pawn.Mesh:K2_GetComponentLocation()
						--local Offset = kismet_math_library:Subtract_VectorVector(CurrLoc,MeshLocLast)
						--AnchorMesh:K2_SetWorldLocation(right_hand_component:K2_GetComponentLocation(),false,{},false)
						
--MeshLocLast=CurrLoc
				end
			end
		
		end

end

function UpdatePhysicsHandleLogic(pawn,delta)
		if pawn~=nil then
			local WpnMesh= GetCurrentWeaponMesh(pawn)
			--TrueMesh=GetCurrentWeaponMesh(pawn)
			--print(WpnMesh)
			--print(AnchorMesh)
			
			if WpnMesh~=nil and AffectedMesh==nil  then
				--GenerateCollisionLogic(pawn) --FROM MELEECOMBAT.lUA, recheck collision
				
				print("found wpn and isnt attahced")
				--print(WpnMesh.AttachParent== pawn.Mesh)
				
				--
				--for i = 1, 30 ,1 do
				--WpnMesh:SetCollisionResponseToChannel(i,0)
				--end
				
					CreatePhysicsHandleLogic(pawn)	
				if  AffectedMesh~=nil and right_hand_Constraint~= nil then-- and right_hand_component~=nil then
					print("Continued attach")
					SetPhysicsHandlerAttachLogic(pawn)
					--ConfigureConstrainMeshes(true,nil,nil)	
					
					ConfigureHandlerComp(pawn)
				--	right_hand_Constraint:SetConstrainedComponents(AnchorMesh,"None",AffectedMesh,"None")
				end
				
				TrueMeshLast=WpnMesh
			elseif WpnMesh==nil then
				TrueMeshLast=nil
			end
			
			local newHit ={}
			--if not Grabbed then
				--print(rShoulder)
			if  AffectedMesh~=nil then		
				--print("done")
				--right_hand_Constraint:SetConstrainedComponents(AnchorMesh,"None",AffectedMesh,"None")
				if right_hand_Constraint~= nil and UEVR_UObjectHook.exists(AffectedMesh) then
					--print("done as well")
					right_hand_Constraint:SetActive(true)
					if rShoulder then--and not Grabbed then
						if not Grabbed then
								Grabbed=true	
							AffectedMesh:SetEnableGravity(false)
							AffectedMesh:K2_SetWorldLocation(right_hand_component:K2_GetComponentLocation(),false,ReusableHit,true)	
							AffectedMesh:K2_SetWorldRotation(right_hand_component:K2_GetComponentRotation(),false,ReusableHit,false)
							
							local BoxExtend= WpnMesh.StaticMesh.ExtendedBounds.BoxExtent
							
							AffectedMesh.RelativeScale3D.X = 1/50*BoxExtend.X*0.7
							AffectedMesh.RelativeScale3D.Y = 1/50*BoxExtend.Y*0.5
							AffectedMesh.RelativeScale3D.Z = 1/50*BoxExtend.Z
							AffectedMesh:SetOwnerNoSee(true)
							--AffectedMesh.RelativeRotation.Pitch= -40
							AffectedMesh:SetMassOverrideInKg("Root",0.0,true)
							AffectedMesh:SetAllMassScale(		0.0)
							--right_hand_Constraint:SetTargetLocation(right_hand_component:K2_GetComponentLocation())
							right_hand_Constraint:GrabComponentAtLocationWithRotation(AffectedMesh, " ",AffectedMesh:K2_GetComponentLocation()+AffectedMesh:GetUpVector()*(-BoxExtend.Z*0.5),right_hand_component:K2_GetComponentRotation())	
						--	right_hand_Constraint:SetTargetRotation(right_hand_component:K2_GetComponentRotation())
						end
						--right_hand_Constraint:SetTargetLocation(MeshLocLast)
						--right_hand_Constraint:ReceiveTick(delta)
					--	AffectedMesh:SetUseCCD(false,"Root")
						--AffectedMesh:SetSimulatePhysics(true)	
						
					--right_hand_Constraint:SetConstrainedComponents(AnchorMesh,"None",AffectedMesh,"None") right_hand_component:K2_GetComponentLocation()
						--right_hand_Constraint:GrabComponent(AffectedMesh, " ",AffectedMesh:K2_GetComponentLocation(),false)--,right_hand_component:K2_GetComponentRotation(),true)
					--right_hand_Constraint:GrabComponentAtLocation(AffectedMesh, " ",Vector3d.new(0,0,0))--,right_hand_component:K2_GetComponentRotation())
						
						--
						right_hand_Constraint:SetTargetRotation(right_hand_component:K2_GetComponentRotation())
						print("Applying constraint")
					else-- not rShoulder and Grabbed then
						Grabbed=false
						right_hand_Constraint:ReleaseComponent()
						--right_hand_Constraint:BreakConstraint()
						AffectedMesh:SetEnableGravity(true)
						AffectedMesh:SetSimulatePhysics(true)	
					end
						--local CurrLoc = pawn.Mesh:K2_GetComponentLocation()
						--local Offset = kismet_math_library:Subtract_VectorVector(CurrLoc,MeshLocLast)
						--AffectedMesh:K2_AddWorldOffset(Offset*0.1,false,newHit,false)
						--MeshLocLast=CurrLoc
				end
			end
		
		end

end



uevr.sdk.callbacks.on_post_engine_tick(
function(engine, delta)
--	



if right_hand_component then
	--MeshLocLast = right_hand_component:K2_GetComponentLocation()
	--right_hand_Constraint:SetTargetLocation(MeshLocLast)
	--right_hand_Constraint:SetTargetRotation(right_hand_component:K2_GetComponentRotation())
end
--	
--	
--	local dpawn = api:get_local_pawn(0)
--	
--	
--
--
--
--
end)










--
--		local PreRot
--		local DiffRot
--		local DecoupledYawCurrentRotLast=0
--		uevr.sdk.callbacks.on_early_calculate_stereo_view_offset(function(device, view_index, world_to_meters, position, rotation, is_double)
--		
--		local pawn = api:get_local_pawn(0)	
--		if pawn~=nil and not isCinematic  then
--			
--			
--		--	rotation.y = DecoupledYawCurrentRot
--			
--			
--			--vr.recenter_view()
--		
--			--local default_transform = pawn.Mesh:GetSocketTransform("headSocket",2).Translation.Z
--			--print(default_transform)
--			
--			position.z = pawn:K2_GetActorLocation().z+90
--		--	--if default_transform<100 then
--		--	--	position.z = pawn:K2_GetActorLocation().z+10
--		--	--end
--			position.x = pawn:K2_GetActorLocation().x
--			position.y = pawn:K2_GetActorLocation().y
--		end
--		
--		end)
--
--






