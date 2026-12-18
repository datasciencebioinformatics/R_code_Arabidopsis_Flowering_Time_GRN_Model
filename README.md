# Surrogate Modelling for the Arabidopsis Flowering Time Gene Regulatory Network

###########################################################################################
## 0- Pre-Processing
#### 0.1) Folder configuration
source("C:/Users/Felipe/Documents/GitHub/R_code_Arabidopsis_Flowering_Time_GRN_Model/code/pre_configuration/Project_Configuration.txt")

#### 0.2) Load R packages
source(paste(project_folder,"/code/pre_configuration/Load_R_packages.R",sep=""))

#### 0.3) Set fixed random seed 
set.seed(06042026)

#### 0.4) Set output folder according to version
source(paste(project_folder,"/code/pre_configuration/Version_Control.R",sep=""))
###########################################################################################
## 1- Load Flowering Time data
source(paste(project_folder,"/code/Load_Flowering_Time_Data.R",sep=""))

## 2- Assessment of the Flowering Time data
source(paste(project_folder,"/code/Assessment_of_Flowering_Time_Data.R",sep=""))
###########################################################################################
## 3- Surrogate Modelling with Random Forest
source(paste(project_folder,"/code/Surrogate_Modelling_with_Random_Forest.R",sep=""))

## 4- Model Simulations
source(paste(project_folder,"/code/Model_Simulations_Random_Forest.R",sep=""))


