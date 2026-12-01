class UPickUp_C : public UUserWidget
{
public:
    class UWidgetTree* WidgetTree = "WidgetTree'SpongeMassacre/Content/Widgets/KrabbyPattyWidget/PickUp.PickUp_C:WidgetTree'";
    TArray<unknown> Animations = {};
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/Widgets/KrabbyPattyWidget/PickUp.PickUp_C:ExecuteUbergraph_PickUp'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    bool bHasScriptImplementedTick = false;
    bool bHasScriptImplementedPaint = false;
    class UWidgetAnimation* PopUp;

};