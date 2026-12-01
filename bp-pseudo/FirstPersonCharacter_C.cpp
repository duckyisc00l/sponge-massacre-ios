class UFirstPersonCharacter_C : public UCharacter
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonCharacter.FirstPersonCharacter_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonCharacter.FirstPersonCharacter_C:ExecuteUbergraph_FirstPersonCharacter'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    struct FVector GunOffset = FVector(100, 0, -10);
    float BaseTurnRate = 45;
    float BaseLookUpRate = 45;
    class USkeletalMeshComponent* Mesh = "SkeletalMeshComponent'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonCharacter.Default__FirstPersonCharacter_C:CharacterMesh0'";
    class UCharacterMovementComponent* CharacterMovement = "CharacterMovementComponent'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonCharacter.Default__FirstPersonCharacter_C:CharMoveComp'";
    class UCapsuleComponent* CapsuleComponent = "CapsuleComponent'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonCharacter.Default__FirstPersonCharacter_C:CollisionCylinder'";
    class UCapsuleComponent* RootComponent = "CapsuleComponent'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonCharacter.Default__FirstPersonCharacter_C:CollisionCylinder'";
    class UBP_HealthComp_C* BP_HealthComp;
    class USpotLightComponent* FlashLight;
    class UStaticMeshComponent* Beretta_Pistol_Pistol_Hammer;
    class UStaticMeshComponent* Beretta_Pistol_Pistol_Trigger;
    class UStaticMeshComponent* Beretta_Pistol_Pistol_Top;
    class UStaticMeshComponent* Beretta_Pistol_Pistol_Magazine;
    class UStaticMeshComponent* Beretta_Pistol_Pistol_Body;
    class USkeletalMeshComponent* VR_Gun;
    class USphereComponent* VR_Marker;
    class UMotionControllerComponent* R_MotionController;
    class UMotionControllerComponent* L_MotionController;
    class USphereComponent* Sphere;
    class USkeletalMeshComponent* FP_Gun;
    class USkeletalMeshComponent* Mesh2P;
    class UCameraComponent* FirstPersonCamera;
    bool UsingMotionControllers?;
    byte FingerIndex;
    int KeyPart_TotalAmount;
    bool HasKey?;

};