class USpongeBoB_AI4_C : public UCharacter
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    TArray<unknown> ComponentTemplates = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI4.SpongeBoB_AI4_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI4.SpongeBoB_AI4_C:ExecuteUbergraph_SpongeBoB_AI4'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    struct FVector GunOffset = FVector(100, 0, -10);
    float BaseTurnRate = 45;
    float BaseLookUpRate = 45;
    class USkeletalMeshComponent* Mesh = "SkeletalMeshComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI4.Default__SpongeBoB_AI4_C:CharacterMesh0'";
    class UCharacterMovementComponent* CharacterMovement = "CharacterMovementComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI4.Default__SpongeBoB_AI4_C:CharMoveComp'";
    class UCapsuleComponent* CapsuleComponent = "CapsuleComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI4.Default__SpongeBoB_AI4_C:CollisionCylinder'";
    class UCapsuleComponent* RootComponent = "CapsuleComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI4.Default__SpongeBoB_AI4_C:CollisionCylinder'";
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