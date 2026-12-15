# Surrogate Modelling for the Arabidopsis Flowering Time Gene Regulatory Network
**Data paper:**
_A Quantitative and Dynamic Model of the Arabidopsis Flowering Time Gene Regulatory Network_
_Felipe Leal Valentim,Simon van Mourik,David Posé,Min C. Kim,Markus Schmid,Roeland C. H. J. van Ham,Marco Busscher,Gabino F. Sanchez-Perez,Jaap Molenaar,Gerco C. Angenent,Richard G. H. Immink,Aalt D. J. van Dijk _
_Published: February 26, 2015_
_https://doi.org/10.1371/journal.pone.0116973_

It makes no sense today to use only ordinary differential equations as it was done in the source paper in 2015. Threfore, I used surrogate models for the expression of the genes in function of AP1, while setting AP1 as the target model. This enables the simulation of AP1 when the expression of any of the other genes (AGL24, SOC1, LFY, SVP, FLC, FT,FD) change. 

![description](images/Flowring_Time_Simulations.png)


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

There must be noted that no replicate of the data was considered, instead only the mean of the gene expression.

![description](images/Flowering_Time_Data.png)

## 2- Surrogate Modelling with Random Forest
source(paste(project_folder,"/code/Surrogate_Modelling_with_Random_Forest.R",sep=""))

It is quite straightforward to test various machine learning methods in addition to random forests. The results, furthermore, illustrate that the surrogate model is used to picture a specific state of the gene regulatory network. The example below demonstrates the state of the gene regulatory network when a simulated decline of AP1 is provided as input to the trained models.


![description](images/Flowering_Time_Surrogate_Models.png)

## 2- Model Simulations
source(paste(project_folder,"/code/Model_Simulations_Random_Forest.R",sep=""))

![description](images/Flowering_Time_Simulation_Results.png)

In spite the factor there are no replicates, the results induce us to want to see a repressive relationship betweem FT and AP1.



