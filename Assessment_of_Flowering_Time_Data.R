# Legends
legends<-c("A","B","C","D","E","F","G","H","I")

# Increment
increment<-0

# Start list of plots
list_plots<-list()

# Start output files
cat("Stationarity and white noise test",file=paste(output_dir,paste("Auto_Arima_Results.png",sep=""),sep=""),append=FALSE)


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

    # Concatenate title    
    title=paste("Ljung-Box ",paste("X-squared =",round(box.test$statistic,3)), paste("df = ",box.test$parameter), paste("df = ",box.test$parameter), paste("p-value = ",round(box.test$p.value,3)),sep=", ")  

    # Print main title
    main_title<-paste("Residuals",title, var,sep= " ")

    # Print values
    print(main_title)

    # Start output files
    cat(main_title,file=paste(output_dir,paste("Auto_Arima_Results.png",sep=""),sep=""),append=FALSE)

    # Add plot for forecast    
    p5<- autoplot(forecast_result_sub, xlab = "time", ylab = var, main = var)+ theme_bw() + ggtitle(paste(paste(legends[increment],") ",sep=""),paste(var,sep=" "),sep=""))+ geom_point(data=df_data, aes(x=Time, y=values)) + theme(legend.position='bottom') + ylab(var)
    
    list_plots[[var]]<-p5
    ##########################################################################################
}

# bwplot               
png(filename=paste(output_dir,paste("Flowering_Time_Arima_Simulations.png",sep=""),sep=""), width = 20, height = 20, res=600, units = "cm")
    # Plot the forecast
    ggarrange(list_plots[[1]],list_plots[[2]],list_plots[[3]],list_plots[[4]],list_plots[[5]],list_plots[[6]],list_plots[[7]],list_plots[[8]], ncol=3, nrow=3, common.legend = TRUE, legend="bottom")
dev.off()
