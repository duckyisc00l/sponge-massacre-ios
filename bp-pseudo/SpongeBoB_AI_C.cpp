class USpongeBoB_AI_C : public UCharacter
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    TArray<unknown> ComponentTemplates = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI.SpongeBoB_AI_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI.SpongeBoB_AI_C:ExecuteUbergraph_SpongeBoB_AI'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    struct FVector GunOffset = FVector(100, 0, -10);
    float BaseTurnRate = 45;
    float BaseLookUpRate = 45;
    class USkeletalMeshComponent* Mesh = "SkeletalMeshComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI.Default__SpongeBoB_AI_C:CharacterMesh0'";
    class UCharacterMovementComponent* CharacterMovement = "CharacterMovementComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI.Default__SpongeBoB_AI_C:CharMoveComp'";
    class UCapsuleComponent* CapsuleComponent = "CapsuleComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI.Default__SpongeBoB_AI_C:CollisionCylinder'";
    class UCapsuleComponent* RootComponent = "CapsuleComponent'SpongeMassacre/Content/Models/SpongeBOB/SpongeBoB_AI.Default__SpongeBoB_AI_C:CollisionCylinder'";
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