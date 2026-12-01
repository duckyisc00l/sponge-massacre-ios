class AFirstPersonProjectile_C : public AActor
{
public:
    class USimpleConstructionScript* SimpleConstructionScript = "SimpleConstructionScript'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonProjectile.FirstPersonProjectile_C:SimpleConstructionScript_0'";
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/FirstPersonBP/Blueprints/FirstPersonProjectile.FirstPersonProjectile_C:ExecuteUbergraph_FirstPersonProjectile'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    float InitialLifeSpan = 3;
    class UProjectileMovementComponent* Projectile;
    class UStaticMeshComponent* Sphere;
    class USphereComponent* CollisionComponent;

};