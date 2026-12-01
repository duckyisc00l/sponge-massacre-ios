class UFirstPersonHUD_C : public UHUD
{
public:
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonHUD.FirstPersonHUD_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonHUD.FirstPersonHUD_C:ExecuteUbergraph_FirstPersonHUD'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    bool HMDEnabled? = true;
    class USceneComponent* DefaultSceneRoot;

};