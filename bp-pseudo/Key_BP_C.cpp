class AKey_BP_C : public AActor
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/LockedDoor/Key/Key_BP.Key_BP_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/LockedDoor/Key/Key_BP.Key_BP_C:ExecuteUbergraph_Key_BP'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    class URotatingMovementComponent* RotatingMovement;
    class UBoxComponent* Box;
    class UStaticMeshComponent* StaticMesh;
    class USceneComponent* DefaultSceneRoot;

};