class ABP_KeyPart_C : public AActor
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/DoorWithKeyParts/BP_KeyPart.BP_KeyPart_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/DoorWithKeyParts/BP_KeyPart.BP_KeyPart_C:ExecuteUbergraph_BP_KeyPart'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    int32 KeyPart_Single = 1;
    class URotatingMovementComponent* RotatingMovement;
    class USpotLightComponent* SpotLight;
    class UStaticMeshComponent* KeyPartMesh;
    class USceneComponent* DefaultSceneRoot;

};