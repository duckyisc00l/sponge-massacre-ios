class ALockedDoor_BP_C : public AActor
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/LockedDoor/Door/LockedDoor_BP.LockedDoor_BP_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/LockedDoor/Door/LockedDoor_BP.LockedDoor_BP_C:ExecuteUbergraph_LockedDoor_BP'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    class UBoxComponent* Box;
    class UStaticMeshComponent* Cube2;
    class UStaticMeshComponent* Cube1;
    class UStaticMeshComponent* Cube;
    class USceneComponent* DefaultSceneRoot;

};