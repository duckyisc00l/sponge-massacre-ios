class ABlueprint_WallSconce_C : public AActor
{
public:
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/StarterContent/Blueprints/Blueprint_WallSconce.Blueprint_WallSconce_C:SimpleConstructionScript_0'";
    float Brightness = 1000;
    struct FLinearColor Color = FLinearColor(1, 0.827726, 0.535642, 0);
    float Inner Cone Angle = 50;
    float Outer Cone Angle = 80;
    class UStaticMeshComponent* SM_Lamp_Wall;
    class USpotLightComponent* PointLight2;
    class USceneComponent* Scene1;

};