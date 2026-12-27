\name{payback_years}
\alias{payback_years}
\title{Years until a more efficient model pays for itself}
\description{Years until a more efficient model pays for itself.}
\usage{
payback_years(extra_price, yearly_saving)
}
\arguments{
\item{extra_price}{How much more the efficient model costs.}
\item{yearly_saving}{Money saved in a year.}
}
\value{Number of years, or \code{NA} when nothing is saved.}
\examples{
payback_years(120, 40)
}
