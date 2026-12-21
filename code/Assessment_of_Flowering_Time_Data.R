# Increment
increment<-0

# Start list of plots
list_plots<-list()

# Start output files
cat("Augmented Dickey-Fuller (ADF)",file=paste(output_dir,paste("Auto_Arima_Results.txt",sep=""),sep=""),append=FALSE)
cat(file=paste(output_dir,paste("Auto_Arima_Results.txt",sep=""),sep=""),"\n",append=TRUE)


#  For each gene
for (var in rownames(xkData))
{
    # Increment
    increment<-increment+1
  
    # Set the value to the data.frame
    time_series<-xkData[var,]

    # Convert the time series to a data frame
    # It is altready on a data.frame format
    # Check what frequency means in the ts means
    time_series_data_ts <- ts(time_series)

    #########################################################################################
    # turns best ARIMA model according to either AIC, AICc or BIC value.
    arima_model_sub <- forecast::auto.arima(time_series_data_ts)

    # Forecast 12 months ahead
    # Number of periods for forecasting.
    forecast_result_sub <- forecast::forecast(arima_model_sub, h = 5)

    # Take the timew-points
    time_points<-c(time_series,as.vector(data.frame(forecast_result_sub)[,1]))
  
  
    # Dataset inpunt
    df_data<-data.frame(Time=1:length(time_points),values=time_points, type="black")

    # Colour the forecast
    df_data[df_data$Time>length(time_series),"type"]<-"blue"

    # Ljung-Box test. 
    residuals <- residuals(arima_model_sub)
    
    # Perform Ljung-Box test
    box.test<-Box.test(residuals, lag = 1, type = "Ljung-Box")

    # Start output files
    cat(paste(var," : " ,"Dickey-Fuller=",round(adf.test(time_series)$statistic,3)," , ","p.pvalue=",round(adf.test(time_series)$p.value,3),sep=""),file=paste(output_dir,paste("Auto_Arima_Results.txt",sep=""),sep=""),append=TRUE)
    cat(file=paste(output_dir,paste("Auto_Arima_Results.txt",sep=""),sep=""),"\n",append=TRUE)

    # Add plot for forecast    
    p5<- autoplot(forecast_result_sub, xlab = "time", ylab = var, main = var)+ theme_bw() + ggtitle(paste(paste("","",sep=""),paste(var,sep=" "),sep=""))+ geom_point(data=df_data, aes(x=Time, y=values)) + theme(legend.position='bottom') + ylab(var)
    
    list_plots[[var]]<-p5
    ##########################################################################################
}

# bwplot               
png(filename=paste(output_dir,paste("Flowering_Time_Arima_Simulations.png",sep=""),sep=""), width = 20, height = 20, res=600, units = "cm")
    # Plot the forecast
    ggarrange(list_plots[[1]],list_plots[[2]],list_plots[[3]],list_plots[[4]],list_plots[[5]],list_plots[[6]],list_plots[[7]],list_plots[[8]], ncol=3, nrow=3, common.legend = TRUE, legend="bottom")
dev.off()

#########################################################################################
# Set output and input variable name
output_var  <-"AP1"
input_vars  <-rownames(xkData)[rownames(xkData)!=output_var]

# Start list of plots
list_plots<-list()


# For each input variable
for (input_var in input_vars)
{       
    # Crete plot 
    p1<-ggplot(data = data.frame(input=xkData[input_var,],output=xkData[output_var,]), mapping = aes(x = input, y = output)) +   geom_point(shape = 21, fill = "black", color = "white", size = 3) +  sm_statCorr(fit.params = list(color = "white", linetype = "dashed" )) + xlab(input_var) + ylab(output_var)

    # Star list of plots
    list_plots[[input_var]]<-p1
}

# bwplot               
png(filename=paste(output_dir,paste("Flowering_Time_Correlation.png",sep=""),sep=""), width = 20, height = 20, res=600, units = "cm")
    # Plot the forecast
    ggarrange(list_plots[[1]],list_plots[[2]],list_plots[[3]],list_plots[[4]],list_plots[[5]],list_plots[[6]],list_plots[[7]], ncol=3, nrow=3, common.legend = TRUE, legend="bottom")
dev.off()

#########################################################################################
# Classical decomposition with moving averages
# bwplot               
png(filename=paste(output_dir,paste("FT_Trend.png",sep=""),sep=""), width = 10, height = 10, res=600, units = "cm")
    # Plot the forecast
    ggplot(data.frame(Time=1:13,FT=xkData["FT",]), aes(x = Time, y = FT)) +   geom_point() +  geom_smooth(method = "lm", se = FALSE, color="blue") + geom_smooth(method = "loess", se = FALSE, color = "red") + theme_bw()
dev.off()









