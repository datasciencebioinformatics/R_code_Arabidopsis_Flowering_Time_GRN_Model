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


t <- seq(0, 12, by = 1)
y0 <- max(xkData["AP1",])
k <- 0.3

y <- y0 * exp(-k * t)


# Start a data.frame with the name of the variable, the time, the value of AP1, the value of the variable, and the precitions for the variable
df_results<-data.frame(var=c(), time=c(), expr=c(),type=c())


# For each variable 
for (variable in c("AGL24", "SOC1", "LFY", "SVP", "FLC", "FT", "FD"))
{
    # Store the trained model
    model_variable_versus_n<-trainned_rf_models[[variable]]  

    # Predict the value of each variable from AP1
    rf_variable_versus_prediction_up    <-predict(model_variable_versus_n , data.frame(AP1=y))

    # Add results to table
    df_results<-rbind(df_results, data.frame(var=variable,time=1:length(rf_variable_versus_prediction),expr=rf_variable_versus_prediction_up, type="down-regulated"))      
}
# Add AP
df_results<-rbind(df_results,data.frame(var="AP1", time=1:13, expr=y, type="down-regulated"))

# Melt data
melt_data<-cbind(melt(xkData),type="data")

# Set colnames
colnames(melt_data)<-colnames(df_results)

# Add results
df_results<-rbind(df_results,melt_data)


# Melt the data
melt_df_results<-melt(df_results,id.vars=c("var", "time","type"))

# Rermove empty collumn
melt_df_results<-melt_df_results[,c(1,2,3,5)]

# Re-order factors
melt_df_results$var <- factor(melt_df_results$var, levels = c("AP1","AGL24",  "FD", "FLC", "FT", "LFY", "SOC1", "SVP"))

# Save plots
p<-ggplot(melt_df_results, aes(time, value, group = type, color=type, linetype =type)) + geom_line() + facet_wrap(~var, scale="free",ncol=3) + theme_bw() + xlab("Time-point")+ylab("expression (nM)") + scale_x_continuous( breaks = 1:13) + scale_colour_manual(values = c("black", "blue"))

# Save plot
png(filename=paste(output_dir,paste("Flowering_Time_Simulations.png",sep=""),sep=""), width = 20, height = 20, res=600, units = "cm")  
  # Plot the OOB errors
  p
dev.off()
