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

# simulate each variable in function of n
# Start df with the results
df_predicted_results    <-data.frame(Time=c(),Value=c(),variable=c())

# Store results to comput corerelation
df_results_n<-data.frame(Variable=c(),Observed=c(),Predicted=c(),Method=c())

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
      
    # Calculate predictions
    rf_variable_versus_prediction    <-predict(model_variable_versus_n , t(xkData))
    
    # Add results of the variable
    df_predicted_results<-rbind(df_predicted_results,data.frame(Time=1:13,value=rf_variable_versus_prediction,variable=variable))
    #############################################################################################
    # Compute the most basic. Correlation betweenn predictions and measured (testing set).
    # Add accuracy statistics and confusion matrix. 
    df_results_n<-rbind(df_results_n,data.frame(Variable=variable,Observed=xkData[variable,],Predicted=rf_variable_versus_prediction,Method="rf"))
    #############################################################################################
}
# Rownmaes
rownames(df_predictions)<-df_predictions$variable

