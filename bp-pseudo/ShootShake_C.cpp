class UShootShake_C : public UMatineeCameraShake
{
public:
    float OscillationDuration = 0.3;
    struct FROscillator RotOscillation = {
        "Pitch": {
            "Amplitude": 3,
            "Frequency": 10
        },
        "Yaw": {
            "Amplitude": 3,
            "Frequency": 10
        },
        "Roll": {
            "Amplitude": 3,
            "Frequency": 10
        }
    };
};