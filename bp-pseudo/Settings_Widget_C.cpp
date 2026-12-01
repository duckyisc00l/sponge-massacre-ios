class USettings_Widget_C : public UUserWidget
{
public:
    class UWidgetTree* WidgetTree = "WidgetTree'SpongeMassacre/Content/ManeMenu/Widgets/Settings_Widget.Settings_Widget_C:WidgetTree'";
    TArray<unknown> Animations = {};
    TArray<unknown> DynamicBindingObjects = {};
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/ManeMenu/Widgets/Settings_Widget.Settings_Widget_C:ExecuteUbergraph_Settings_Widget'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    bool bHasScriptImplementedTick = false;
    bool bHasScriptImplementedPaint = false;
    class UWidgetAnimation* ApplyPop;
    class UWidgetAnimation* BackPop;
    class UButton* BackButton;
    class UButton* EpicButton;
    class UImage* Image_0;
    class UImage* Image_1;
    class UButton* lowButton;
    class UButton* MediumButton;

};