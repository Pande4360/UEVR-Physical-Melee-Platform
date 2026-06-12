require(".\\Subsystems\\HelperFunctions")



 DebugStats=false
 DebugForce=true





 
  AtriClass = nil--find_required_object("Class /Script/LOTF2.AnathemaAbilitySystemComponent")
  AtriSet_C = nil--find_required_object("Class /Script/LOTF2.AttributesAttributeSet")
  WpnSet_C  = nil--find_required_object("Class /Script/LOTF2.WeaponAttributeSet")
  AtriStr_C = find_required_object("Class /Script/G1R.AttributeSet_Strength")
  
  
  
  Mesh_C = find_required_object("Class /Script/Engine.StaticMesh")
  staic_mesh_component_c = find_required_object("Class /Script/Engine.StaticMeshComponent")
  
  plane = find_required_object_no_cache(Mesh_C, "StaticMesh /Engine/BasicShapes/Cube.Cube")
  Sphere = find_required_object_no_cache(Mesh_C, "StaticMesh /Engine/BasicShapes/Sphere.Sphere")
  --PhysMat = find_required_object("PhysicalMaterial /Game/Art/Materials/PhysicalMaterials/Metal.Metal")
 
 local function GetHmdTiltOffset(Rotator)

	--if hmd_component==nil then return end
	
	
	local HmdRotator = Rotator
	local Offset= HmdRotator.x/90* 20
	
	return Offset
	
	
end

 
 
function RotateMesh(pawn)
	if pawn==nil then return end
	if pawn.Mesh~=nil  and hmd_component~=nil then
		local Rot = hmd_component:K2_GetComponentRotation()
		Rot.Pitch= 0
		Rot.Roll=0
		Rot.Yaw = Rot.Yaw-90
--		pawn.Mesh:K2_AttachToComponent(hmd_component," ",2,2,0,true)
--		
--		local Def_trans = pawn.Mesh:GetSocketTransform("Head",2)
--		local loc_Diff  = kismet_math_library:Subtract_VectorVector(
--			Def_trans.Translation, Vector3f.new(0,0,0)
--			)
--		
--		
--		local lossy_offset = Vector3f.new(loc_Diff.y-GetHmdTiltOffset(Rot), loc_Diff.z+GetHmdTiltOffset(Rot), -loc_Diff.x)
--		UEVR_UObjectHook.get_or_add_motion_controller_state(pawn.Mesh):set_hand(2)
--		  UEVR_UObjectHook.get_or_add_motion_controller_state(pawn.Mesh):set_location_offset(lossy_offset)
--		  UEVR_UObjectHook.get_or_add_motion_controller_state(pawn.Mesh):set_rotation_offset(Vector3f.new(Rot.x/180*math.pi,math.pi/2,Rot.Roll/180*math.pi))
		  pawn.Mesh:HideBoneByName("Head",0)
		
		pawn.Mesh:K2_SetWorldRotation(Rot, false, {},true)
		--pawn.Mesh.RelativeRotation.Yaw=0
		return Rot
	end
	
end
 
 function GetCurrentWeaponMesh(dpawn)
	if dpawn ==nil then return nil end
	if dpawn.Mesh==nil then return nil end
	if dpawn.m_CarryComponent == nil then return nil end
	
	local WpnMesh = nil
	local WeaponPrimary = dpawn.m_CarryComponent:GetItemVisual()
	if WeaponPrimary~=nil and WeaponPrimary.m_MeshComp~=nil then 
		--if WeaponPrimary.m_MeshComp~= nil then
			WpnMesh = WeaponPrimary.m_MeshComp
		
	end
	return WpnMesh
end
 
 function GetStats(dpawn)
	
	local Stats ={}
	local WeaponPrimary = dpawn.m_CarryComponent:GetItemVisual()
	local WeaponSecondary = nil--dpawn.m_CarryComponent:GetSecondaryWeaponEquipment()
	local WeaponRange = nil--dpawn.m_CarryComponent:GetRangedWeaponEquipment()

	local WFac1	= 0--WeaponPrimary.SpawnedActorInstance
	local WFac2 = 0

--	if WeaponPrimary.SpawnedActorInstance~=nil then
--		WFac1 = WeaponPrimary.SpawnedActorInstance:GetComponentByClass(AtriClass).SpawnedAttributes[5].Weight.CurrentValue
--	--	print(WeaponPrimary.SpawnedActorInstance:get_full_name())
--	end
--	if WeaponSecondary~=nil and WeaponSecondary.SpawnedActorInstance~=nil and dpawn.Mesh.AnimScriptInstance.CachedMeleeStance==2 then
--		WFac2 = WeaponSecondary.SpawnedActorInstance:GetComponentByClass(AtriClass).SpawnedAttributes[5].Weight.CurrentValue
--		
----	print(WeaponSecondary.SpawnedActorInstance:get_full_name())
--	
--	end
	
	
	local CurrentWeaponWeight = WFac1 + WFac2
	--local AtriComp = dpawn:GetComponentByClass(AtriClass)
	local NeededStrength = WeaponPrimary.Item.m_StartRegenerateSc
	local Strength = dpawn.m_CharacterState.AbilitySystemComponent:GetAttributeCurrentValueChecked(AtriStr_C,"Strength")
	--print(Strength)
	Stats.Str = Strength
	Stats.WpnWt= CurrentWeaponWeight
	Stats.ReqStr = NeededStrength
	
	if DebugStats then
		--print(CurrentWeaponWeight)
		--print(Strength)	
		print(WeaponPrimary.SpawnedActorInstance:get_full_name())
		print(WeaponSecondary.SpawnedActorInstance:get_full_name())
	end
	return Stats
end
 
 
 AffectedMesh=nil
 AnchorMesh=nil
 AnchorMesh_parent = nil
 right_hand_Constraint=nil
 right_hand_Constraint_parent=nil
 SendBlock=false
 SendAttack=false
 ACount=0
 isAttacking=false
 isBlocking=false
 CurrWpnM =nil
 CurrentCollision = nil
 
 
