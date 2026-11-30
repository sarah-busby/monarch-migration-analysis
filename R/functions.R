# Read NOAA temperature summary CSVs and add `year` column
read_noaa_avg_temp <- function(file_name){
    avg_t <- read_csv(here::here("data", file_name), skip = 2) |> 
        mutate(Date = lubridate::ymd(paste0(Date, "01"))) |> 
        mutate(year = lubridate::year(Date)) |> 
        rename(avg_temp = Value) |> 
        select(c("avg_temp", "year"))
    return(avg_t)
}

# Calculate date of migration midpoint per year
calculate_midpoint <- function(monarch_obs_data){
    # Caclulate midpoint count for each year
    midpoint_summ <- monarch_obs_data |> 
        summarize(total_count = sum(count, na.rm=TRUE), .by = year) |> 
        mutate(midpoint_count = total_count/2)

    # Calculate midpoint date of migration
    midpoint_dates <- monarch_obs_data |> 
        left_join(midpoint_summ, by = "year") |> 
        group_by(year) |> 
        mutate(cum_count = cumsum(count)) |> 
        filter(cum_count >= midpoint_count) |> # Find date where half of monarchs have migrated
        slice_head(n=1)
    return(midpoint_dates)
}

# Add temperature summary data to midpoint dates
add_temp <- function (midpoint_df, temp_data){
    midpoint_temp <- left_join(midpoint_df, temp_data, by = "year")
    return(midpoint_temp)
}
