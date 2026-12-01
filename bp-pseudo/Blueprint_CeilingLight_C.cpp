class ABlueprint_CeilingLight_C : public AActor
{
public:
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/StarterContent/Blueprints/Blueprint_CeilingLight.Blueprint_CeilingLight_C:SimpleConstructionScript_1'";
    float Brightness = 1700;
    struct FLinearColor Color = FLinearColor(1, 0.766744, 0.45908, 0);
    float Source Radius = 3.5;
    class UStaticMeshComponent* SM_Lamp_Ceiling;
    class UPointLightComponent* PointLight1;
    class USceneComponent* Scene1;

};