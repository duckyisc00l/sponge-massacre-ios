class ABP_KeyDoor_C : public AActor
{
public:
    TArray<unknown> DynamicBindingObjects = {};
    TArray<unknown> Timelines = {};
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/DoorWithKeyParts/BP_KeyDoor.BP_KeyDoor_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/DoorWithKeyParts/BP_KeyDoor.BP_KeyDoor_C:ExecuteUbergraph_BP_KeyDoor'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    struct FVector DoorOpen_DoorOpenAnimation_7B01C4B54F7B541D9004148DBA6534BF = FVector(0, 0, 0);
    int32 KeyParts_Amount = 7;
    class UBoxComponent* DoorCollision;
    class UStaticMeshComponent* DoorMesh;
    class USceneComponent* DefaultSceneRoot;
    class UTimelineComponent* DoorOpen;
private:
    byte DoorOpen__Direction_7B01C4B54F7B541D9004148DBA6534BF;

};