class UPauseMenu_Widget_C : public UUserWidget
{
public:
    class UWidgetTree* WidgetTree = "WidgetTree'SpongeMassacre/Content/PauseMenu/PauseMenu_Widget.PauseMenu_Widget_C:WidgetTree'";
    TArray<unknown> Animations = {};
    TArray<unknown> DynamicBindingObjects = {};
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/PauseMenu/PauseMenu_Widget.PauseMenu_Widget_C:ExecuteUbergraph_PauseMenu_Widget'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    bool bHasScriptImplementedTick = false;
    bool bHasScriptImplementedPaint = false;
    class UWidgetAnimation* ColourChing;
    class UWidgetAnimation* PopUpResume;
    class UWidgetAnimation* PopUpQuit;
    class UButton* Quitbutton;
    class UButton* Resumebutton;

};