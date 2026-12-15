# Simulations of Worn Components.
# First, construction of surrgorate models.
# Surrogate models
# AGL24 ~ AP1 
# SOC1 ~ AP1 
# LFY ~ AP1
# AP1 ~ AP1 
# SVP ~ AP1
# FLC ~ AP1
# FT ~ AP1
# FD ~ AP1 


# List to store the models
trainned_rf_models    <-list()

# Df to save prediction accuracy
df_predictions<-data.frame(variable=c(),RMSE=c(),Rsquared=c(),MAE=c(),correlation=c())

# For each variable 
for (variable in c("AGL24", "SOC1", "LFY", "SVP", "FLC", "FT", "FD"))
{
    # Set formula for predicting the variable in function of Q
    Formula_variable_versus_n<-as.formula(paste(variable," ~ AP1",sep=""))

    # Set random forest morel
    model_variable_versus_n       <- train(Formula_variable_versus_n, data = t(xkData), method = "rf" )               # rf

    # Store the trained model
    trainned_rf_models[[variable]]    <-model_variable_versus_n    
}


