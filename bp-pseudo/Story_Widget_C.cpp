class UStory_Widget_C : public UUserWidget
{
public:
    class UWidgetTree* WidgetTree = "WidgetTree'SpongeMassacre/Content/ManeMenu/Widgets/Story_Widget.Story_Widget_C:WidgetTree'";
    TArray<unknown> Animations = {};
    TArray<unknown> DynamicBindingObjects = {};
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/ManeMenu/Widgets/Story_Widget.Story_Widget_C:ExecuteUbergraph_Story_Widget'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    bool bHasScriptImplementedTick = false;
    bool bHasScriptImplementedPaint = false;
    class UWidgetAnimation* BackPop;
    class UWidgetAnimation* ContinuePop;
    class UButton* BackButton;
    class UButton* ContinueButton;
    class UImage* Image_0;

};