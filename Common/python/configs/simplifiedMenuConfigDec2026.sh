#!/bin/bash

#updated bash script on 13th of December 2026 for timing studies (bettina)
#changed to new MC samples (Fall26 instead of Spring24) and new geometry D128 (instead of D110)
#conditions update?
#add processmodifier for mtd

#running -- as per L1T instructions
#cmsDriver.py -s L1TrackTrigger,L1,L1P2GT\
# --processName L1TReRun\
# --conditions auto:phase2_realistic_T35\
# --geometry ExtendedRun4D128\
# --era Phase2C26I13M9 \
# --eventcontent FEVTDEBUGHLT --datatier GEN-SIM-DIGI-RAW\
# --customise SLHCUpgradeSimulations/Configuration/aging.customise_aging_1000,Configuration/DataProcessing/Utils.addMonitoring,L1Trigger/Configuration/customisePhase2TTOn110.customisePhase2TTOn110\
# --filein /store/mc/Phase2Fall26DIGI/DYToLL_M-10To50_TuneCP5_14TeV-pythia8/GEN-SIM-DIGI-RAW/DIGI_200X_mcRun4_realistic_v1-v1/2810000/0068e6ed-3ba9-4c26-8788-d947614fd9d9.root\
# --fileout file:L1TReRun.root\
# --python_filename rerunL1_cfg.py\
# --mc -n 10 --nThreads 1


#old way for simplified menu
#cmsDriver.py Phase2 -s L1,L1TrackTrigger \
#--conditions auto:phase2_realistic_T35 \
#--geometry ExtendedRun4D110 \
#--era Phase2C17I13M9 \
#--eventcontent FEVTDEBUGHLT \
#--datatier GEN-SIM-DIGI-RAW-MINIAOD \
#--customise SLHCUpgradeSimulations/Configuration/aging.customise_aging_1000,Configuration/DataProcessing/Utils.addMonitoring,L1Trigger/Configuration/customisePhase2FEVTDEBUGHLT.customisePhase2FEVTDEBUGHLT,L1Trigger/Configuration/customisePhase2TTOn110.customisePhase2TTOn110 \
#--filein /store/mc/Phase2Spring24DIGIRECOMiniAOD/TT_TuneCP5_14TeV-powheg-pythia8/GEN-SIM-DIGI-RAW-MINIAOD/PU200_AllTP_140X_mcRun4_realistic_v4-v1/2560000/11d1f6f0-5f03-421e-90c7-b5815197fc85.root \
#--fileout file:output_Phase2_L1T.root \
#--python_filename rerunL1_cfg.py \
#--inputCommands="keep *, drop l1tPFJets_*_*_*, drop l1tTrackerMuons_l1tTkMuonsGmt*_*_HLT" \
#--outputCommands="drop l1tTrackerMuons_l1tTkMuonsGmt*_*_HLT" \
#--mc \
#-n 1 --nThreads 1


#cmsDriver.py Phase2 -s L1P2GT,HLT:75e33 --processName=HLTX \
#--conditions auto:phase2_realistic_T35 \
#--geometry ExtendedRun4D110 \
#--era Phase2C17I13M9 \
#--eventcontent FEVTDEBUGHLT \
#--customise SLHCUpgradeSimulations/Configuration/aging.customise_aging_1000 \
#--filein file:output_Phase2_L1T.root \
#--inputCommands='keep *, drop *_hlt*_*_HLT, drop triggerTriggerFilterObjectWithRefs_l1t*_*_HLT' \
#--mc \
#-n 1 --nThreads 1



#----------------------#
# LEVEL-1 TRIGGER STEP #
#----------------------#
# UPDATED WAY FOR SIMPLIFIED MENU (bettina, 14.12.2026)
# updated: geometry (from D110 to D128), customiser (add mtd_at_hlt), sample (file from new campagin), era (from Phase2C17I13M9 to Phase2C26I13M9)
# question: what is this customisePhase2TTOn110 in the customise argument?
cmsDriver.py Phase2 -s L1,L1TrackTrigger \
	--conditions auto:phase2_realistic_T35 \
	--geometry ExtendedRun4D128 \
	--era Phase2C26I13M9 \
	--eventcontent FEVTDEBUGHLT \
	--datatier GEN-SIM-DIGI-RAW-MINIAOD \
	--customise SLHCUpgradeSimulations/Configuration/aging.customise_aging_1000,Configuration/DataProcessing/Utils.addMonitoring,L1Trigger/Configuration/customisePhase2FEVTDEBUGHLT.customisePhase2FEVTDEBUGHLT,L1Trigger/Configuration/customisePhase2TTOn110.customisePhase2TTOn110 \
	--filein /store/mc/Phase2Fall26DIGI/TT_TuneCP5_14TeV-powheg-pythia8/GEN-SIM-DIGI-RAW/PU200_200X_mcRun4_realistic_v1-v3/2520000/6f6e4a17-7450-4779-ad51-fc78acf254ab.root \
	--fileout file:output_Phase2_L1T.root \
	--python_filename rerunL1_cfg.py \
	--inputCommands="keep *, drop l1tPFJets_*_*_*, drop l1tTrackerMuons_l1tTkMuonsGmt*_*_HLT" \
	--outputCommands="drop l1tTrackerMuons_l1tTkMuonsGmt*_*_HLT" \
	--mc \
	-n 1 --nThreads 1


#-------------------------#
# HIGH-LEVEL TRIGGER STEP #
#-------------------------#
# Updated the same things as in L1T step: geometry, era.
# NEW: added --procModifiers mtd_at_hlt  \
cmsDriver.py Phase2 -s L1P2GT,HLT:75e33 --processName=HLTX \
	--conditions auto:phase2_realistic_T35 \
	--geometry ExtendedRun4D128 \
	--era Phase2C26I13M9 \
	--procModifiers mtd_at_hlt  \
	--eventcontent FEVTDEBUGHLT \
	--customise SLHCUpgradeSimulations/Configuration/aging.customise_aging_1000 \
	--filein file:output_Phase2_L1T.root \
	--inputCommands='keep *, drop *_hlt*_*_HLT, drop triggerTriggerFilterObjectWithRefs_l1t*_*_HLT' \
	--mc \
	-n 1 --nThreads 1

# Test it runs
#edmConfigDump Phase2_L1P2GT_HLT.py > HLT_75e33_D110_cfg.py
#edmConfigDump Phase2_L1P2GT_HLT.py > HLT_75e33_D128_cfg.py
edmConfigDump Phase2_L1P2GT_HLT.py > HLT_75e33_D128_mtd_cfg.py


# Test it runs
#cmsRun HLT_75e33_D110_cfg.py
#cmsRun HLT_75e33_D128_cfg.py
cmsRun HLT_75e33_D128_mtd_cfg.py



