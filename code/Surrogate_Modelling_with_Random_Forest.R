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
df_results<-data.frame(var=c(), time=c(), up_expr=c(),down_expr=c() )


# For each variable 
for (variable in c("AGL24", "SOC1", "LFY", "SVP", "FLC", "FT", "FD"))
{
    # Store the trained model
    model_variable_versus_n<-trainned_rf_models[[variable]]  

    # Predict the value of each variable from AP1
    rf_variable_versus_prediction_down    <-predict(model_variable_versus_n , data.frame(AP1=xkData["AP1",]*0))
    rf_variable_versus_prediction_up     <-predict(model_variable_versus_n , data.frame(AP1=rep(max(xkData["AP1",]),13)))

    # Add results to table
    df_results<-rbind(df_results, data.frame(var=variable,time=1:length(rf_variable_versus_prediction),up_expr=rf_variable_versus_prediction_up,down_expr=rf_variable_versus_prediction_down))    
}
# Add AP1
df_results<-rbind(df_results,data.frame(var="AP1", time=1:13, up_expr=rep(max(xkData["AP1",]),13),down_expr=xkData["AP1",]*0))

# Rename collumns
colnames(df_results)[3]<-"up-regulation"
colnames(df_results)[4]<-"down-regulation"

# Melt the data
melt_df_results<-melt(df_results,id.vars=c("var", "time"))

# Re-order factors
melt_df_results$var <- factor(melt_df_results$var, levels = c("AP1","AGL24",  "FD", "FLC", "FT", "LFY", "SOC1", "SVP"))

# Save plots
p<-ggplot(melt_df_results, aes(time, value, group = variable, color=variable, linetype =variable)) + geom_line() + facet_wrap(~var, scale="free",ncol=3) + theme_bw() + xlab("Time-point")+ylab("expression (nM)") + scale_x_continuous( breaks = 1:13) + scale_colour_manual(values = c("black", "red"))

# Save plot
png(filename=paste(output_dir,paste("Flowering_Time_Surrogate_Models.png",sep=""),sep=""), width = 20, height = 20, res=600, units = "cm")  
  # Plot the OOB errors
  p
dev.off()



