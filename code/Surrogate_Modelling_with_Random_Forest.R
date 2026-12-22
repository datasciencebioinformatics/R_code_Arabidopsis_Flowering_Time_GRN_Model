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

# Start data.frame
df_predictions<-data.frame(variable=c(), mtry=c(), RMSE=c(), Rsquared=c(), MAE=c(), RMSESD=c(), RsquaredSD=c(), MAESD=c())

# For each variable 
for (variable in c("AGL24", "SOC1", "LFY", "SVP", "FLC", "FT", "FD"))
{
    # Set formula for predicting the variable in function of Q
    Formula_variable_versus_n<-as.formula(paste(variable," ~ AP1",sep=""))

    # Set random forest morel
    model_variable_versus_n       <- train(Formula_variable_versus_n, data = t(xkData), method = "rf" )               # rf

    # Add results to table
    df_predictions<-rbind(df_predictions, data.frame(variable=variable, mtry=round(model_variable_versus_n$results["mtry"],3), RMSE=round(model_variable_versus_n$results["RMSE"],3), Rsquared=round(model_variable_versus_n$results["Rsquared"],3), MAE=round(model_variable_versus_n$results["MAE"],3), RMSESD=round(model_variable_versus_n$results["RMSESD"],3), RsquaredSD=round(model_variable_versus_n$results["RsquaredSD"],3), MAESD=round(model_variable_versus_n$results["MAESD"],3)))

    # Store the trained model
    trainned_rf_models[[variable]]    <-model_variable_versus_n        

    # Predict the value of each variable from AP1
    rf_variable_versus_prediction    <-predict(model_variable_versus_n , t(xkData))
    
    # Add results to table
    df_results<-rbind(df_results, data.frame(var=variable,time=1:length(rf_variable_versus_prediction),AP1_expr=xkData["AP1",],var_expr_data=xkData[variable,],var_expr_pred=rf_variable_versus_prediction))  
}
# Add AP1
df_results<-rbind(df_results,data.frame(var="AP1", time=1:13, AP1_expr=NA,var_expr_data=xkData["AP1",],var_expr_pred=NA ))

# Rename collumns
colnames(df_results)[4]<-"data"
colnames(df_results)[5]<-"simulated"

# Melt the data
melt_df_results<-melt(df_results,id.vars=c("var", "time"))

# Remove data with variable=AP1_expr
melt_df_results<-na.omit(melt_df_results[melt_df_results$variable!="AP1_expr",])

# Re-order factors
melt_df_results$var <- factor(melt_df_results$var, levels = c("AP1","AGL24",  "FD", "FLC", "FT", "LFY", "SOC1", "SVP"))

# Save plots
p<-ggplot(melt_df_results, aes(time, value, group = variable, color=variable, linetype =variable)) + geom_line() + facet_wrap(~var, scale="free",ncol=3) + theme_bw() + xlab("Time-point")+ylab("expression (nM)") + scale_x_continuous( breaks = 1:13) + scale_colour_manual(values = c("black", "red"))

# Save plot
png(filename=paste(output_dir,paste("Flowering_Time_Surrogate_Models.png",sep=""),sep=""), width = 20, height = 20, res=600, units = "cm")  
  # Plot the OOB errors
  p
dev.off()

# Save table to file
write.xlsx(df_predictions, paste(output_dir,paste("Flowering_Time_RF_predictions.xlsx",sep=""),sep=""))



