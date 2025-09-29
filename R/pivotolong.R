#' Pivot WB data from wide to long format
#'
#' This function called [pivot_longer()](https://tidyr.tidyverse.org/reference/pivot_longer.html) to convert the
#' World Bank data from wide to long format.
#'
#' @param data A data frame in wide format with years as columns (e.g., maternal_mortality)
#' @param value_name A string specifying the name of the value column in the long format (e.g., "matmor")
#' @export
#' @examples
#' library(tidyverse)
#' data(maternal_mortality)
#' data_long <- pivotolong(maternal_mortality, "matmor")
#' data_long

pivotolong <- function(data, value_name){
  data_long <- data %>% pivot_longer(
    cols = starts_with("X"),
    names_to = "year",
    values_to = value_name,
    names_prefix = "X",
    names_transform = list(year = as.numeric)
  ) %>% select(iso, year, all_of(value_name))
  return(data_long)
}
