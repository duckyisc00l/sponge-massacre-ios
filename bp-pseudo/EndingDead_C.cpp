class UEndingDead_C : public UUserWidget
{
public:
    class UWidgetTree* WidgetTree = "WidgetTree'SpongeMassacre/Content/Widgets/Endings/EndingDead/EndingDead.EndingDead_C:WidgetTree'";
    TArray<unknown> Animations = {};
    TArray<unknown> DynamicBindingObjects = {};
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/Widgets/Endings/EndingDead/EndingDead.EndingDead_C:ExecuteUbergraph_EndingDead'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    bool bHasScriptImplementedTick = false;
    bool bHasScriptImplementedPaint = false;
    class UWidgetAnimation* FadeIn;
    class UImage* Image_0;
    class UButton* QuitButton;

};