class UBP_HealthComp_C : public UActorComponent
{
public:
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/FirstPersonBP/DealDamage/BP_HealthComp.BP_HealthComp_C:ExecuteUbergraph_BP_HealthComp'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    float Health;
    float MaxHealth;
    bool IsDead;
    TMulticastInlineDelegate<void()> OnDeath;

};