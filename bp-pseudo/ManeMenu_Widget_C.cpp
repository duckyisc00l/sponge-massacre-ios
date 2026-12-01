class UManeMenu_Widget_C : public UUserWidget
{
public:
    class UWidgetTree* WidgetTree = "WidgetTree'SpongeMassacre/Content/ManeMenu/Widgets/ManeMenu_Widget.ManeMenu_Widget_C:WidgetTree'";
    TArray<unknown> Animations = {};
    TArray<unknown> DynamicBindingObjects = {};
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/ManeMenu/Widgets/ManeMenu_Widget.ManeMenu_Widget_C:ExecuteUbergraph_ManeMenu_Widget'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    bool bHasScriptImplementedTick = false;
    bool bHasScriptImplementedPaint = false;
    class UWidgetAnimation* SizeUp;
    class UWidgetAnimation* SettingsPop;
    class UWidgetAnimation* CreditsPop;
    class UWidgetAnimation* QuitPop;
    class UWidgetAnimation* StartPop;
    class UButton* CreditsButton;
    class UImage* Image_0;
    class UImage* Image_2;
    class UButton* QuitButton;
    class UButton* SettingsButton;
    class UButton* StartButton;

};