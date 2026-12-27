\name{energy_kwh}
\alias{energy_kwh}
\title{Energy used by an appliance in a day}
\description{Energy used by an appliance in a day.}
\usage{
energy_kwh(watts, hours, duty = 100, quantity = 1)
}
\arguments{
\item{watts}{Rated power in watts.}
\item{hours}{Hours switched on in a day.}
\item{duty}{Share of that time the appliance really draws power, in percent.}
\item{quantity}{Number of appliances.}
}
\value{Energy in kWh a day.}
\examples{
energy_kwh(1500, 2)
}
