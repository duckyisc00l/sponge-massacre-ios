class USpongeBoB_AI6_C : public UCharacter
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    TArray<unknown> ComponentTemplates = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI6.SpongeBoB_AI6_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI6.SpongeBoB_AI6_C:ExecuteUbergraph_SpongeBoB_AI6'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    struct FVector GunOffset = FVector(100, 0, -10);
    float BaseTurnRate = 45;
    float BaseLookUpRate = 45;
    class USkeletalMeshComponent* Mesh = "SkeletalMeshComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI6.Default__SpongeBoB_AI6_C:CharacterMesh0'";
    class UCharacterMovementComponent* CharacterMovement = "CharacterMovementComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI6.Default__SpongeBoB_AI6_C:CharMoveComp'";
    class UCapsuleComponent* CapsuleComponent = "CapsuleComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI6.Default__SpongeBoB_AI6_C:CollisionCylinder'";
    class UCapsuleComponent* RootComponent = "CapsuleComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI6.Default__SpongeBoB_AI6_C:CollisionCylinder'";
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