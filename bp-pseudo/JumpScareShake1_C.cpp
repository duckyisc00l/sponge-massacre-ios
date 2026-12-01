class UJumpScareShake1_C : public UMatineeCameraShake
{
public:
    float OscillationDuration = 1;
    struct FROscillator RotOscillation = {
        "Pitch": {
            "Amplitude": 7,
            "Frequency": 10
        },
        "Yaw": {
            "Amplitude": 4,
            "Frequency": 10
        },
        "Roll": {
            "Amplitude": 2,
            "Frequency": 10
        }
    };
};