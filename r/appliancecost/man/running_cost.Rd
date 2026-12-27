\name{running_cost}
\alias{running_cost}
\title{Energy and cost by period}
\description{Energy and cost by period.}
\usage{
running_cost(kwh_per_day, price, days_per_week = 7)
}
\arguments{
\item{kwh_per_day}{Energy in kWh on a day of use.}
\item{price}{Price of one kWh.}
\item{days_per_week}{Days of use a week.}
}
\value{A data frame with the columns \code{period}, \code{kwh} and \code{cost}. The day row is a day of use; the month is one twelfth of a year.}
\examples{
running_cost(energy_kwh(1500, 2), price = 0.25)
}
