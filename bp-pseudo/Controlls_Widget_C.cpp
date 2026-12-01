class UControlls_Widget_C : public UUserWidget
{
public:
    class UWidgetTree* WidgetTree = "WidgetTree'SpongeMassacre/Content/ManeMenu/Widgets/Controlls_Widget.Controlls_Widget_C:WidgetTree'";
    TArray<unknown> Animations = {};
    TArray<unknown> DynamicBindingObjects = {};
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/ManeMenu/Widgets/Controlls_Widget.Controlls_Widget_C:ExecuteUbergraph_Controlls_Widget'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    bool bHasScriptImplementedTick = false;
    bool bHasScriptImplementedPaint = false;
    class UWidgetAnimation* StartPop;
    class UImage* Image_0;
    class UButton* StartButton;

};