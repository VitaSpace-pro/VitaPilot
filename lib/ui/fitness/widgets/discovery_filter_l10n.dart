import 'package:life_system/domain/models/fitness_contract_mappers.dart';
import 'package:life_system/l10n/app_localizations.dart';

/// Maps canonical v6.1 Supabase filter phrases & slugs to localized UI labels
/// while ensuring RPC calls always send the canonical Supabase values.
class DiscoveryFilterL10n {
  DiscoveryFilterL10n._();

  static String levelLabel(AppLocalizations l10n, String value) {
    switch (value.trim().toLowerCase()) {
      case 'beginner':
        return l10n.dfLvlBeginner;
      case 'intermediate':
        return l10n.dfLvlIntermediate;
      case 'advanced':
        return l10n.dfLvlAdvanced;
      case 'master':
        return l10n.dfLvlMaster;
      case 'top_masters':
        return l10n.dfLvlTopMasters;
      default:
        return FitnessContractMappers.cleanSlugLabel(value);
    }
  }

  static String sexLabel(AppLocalizations l10n, String? value) {
    switch (value?.trim().toLowerCase()) {
      case 'female':
        return l10n.dfSexFemale;
      case 'male':
        return l10n.dfSexMale;
      default:
        return l10n.dfSexAny;
    }
  }

  static String environmentLabel(AppLocalizations l10n, String slug) {
    switch (slug) {
      case 'gym':
        return l10n.dfEnvGym;
      case 'home':
        return l10n.dfEnvHome;
      case 'outdoor':
        return l10n.dfEnvOutdoor;
      case 'in_park':
        return l10n.dfEnvInPark;
      case 'swimming_pool':
        return l10n.dfEnvSwimmingPool;
      case 'office':
        return l10n.dfEnvOffice;
      case 'hotel_limited_gym':
        return l10n.dfEnvHotelLimitedGym;
      default:
        return FitnessContractMappers.cleanSlugLabel(slug);
    }
  }

  static String modalityLabel(AppLocalizations l10n, String phrase) {
    switch (phrase) {
      case 'Walking':
        return l10n.dfModWalking;
      case 'Hiking':
        return l10n.dfModHiking;
      case 'Calisthenics':
        return l10n.dfModCalisthenics;
      case 'Floor Yoga':
        return l10n.dfModFloorYoga;
      case 'Chair Yoga':
        return l10n.dfModChairYoga;
      case 'Tai Chi':
        return l10n.dfModTaiChi;
      case 'Pilates':
        return l10n.dfModPilates;
      case 'Barre':
        return l10n.dfModBarre;
      case 'Bodyweight Training':
        return l10n.dfModBodyweightTraining;
      case 'Bodyweight Conditioning':
        return l10n.dfModBodyweightConditioning;
      case 'Cardio':
        return l10n.dfModCardio;
      case 'Running':
        return l10n.dfModRunning;
      case 'Indoor Spinning':
        return l10n.dfModIndoorSpinning;
      case 'Rowing':
        return l10n.dfModRowing;
      case 'Jump Rope':
        return l10n.dfModJumpRope;
      case 'Dance Fitness':
        return l10n.dfModDanceFitness;
      case 'Circuit Training':
        return l10n.dfModCircuitTraining;
      case 'Aerobic Gymnastics':
        return l10n.dfModAerobicGymnastics;
      case 'HIIT':
        return l10n.dfModHiit;
      case 'Plyometrics':
        return l10n.dfModPlyometrics;
      case 'Resistance Training':
        return l10n.dfModResistanceTraining;
      case 'Strength Training':
        return l10n.dfModStrengthTraining;
      case 'Weightlifting':
        return l10n.dfModWeightlifting;
      case 'Olympic Weightlifting':
        return l10n.dfModOlympicWeightlifting;
      case 'Powerlifting':
        return l10n.dfModPowerlifting;
      case 'Bodybuilding':
        return l10n.dfModBodybuilding;
      case 'Powerbuilding':
        return l10n.dfModPowerbuilding;
      case 'CrossFit':
        return l10n.dfModCrossFit;
      case 'Kettlebell Training':
        return l10n.dfModKettlebellTraining;
      case 'Suspension Training (TRX)':
        return l10n.dfModSuspensionTrainingTrx;
      case 'Core Training':
        return l10n.dfModCoreTraining;
      case 'Functional Training':
        return l10n.dfModFunctionalTraining;
      case 'Stretching & Mobility':
        return l10n.dfModStretchingAndMobility;
      case 'Active Recovery':
        return l10n.dfModActiveRecovery;
      case 'Joint Mobility':
        return l10n.dfModJointMobility;
      case 'Active Stretching':
        return l10n.dfModActiveStretching;
      case 'Breathwork':
        return l10n.dfModBreathwork;
      case 'Prenatal Fitness':
        return l10n.dfModPrenatalFitness;
      case 'Postpartum Fitness':
        return l10n.dfModPostpartumFitness;
      case 'Swimming':
        return l10n.dfModSwimming;
      case 'Kickboxing':
        return l10n.dfModKickboxing;
      default:
        return phrase;
    }
  }

  static String parqLabel(AppLocalizations l10n, String slug) {
    switch (slug) {
      case 'heart_condition':
        return l10n.dfParqHeartCondition;
      case 'chest_pain_activity':
        return l10n.dfParqChestPainActivity;
      case 'chest_pain_rest':
        return l10n.dfParqChestPainRest;
      case 'dizziness_syncope':
        return l10n.dfParqDizzinessSyncope;
      case 'bone_joint_problem':
        return l10n.dfParqBoneJointProblem;
      case 'hypertension_medication':
        return l10n.dfParqHypertensionMedication;
      case 'other_medical_reasons':
        return l10n.dfParqOtherMedicalReasons;
      default:
        return FitnessContractMappers.cleanSlugLabel(slug);
    }
  }

  static String clinicalLabel(AppLocalizations l10n, String slug) {
    switch (slug) {
      case 'uncontrolled_hypertension':
        return l10n.dfClinUncontrolledHypertension;
      case 'unstable_angina':
        return l10n.dfClinUnstableAngina;
      case 'recent_myocardial_infarction':
        return l10n.dfClinRecentMi;
      case 'uncontrolled_arrhythmia':
        return l10n.dfClinUncontrolledArrhythmia;
      case 'severe_aortic_stenosis':
        return l10n.dfClinSevereAorticStenosis;
      case 'decompensated_heart_failure':
        return l10n.dfClinDecompensatedHeartFailure;
      case 'acute_hernia':
        return l10n.dfClinAcuteHernia;
      case 'severe_copd':
        return l10n.dfClinSevereCopd;
      case 'uncontrolled_diabetes':
        return l10n.dfClinUncontrolledDiabetes;
      case 'epilepsy':
        return l10n.dfClinEpilepsy;
      case 'osteoporosis':
        return l10n.dfClinOsteoporosis;
      case 'glaucoma_or_retinal_risk':
        return l10n.dfClinGlaucomaRetinalRisk;
      default:
        return FitnessContractMappers.cleanSlugLabel(slug);
    }
  }

  static String injuryLabel(AppLocalizations l10n, String slug) {
    switch (slug) {
      case 'lumbar_spine':
        return l10n.dfInjLumbarSpine;
      case 'cervical_spine':
        return l10n.dfInjCervicalSpine;
      case 'shoulder':
        return l10n.dfInjShoulder;
      case 'elbow':
        return l10n.dfInjElbow;
      case 'wrist':
        return l10n.dfInjWrist;
      case 'hip':
        return l10n.dfInjHip;
      case 'knee':
        return l10n.dfInjKnee;
      case 'ankle':
        return l10n.dfInjAnkle;
      default:
        return FitnessContractMappers.cleanSlugLabel(slug);
    }
  }

  static String equipmentLabel(AppLocalizations l10n, String slug) {
    switch (slug) {
      case 'bodyweight':
        return l10n.dfEquipmentBodyweightOnly;
      case 'barbell':
        return l10n.dfEqBarbell;
      case 'weight_plates':
        return l10n.dfEqWeightPlates;
      case 'squat_rack':
        return l10n.dfEqSquatRack;
      case 'bench_flat':
        return l10n.dfEqBenchFlat;
      case 'bench_adjustable':
        return l10n.dfEqBenchAdjustable;
      case 'dumbbells_fixed':
        return l10n.dfEqDumbbellsFixed;
      case 'dumbbells_adjustable':
        return l10n.dfEqDumbbellsAdjustable;
      case 'kettlebell':
        return l10n.dfEqKettlebell;
      case 'pull_up_bar':
        return l10n.dfEqPullUpBar;
      case 'dip_station':
        return l10n.dfEqDipStation;
      case 'cable_station':
        return l10n.dfEqCableStation;
      case 'lat_pulldown_machine':
        return l10n.dfEqLatPulldownMachine;
      case 'leg_press':
        return l10n.dfEqLegPress;
      case 'leg_curl_extension':
        return l10n.dfEqLegCurlExtension;
      case 'other_machine':
        return l10n.dfEqOtherMachine;
      case 'resistance_band':
        return l10n.dfEqResistanceBand;
      case 'medicine_ball':
        return l10n.dfEqMedicineBall;
      case 'plyo_box':
        return l10n.dfEqPlyoBox;
      case 'sled':
        return l10n.dfEqSled;
      case 'treadmill':
        return l10n.dfEqTreadmill;
      case 'stationary_bike':
        return l10n.dfEqStationaryBike;
      case 'rower':
        return l10n.dfEqRower;
      case 'elliptical':
        return l10n.dfEqElliptical;
      case 'jump_rope':
        return l10n.dfEqJumpRope;
      case 'mat':
        return l10n.dfEqMat;
      case 'foam_roller':
        return l10n.dfEqFoamRoller;
      case 'chair':
        return l10n.dfEqChair;
      case 'yoga_block':
        return l10n.dfEqYogaBlock;
      case 'yoga_strap':
        return l10n.dfEqYogaStrap;
      case 'pool':
        return l10n.dfEqPool;
      case 'kickboard':
        return l10n.dfEqKickboard;
      case 'pull_buoy':
        return l10n.dfEqPullBuoy;
      case 'swim_fins':
        return l10n.dfEqSwimFins;
      case 'swim_paddles':
        return l10n.dfEqSwimPaddles;
      case 'skates':
        return l10n.dfEqSkates;
      case 'cones':
        return l10n.dfEqCones;
      default:
        return FitnessContractMappers.cleanSlugLabel(slug);
    }
  }

  static String goalLabel(AppLocalizations l10n, String phrase) {
    switch (phrase) {
      case 'Losing weight':
        return l10n.dfGoalLosingWeight;
      case 'Burning body fat':
        return l10n.dfGoalBurningBodyFat;
      case 'Reducing body fat percentage':
        return l10n.dfGoalReducingBodyFatPct;
      case 'Gaining muscle mass':
        return l10n.dfGoalGainingMuscleMass;
      case 'Increasing strength':
        return l10n.dfGoalIncreasingStrength;
      case 'Toning the body':
        return l10n.dfGoalToningBody;
      case 'Improving posture':
        return l10n.dfGoalImprovingPosture;
      case 'Improving balance':
        return l10n.dfGoalImprovingBalance;
      case 'Improving coordination':
        return l10n.dfGoalImprovingCoordination;
      case 'Increasing speed':
        return l10n.dfGoalIncreasingSpeed;
      case 'Improving agility':
        return l10n.dfGoalImprovingAgility;
      case 'Improving muscular endurance':
        return l10n.dfGoalImprovingMuscularEndurance;
      case 'Enhancing athletic performance':
        return l10n.dfGoalEnhancingAthleticPerformance;
      case 'Increasing energy and vitality':
        return l10n.dfGoalIncreasingEnergyVitality;
      case 'Improving performance in daily activities':
        return l10n.dfGoalImprovingDailyActivities;
      case 'Improving cardiovascular endurance':
        return l10n.dfGoalImprovingCardioEndurance;
      case 'Improving cardiovascular health':
        return l10n.dfGoalImprovingCardioHealth;
      case 'Strengthening bones':
        return l10n.dfGoalStrengtheningBones;
      case 'Strengthening joints':
        return l10n.dfGoalStrengtheningJoints;
      case 'Increasing body weight in a healthy way':
        return l10n.dfGoalHealthyWeightGain;
      case 'Improving body composition':
        return l10n.dfGoalImprovingBodyComposition;
      case 'Maintaining a healthy weight':
        return l10n.dfGoalMaintainingHealthyWeight;
      case 'Improving overall physical fitness':
        return l10n.dfGoalOverallPhysicalFitness;
      case 'Increasing flexibility':
        return l10n.dfGoalIncreasingFlexibility;
      case 'Improving joint mobility':
        return l10n.dfGoalImprovingJointMobility;
      case 'Improving sleep quality':
        return l10n.dfGoalImprovingSleepQuality;
      case 'Reducing stress and anxiety':
        return l10n.dfGoalReducingStressAnxiety;
      case 'Regaining physical fitness':
        return l10n.dfGoalRegainingPhysicalFitness;
      case 'Preventing injuries':
        return l10n.dfGoalPreventingInjuries;
      case 'Rehabilitating after an injury':
        return l10n.dfGoalRehabAfterInjury;
      case 'Improving metabolic health':
        return l10n.dfGoalImprovingMetabolicHealth;
      case 'Increasing aerobic capacity':
        return l10n.dfGoalIncreasingAerobicCapacity;
      case 'Increasing muscular power':
        return l10n.dfGoalIncreasingMuscularPower;
      case 'Improving core stability and strength':
        return l10n.dfGoalCoreStabilityStrength;
      case 'Correcting muscle imbalances and movement dysfunctions':
        return l10n.dfGoalCorrectingImbalances;
      case 'Reducing fall risk':
        return l10n.dfGoalReducingFallRisk;
      case 'Reducing sedentary behavior':
        return l10n.dfGoalReducingSedentary;
      default:
        return phrase;
    }
  }
}
