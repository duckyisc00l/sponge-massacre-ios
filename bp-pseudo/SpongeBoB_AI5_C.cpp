class USpongeBoB_AI5_C : public UCharacter
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    TArray<unknown> ComponentTemplates = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/FirstPersonBP/DealDamage/SpongeBoB_AI5.SpongeBoB_AI5_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/FirstPersonBP/DealDamage/SpongeBoB_AI5.SpongeBoB_AI5_C:ExecuteUbergraph_SpongeBoB_AI5'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    struct FVector GunOffset = FVector(100, 0, -10);
    float BaseTurnRate = 45;
    float BaseLookUpRate = 45;
    class USkeletalMeshComponent* Mesh = "SkeletalMeshComponent'SpongeMassacre/Content/FirstPersonBP/DealDamage/SpongeBoB_AI5.Default__SpongeBoB_AI5_C:CharacterMesh0'";
    class UCharacterMovementComponent* CharacterMovement = "CharacterMovementComponent'SpongeMassacre/Content/FirstPersonBP/DealDamage/SpongeBoB_AI5.Default__SpongeBoB_AI5_C:CharMoveComp'";
    class UCapsuleComponent* CapsuleComponent = "CapsuleComponent'SpongeMassacre/Content/FirstPersonBP/DealDamage/SpongeBoB_AI5.Default__SpongeBoB_AI5_C:CollisionCylinder'";
    class UCapsuleComponent* RootComponent = "CapsuleComponent'SpongeMassacre/Content/FirstPersonBP/DealDamage/SpongeBoB_AI5.Default__SpongeBoB_AI5_C:CollisionCylinder'";
    class UBP_HealthComp_C* BP_HealthComp;
    class UBoxComponent* Box;
    class UPointLightComponent* PointLight;
    class UPawnSensingComponent* PawnSensing;
    class UMotionControllerComponent* R_MotionController;
    class UMotionControllerComponent* L_MotionController;
    class UCameraComponent* FirstPersonCamera;
    bool UsingMotionControllers?;
    byte FingerIndex;
    bool Can see enemy?;
    class UAudioComponent* Audio;

};