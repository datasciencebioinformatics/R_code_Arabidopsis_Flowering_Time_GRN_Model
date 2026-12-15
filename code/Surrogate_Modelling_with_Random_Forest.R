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


# Start a data.frame with the name of the variable, the time, the value of AP1, the value of the variable, and the precitions for the variable
df_results<-data.frame(var=c(), time=c(), AP1_expr=c(),var_expr_data=c(),var_expr_pred=c() )

# List to store the models
trainned_rf_models    <-list()

# For each variable 
for (variable in c("AGL24", "SOC1", "LFY", "SVP", "FLC", "FT", "FD"))
{
    # Set formula for predicting the variable in function of Q
    Formula_variable_versus_n<-as.formula(paste(variable," ~ AP1",sep=""))

    # Set random forest morel
    model_variable_versus_n       <- train(Formula_variable_versus_n, data = t(xkData), method = "rf" )               # rf

    # Store the trained model
    trainned_rf_models[[variable]]    <-model_variable_versus_n    

    # Predict the value of each variable from AP1
    rf_variable_versus_prediction    <-predict(model_variable_versus_n , t(xkData))

    # Add results to table
    df_results<-rbind(df_results, data.frame(var=variable,time=1:length(rf_variable_versus_prediction),AP1_expr=xkData["AP1",],var_expr_data=xkData[variable,],var_expr_pred=rf_variable_versus_prediction))
    
}


