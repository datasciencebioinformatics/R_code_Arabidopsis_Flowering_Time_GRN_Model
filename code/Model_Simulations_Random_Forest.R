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


# Exponentioal decay
t <- seq(0, 13, by = 1)
y0 <- max(xkData["AP1",])
k <- 0.3
y_exp <- y0 * exp(-k * t)

# 1. Define the decreasing sigmoid function
sigmoid_reduction <- function(x, a, d, c, b) {
  d + (a - d) / (1 + exp(b * (x - c)))
}

# 2. Set parameters and x-axis sequence
x <- t #seq(0, 13, length.out = 13)
a <- 15   # Upper limit (start)
d <- 1    # Lower limit (end)
c <- 7.5    # Inflection point (midpoint)
b <- 1  # Decay rate / steepness

# 3. Calculate true curve and add Gaussian noise
y_true <- sigmoid_reduction(x, a = a, d = d, c = c, b = b)
y_sigmoid  <- y_true + rnorm(length(x), mean = 0, sd = 1)

# Simulated AP1
df_simulated_AP1<-data.frame(Time=0, Exp=y_exp, Sigm=y_sigmoid)


# Start a data.frame with the name of the variable, the time, the value of AP1, the value of the variable, and the precitions for the variable
df_results<-data.frame(var=c(), time=c(), expr=c(),type=c())


# For each variable 
for (variable in c("AGL24", "SOC1", "LFY", "SVP", "FLC", "FT", "FD"))
{   
    
    # Store the trained model
    model_variable_versus_n<-trainned_rf_models[[variable]]  

    # Predict the value of each variable from AP1
    rf_variable_versus_prediction_exp    <-predict(model_variable_versus_n , data.frame(AP1=df_simulated_AP1$Exp))
    rf_variable_versus_prediction_sig    <-predict(model_variable_versus_n , data.frame(AP1=df_simulated_AP1$Sigm))

    # Add results to table
    df_results<-rbind(df_results, data.frame(var=variable,time=1:length(rf_variable_versus_prediction_exp),expr=rf_variable_versus_prediction_exp, type="exponential reduction"))      
    df_results<-rbind(df_results, data.frame(var=variable,time=1:length(rf_variable_versus_prediction_sig),expr=rf_variable_versus_prediction_sig, type="sigmoid reduction"))      
}

# Add AP
df_results<-rbind(df_results,data.frame(var="AP1", time=t, expr=df_simulated_AP1$Exp, type="exponential reduction"))
df_results<-rbind(df_results,data.frame(var="AP1", time=t, expr=df_simulated_AP1$Sigm, type="sigmoid reduction"))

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
p<-ggplot(melt_df_results, aes(time, value, group = type, color=type, linetype =type)) + geom_line() + facet_wrap(~var, scale="free",ncol=3) + theme_bw() + xlab("Time-point")+ylab("expression (nM)") + scale_x_continuous( breaks = 1:13) + scale_colour_manual(values = c("black", "blue", "green"))

# Save plot
png(filename=paste(output_dir,paste("Flowering_Time_Simulations.png",sep=""),sep=""), width = 20, height = 20, res=600, units = "cm")  
  # Plot the OOB errors
  p
dev.off()
