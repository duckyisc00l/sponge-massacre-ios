class UFirstPerson_AnimBP_C : public UAnimInstance
{
public:
    TArray<struct FBakedAnimationStateMachine> BakedStateMachines = {
        {
            "MachineName": FName("New State Machine"),
            "InitialState": 0,
            "States": {
                {
                    "StateName": FName("FPP_Idle"),
                    "Transitions": {
                        {
                            "CanTakeDelegateIndex": 12,
                            "CustomResultNodeIndex": -1,
                            "TransitionIndex": 5,
                            "bDesiredTransitionReturnValue": true,
                            "bAutomaticRemainingTimeRule": false,
                            "PoseEvaluatorLinks": {}
                        },
                        {
                            "CanTakeDelegateIndex": 13,
                            "CustomResultNodeIndex": -1,
                            "TransitionIndex": 3,
                            "bDesiredTransitionReturnValue": true,
                            "bAutomaticRemainingTimeRule": false,
                            "PoseEvaluatorLinks": {}
                        }
                    },
                    "StateRootNodeIndex": 2,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "FullyBlendedNotify": -1,
                    "bIsAConduit": false,
                    "EntryRuleNodeIndex": -1,
                    "PlayerNodeIndices": {},
                    "LayerNodeIndices": {},
                    "bAlwaysResetOnEntry": false
                },
                {
                    "StateName": FName("FPP_JumpStart"),
                    "Transitions": {
                        {
                            "CanTakeDelegateIndex": 14,
                            "CustomResultNodeIndex": -1,
                            "TransitionIndex": 0,
                            "bDesiredTransitionReturnValue": true,
                            "bAutomaticRemainingTimeRule": false,
                            "PoseEvaluatorLinks": {}
                        }
                    },
                    "StateRootNodeIndex": 4,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "FullyBlendedNotify": -1,
                    "bIsAConduit": false,
                    "EntryRuleNodeIndex": -1,
                    "PlayerNodeIndices": {},
                    "LayerNodeIndices": {},
                    "bAlwaysResetOnEntry": false
                },
                {
                    "StateName": FName("FPP_JumpLoop"),
                    "Transitions": {
                        {
                            "CanTakeDelegateIndex": 15,
                            "CustomResultNodeIndex": -1,
                            "TransitionIndex": 1,
                            "bDesiredTransitionReturnValue": true,
                            "bAutomaticRemainingTimeRule": false,
                            "PoseEvaluatorLinks": {}
                        }
                    },
                    "StateRootNodeIndex": 6,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "FullyBlendedNotify": -1,
                    "bIsAConduit": false,
                    "EntryRuleNodeIndex": -1,
                    "PlayerNodeIndices": {},
                    "LayerNodeIndices": {},
                    "bAlwaysResetOnEntry": false
                },
                {
                    "StateName": FName("FPP_JumpEnd"),
                    "Transitions": {
                        {
                            "CanTakeDelegateIndex": 16,
                            "CustomResultNodeIndex": -1,
                            "TransitionIndex": 2,
                            "bDesiredTransitionReturnValue": true,
                            "bAutomaticRemainingTimeRule": false,
                            "PoseEvaluatorLinks": {}
                        }
                    },
                    "StateRootNodeIndex": 8,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "FullyBlendedNotify": -1,
                    "bIsAConduit": false,
                    "EntryRuleNodeIndex": -1,
                    "PlayerNodeIndices": {},
                    "LayerNodeIndices": {},
                    "bAlwaysResetOnEntry": false
                },
                {
                    "StateName": FName("FPP_Run"),
                    "Transitions": {
                        {
                            "CanTakeDelegateIndex": 17,
                            "CustomResultNodeIndex": -1,
                            "TransitionIndex": 6,
                            "bDesiredTransitionReturnValue": true,
                            "bAutomaticRemainingTimeRule": false,
                            "PoseEvaluatorLinks": {}
                        },
                        {
                            "CanTakeDelegateIndex": 18,
                            "CustomResultNodeIndex": -1,
                            "TransitionIndex": 4,
                            "bDesiredTransitionReturnValue": true,
                            "bAutomaticRemainingTimeRule": false,
                            "PoseEvaluatorLinks": {}
                        }
                    },
                    "StateRootNodeIndex": 10,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "FullyBlendedNotify": -1,
                    "bIsAConduit": false,
                    "EntryRuleNodeIndex": -1,
                    "PlayerNodeIndices": {},
                    "LayerNodeIndices": {},
                    "bAlwaysResetOnEntry": false
                }
            },
            "Transitions": {
                {
                    "PreviousState": 1,
                    "NextState": 2,
                    "CrossfadeDuration": 0.2,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "InterruptNotify": -1,
                    "BlendMode": EAlphaBlendOption::Linear,
                    "CustomCurve": nullptr,
                    "BlendProfile": nullptr,
                    "LogicType": ETransitionLogicType::TLT_StandardBlend,
                    "StateName": FName("None")
                },
                {
                    "PreviousState": 2,
                    "NextState": 3,
                    "CrossfadeDuration": 0.1,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "InterruptNotify": -1,
                    "BlendMode": EAlphaBlendOption::Linear,
                    "CustomCurve": nullptr,
                    "BlendProfile": nullptr,
                    "LogicType": ETransitionLogicType::TLT_StandardBlend,
                    "StateName": FName("None")
                },
                {
                    "PreviousState": 3,
                    "NextState": 0,
                    "CrossfadeDuration": 0.1,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "InterruptNotify": -1,
                    "BlendMode": EAlphaBlendOption::Linear,
                    "CustomCurve": nullptr,
                    "BlendProfile": nullptr,
                    "LogicType": ETransitionLogicType::TLT_StandardBlend,
                    "StateName": FName("None")
                },
                {
                    "PreviousState": 0,
                    "NextState": 4,
                    "CrossfadeDuration": 0.2,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "InterruptNotify": -1,
                    "BlendMode": EAlphaBlendOption::Linear,
                    "CustomCurve": nullptr,
                    "BlendProfile": nullptr,
                    "LogicType": ETransitionLogicType::TLT_StandardBlend,
                    "StateName": FName("None")
                },
                {
                    "PreviousState": 4,
                    "NextState": 0,
                    "CrossfadeDuration": 0.2,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "InterruptNotify": -1,
                    "BlendMode": EAlphaBlendOption::Linear,
                    "CustomCurve": nullptr,
                    "BlendProfile": nullptr,
                    "LogicType": ETransitionLogicType::TLT_StandardBlend,
                    "StateName": FName("None")
                },
                {
                    "PreviousState": 0,
                    "NextState": 1,
                    "CrossfadeDuration": 0.2,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "InterruptNotify": -1,
                    "BlendMode": EAlphaBlendOption::Linear,
                    "CustomCurve": nullptr,
                    "BlendProfile": nullptr,
                    "LogicType": ETransitionLogicType::TLT_StandardBlend,
                    "StateName": FName("None")
                },
                {
                    "PreviousState": 4,
                    "NextState": 1,
                    "CrossfadeDuration": 0.2,
                    "StartNotify": -1,
                    "EndNotify": -1,
                    "InterruptNotify": -1,
                    "BlendMode": EAlphaBlendOption::Linear,
                    "CustomCurve": nullptr,
                    "BlendProfile": nullptr,
                    "LogicType": ETransitionLogicType::TLT_StandardBlend,
                    "StateName": FName("None")
                }
            }
        }
    };
    class USkeleton* TargetSkeleton = "Skeleton'SpongeMassacre/Content/FirstPerson/Character/Mesh/SK_Mannequin_Arms_Skeleton.SK_Mannequin_Arms_Skeleton'";
    TMap<, > OrderedSavedPoseIndicesMap = {
    
    };
    TArray<struct FExposedValueHandler> EvaluateGraphExposedInputs = {
        {
            "BoundFunction": FName("None"),
            "CopyRecords": {
                {
                    "CopyIndex": 0,
                    "PostCopyOperation": EPostCopyOperation::None
                }
            },
            "Function": nullptr,
            "ValueHandlerNodeProperty": AnimGraphNode_TransitionResult
        },
        {
            "BoundFunction": FName("None"),
            "CopyRecords": {
                {
                    "CopyIndex": 1,
                    "PostCopyOperation": EPostCopyOperation::None
                }
            },
            "Function": nullptr,
            "ValueHandlerNodeProperty": AnimGraphNode_TransitionResult_1
        },
        {
            "BoundFunction": FName("None"),
            "CopyRecords": {
                {
                    "CopyIndex": 2,
                    "PostCopyOperation": EPostCopyOperation::LogicalNegateBool
                }
            },
            "Function": nullptr,
            "ValueHandlerNodeProperty": AnimGraphNode_TransitionResult_6
        },
        {
            "BoundFunction": FName("EvaluateGraphExposedInputs_ExecuteUbergraph_FirstPerson_AnimBP_AnimGraphNode_TransitionResult_FD08A51A4E3E4A767C7ED6B9E0A8B8C8"),
            "CopyRecords": {},
            "Function": "Function'SpongeMassacre/Content/FirstPerson/Animations/FirstPerson_AnimBP.FirstPerson_AnimBP_C:EvaluateGraphExposedInputs_ExecuteUbergraph_FirstPerson_AnimBP_AnimGraphNode_TransitionResult_FD08A51A4E3E4A767C7ED6B9E0A8B8C8'",
            "ValueHandlerNodeProperty": AnimGraphNode_TransitionResult_2
        },
        {
            "BoundFunction": FName("None"),
            "CopyRecords": {
                {
                    "CopyIndex": 3,
                    "PostCopyOperation": EPostCopyOperation::LogicalNegateBool
                }
            },
            "Function": nullptr,
            "ValueHandlerNodeProperty": AnimGraphNode_TransitionResult_3
        },
        {
            "BoundFunction": FName("EvaluateGraphExposedInputs_ExecuteUbergraph_FirstPerson_AnimBP_AnimGraphNode_TransitionResult_DF5EA38F40899E6FA34A95A078F6AC7B"),
            "CopyRecords": {},
            "Function": "Function'SpongeMassacre/Content/FirstPerson/Animations/FirstPerson_AnimBP.FirstPerson_AnimBP_C:EvaluateGraphExposedInputs_ExecuteUbergraph_FirstPerson_AnimBP_AnimGraphNode_TransitionResult_DF5EA38F40899E6FA34A95A078F6AC7B'",
            "ValueHandlerNodeProperty": AnimGraphNode_TransitionResult_4
        },
        {
            "BoundFunction": FName("None"),
            "CopyRecords": {
                {
                    "CopyIndex": 4,
                    "PostCopyOperation": EPostCopyOperation::None
                }
            },
            "Function": nullptr,
            "ValueHandlerNodeProperty": AnimGraphNode_TransitionResult_5
        }
    };
    struct FPropertyAccessLibrary PropertyAccessLibrary = {
        "PathSegments": {
            {
                "Name": FName("bIsInAir"),
                "Struct": nullptr,
                "Property": bIsInAir,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("AnimGraphNode_TransitionResult"),
                "Struct": "ScriptStruct'/Script/Engine.AnimNode_TransitionResult'",
                "Property": AnimGraphNode_TransitionResult,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 1
            },
            {
                "Name": FName("bCanEnterTransition"),
                "Struct": nullptr,
                "Property": bCanEnterTransition,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("IsMoving"),
                "Struct": nullptr,
                "Property": IsMoving,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("AnimGraphNode_TransitionResult_1"),
                "Struct": "ScriptStruct'/Script/Engine.AnimNode_TransitionResult'",
                "Property": AnimGraphNode_TransitionResult_1,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 1
            },
            {
                "Name": FName("bCanEnterTransition"),
                "Struct": nullptr,
                "Property": bCanEnterTransition,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("IsMoving"),
                "Struct": nullptr,
                "Property": IsMoving,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("AnimGraphNode_TransitionResult_6"),
                "Struct": "ScriptStruct'/Script/Engine.AnimNode_TransitionResult'",
                "Property": AnimGraphNode_TransitionResult_6,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 1
            },
            {
                "Name": FName("bCanEnterTransition"),
                "Struct": nullptr,
                "Property": bCanEnterTransition,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("bIsInAir"),
                "Struct": nullptr,
                "Property": bIsInAir,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("AnimGraphNode_TransitionResult_3"),
                "Struct": "ScriptStruct'/Script/Engine.AnimNode_TransitionResult'",
                "Property": AnimGraphNode_TransitionResult_3,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 1
            },
            {
                "Name": FName("bCanEnterTransition"),
                "Struct": nullptr,
                "Property": bCanEnterTransition,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("bIsInAir"),
                "Struct": nullptr,
                "Property": bIsInAir,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            },
            {
                "Name": FName("AnimGraphNode_TransitionResult_5"),
                "Struct": "ScriptStruct'/Script/Engine.AnimNode_TransitionResult'",
                "Property": AnimGraphNode_TransitionResult_5,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 1
            },
            {
                "Name": FName("bCanEnterTransition"),
                "Struct": nullptr,
                "Property": bCanEnterTransition,
                "Function": nullptr,
                "ArrayIndex": -1,
                "Flags": 2
            }
        },
        "SrcPaths": {
            {
                "PathSegmentStartIndex": 0,
                "PathSegmentCount": 1,
                "bHasEvents": false
            },
            {
                "PathSegmentStartIndex": 3,
                "PathSegmentCount": 1,
                "bHasEvents": false
            },
            {
                "PathSegmentStartIndex": 6,
                "PathSegmentCount": 1,
                "bHasEvents": false
            },
            {
                "PathSegmentStartIndex": 9,
                "PathSegmentCount": 1,
                "bHasEvents": false
            },
            {
                "PathSegmentStartIndex": 12,
                "PathSegmentCount": 1,
                "bHasEvents": false
            }
        },
        "DestPaths": {
            {
                "PathSegmentStartIndex": 1,
                "PathSegmentCount": 2,
                "bHasEvents": true
            },
            {
                "PathSegmentStartIndex": 4,
                "PathSegmentCount": 2,
                "bHasEvents": true
            },
            {
                "PathSegmentStartIndex": 7,
                "PathSegmentCount": 2,
                "bHasEvents": true
            },
            {
                "PathSegmentStartIndex": 10,
                "PathSegmentCount": 2,
                "bHasEvents": true
            },
            {
                "PathSegmentStartIndex": 13,
                "PathSegmentCount": 2,
                "bHasEvents": true
            }
        },
        "CopyBatches": {
            "Copies": {
                {
                    "AccessIndex": 0,
                    "DestAccessStartIndex": 0,
                    "DestAccessEndIndex": 1,
                    "Type": EPropertyAccessCopyType::Bool
                },
                {
                    "AccessIndex": 1,
                    "DestAccessStartIndex": 1,
                    "DestAccessEndIndex": 2,
                    "Type": EPropertyAccessCopyType::Bool
                },
                {
                    "AccessIndex": 2,
                    "DestAccessStartIndex": 2,
                    "DestAccessEndIndex": 3,
                    "Type": EPropertyAccessCopyType::Bool
                },
                {
                    "AccessIndex": 3,
                    "DestAccessStartIndex": 3,
                    "DestAccessEndIndex": 4,
                    "Type": EPropertyAccessCopyType::Bool
                },
                {
                    "AccessIndex": 4,
                    "DestAccessStartIndex": 4,
                    "DestAccessEndIndex": 5,
                    "Type": EPropertyAccessCopyType::Bool
                }
            }
        }
    };
    class UFunction* UberGraphFunction = "Function'SpongeMassacre/Content/FirstPerson/Animations/FirstPerson_AnimBP.FirstPerson_AnimBP_C:ExecuteUbergraph_FirstPerson_AnimBP'";
    struct FPointerToUberGraphFrame UberGraphFrame = {};
    struct FAnimNode_Root AnimGraphNode_Root = {
        "Result": {
            "LinkID": 19
        },
        "Name": FName("AnimGraph"),
        "Group": FName("None")
    };
    struct FAnimNode_TransitionResult AnimGraphNode_TransitionResult_6 = {
        "bCanEnterTransition": false
    };
    struct FAnimNode_TransitionResult AnimGraphNode_TransitionResult_5 = {
        "bCanEnterTransition": false
    };
    struct FAnimNode_TransitionResult AnimGraphNode_TransitionResult_4 = {
        "bCanEnterTransition": false
    };
    struct FAnimNode_TransitionResult AnimGraphNode_TransitionResult_3 = {
        "bCanEnterTransition": false
    };
    struct FAnimNode_TransitionResult AnimGraphNode_TransitionResult_2 = {
        "bCanEnterTransition": false
    };
    struct FAnimNode_TransitionResult AnimGraphNode_TransitionResult_1 = {
        "bCanEnterTransition": false
    };
    struct FAnimNode_TransitionResult AnimGraphNode_TransitionResult = {
        "bCanEnterTransition": false
    };
    struct FAnimNode_SequencePlayer AnimGraphNode_SequencePlayer_4 = {
        "Sequence": "AnimSequence'SpongeMassacre/Content/FirstPerson/Animations/FirstPerson_Run.FirstPerson_Run'",
        "PlayRateBasis": 1,
        "PlayRate": 1,
        "PlayRateScaleBiasClamp": {
            "bMapRange": false,
            "bClampResult": false,
            "bInterpResult": false,
            "InRange": {
                "Min": 0,
                "Max": 1
            },
            "OutRange": {
                "Min": 0,
                "Max": 1
            },
            "Scale": 1,
            "Bias": 0,
            "ClampMin": 0,
            "ClampMax": 1,
            "InterpSpeedIncreasing": 10,
            "InterpSpeedDecreasing": 10
        },
        "StartPosition": 0,
        "bLoopAnimation": true,
        "GroupName": FName("None"),
        "GroupRole": EAnimGroupRole::CanBeLeader,
        "GroupScope": EAnimSyncGroupScope::Local,
        "bIgnoreForRelevancyTest": false,
        "BlendWeight": 0,
        "InternalTimeAccumulator": 0
    };
    struct FAnimNode_StateResult AnimGraphNode_StateResult_4 = {
        "Result": {
            "LinkID": 8
        },
        "Name": FName("FPP_Run"),
        "Group": FName("None")
    };
    struct FAnimNode_SequencePlayer AnimGraphNode_SequencePlayer_3 = {
        "Sequence": "AnimSequence'SpongeMassacre/Content/FirstPerson/Animations/FirstPerson_JumpEnd.FirstPerson_JumpEnd'",
        "PlayRateBasis": 1,
        "PlayRate": 1,
        "PlayRateScaleBiasClamp": {
            "bMapRange": false,
            "bClampResult": false,
            "bInterpResult": false,
            "InRange": {
                "Min": 0,
                "Max": 1
            },
            "OutRange": {
                "Min": 0,
                "Max": 1
            },
            "Scale": 1,
            "Bias": 0,
            "ClampMin": 0,
            "ClampMax": 1,
            "InterpSpeedIncreasing": 10,
            "InterpSpeedDecreasing": 10
        },
        "StartPosition": 0,
        "bLoopAnimation": true,
        "GroupName": FName("None"),
        "GroupRole": EAnimGroupRole::CanBeLeader,
        "GroupScope": EAnimSyncGroupScope::Local,
        "bIgnoreForRelevancyTest": false,
        "BlendWeight": 0,
        "InternalTimeAccumulator": 0
    };
    struct FAnimNode_StateResult AnimGraphNode_StateResult_3 = {
        "Result": {
            "LinkID": 10
        },
        "Name": FName("FPP_JumpEnd"),
        "Group": FName("None")
    };
    struct FAnimNode_SequencePlayer AnimGraphNode_SequencePlayer_2 = {
        "Sequence": "AnimSequence'SpongeMassacre/Content/FirstPerson/Animations/FirstPerson_JumpLoop.FirstPerson_JumpLoop'",
        "PlayRateBasis": 1,
        "PlayRate": 1,
        "PlayRateScaleBiasClamp": {
            "bMapRange": false,
            "bClampResult": false,
            "bInterpResult": false,
            "InRange": {
                "Min": 0,
                "Max": 1
            },
            "OutRange": {
                "Min": 0,
                "Max": 1
            },
            "Scale": 1,
            "Bias": 0,
            "ClampMin": 0,
            "ClampMax": 1,
            "InterpSpeedIncreasing": 10,
            "InterpSpeedDecreasing": 10
        },
        "StartPosition": 0,
        "bLoopAnimation": true,
        "GroupName": FName("None"),
        "GroupRole": EAnimGroupRole::CanBeLeader,
        "GroupScope": EAnimSyncGroupScope::Local,
        "bIgnoreForRelevancyTest": false,
        "BlendWeight": 0,
        "InternalTimeAccumulator": 0
    };
    struct FAnimNode_StateResult AnimGraphNode_StateResult_2 = {
        "Result": {
            "LinkID": 12
        },
        "Name": FName("FPP_JumpLoop"),
        "Group": FName("None")
    };
    struct FAnimNode_SequencePlayer AnimGraphNode_SequencePlayer_1 = {
        "Sequence": "AnimSequence'SpongeMassacre/Content/FirstPerson/Animations/FirstPerson_JumpStart.FirstPerson_JumpStart'",
        "PlayRateBasis": 1,
        "PlayRate": 1,
        "PlayRateScaleBiasClamp": {
            "bMapRange": false,
            "bClampResult": false,
            "bInterpResult": false,
            "InRange": {
                "Min": 0,
                "Max": 1
            },
            "OutRange": {
                "Min": 0,
                "Max": 1
            },
            "Scale": 1,
            "Bias": 0,
            "ClampMin": 0,
            "ClampMax": 1,
            "InterpSpeedIncreasing": 10,
            "InterpSpeedDecreasing": 10
        },
        "StartPosition": 0,
        "bLoopAnimation": true,
        "GroupName": FName("None"),
        "GroupRole": EAnimGroupRole::CanBeLeader,
        "GroupScope": EAnimSyncGroupScope::Local,
        "bIgnoreForRelevancyTest": false,
        "BlendWeight": 0,
        "InternalTimeAccumulator": 0
    };
    struct FAnimNode_StateResult AnimGraphNode_StateResult_1 = {
        "Result": {
            "LinkID": 14
        },
        "Name": FName("FPP_JumpStart"),
        "Group": FName("None")
    };
    struct FAnimNode_SequencePlayer AnimGraphNode_SequencePlayer = {
        "Sequence": "AnimSequence'SpongeMassacre/Content/FirstPerson/Animations/FirstPerson_Idle.FirstPerson_Idle'",
        "PlayRateBasis": 1,
        "PlayRate": 1,
        "PlayRateScaleBiasClamp": {
            "bMapRange": false,
            "bClampResult": false,
            "bInterpResult": false,
            "InRange": {
                "Min": 0,
                "Max": 1
            },
            "OutRange": {
                "Min": 0,
                "Max": 1
            },
            "Scale": 1,
            "Bias": 0,
            "ClampMin": 0,
            "ClampMax": 1,
            "InterpSpeedIncreasing": 10,
            "InterpSpeedDecreasing": 10
        },
        "StartPosition": 0,
        "bLoopAnimation": true,
        "GroupName": FName("None"),
        "GroupRole": EAnimGroupRole::CanBeLeader,
        "GroupScope": EAnimSyncGroupScope::Local,
        "bIgnoreForRelevancyTest": false,
        "BlendWeight": 0,
        "InternalTimeAccumulator": 0
    };
    struct FAnimNode_StateResult AnimGraphNode_StateResult = {
        "Result": {
            "LinkID": 16
        },
        "Name": FName("FPP_Idle"),
        "Group": FName("None")
    };
    struct FAnimNode_StateMachine AnimGraphNode_StateMachine = {
        "StateMachineIndexInClass": 0,
        "MaxTransitionsPerFrame": 3,
        "bSkipFirstUpdateTransition": true,
        "bReinitializeOnBecomingRelevant": true
    };
    struct FAnimNode_Slot AnimGraphNode_Slot = {
        "Source": {
            "LinkID": 18
        },
        "SlotName": FName("Arms"),
        "bAlwaysUpdateSourcePose": false
    };
    bool IsMoving;
    bool bIsInAir;

};