Notes for extensions.txt (draft)

----------------------------------------------------------------------

Code

	usCode/smoke.R: logistic regression, sex*age, two scales, centering vs population average

	usCode/fishTanks.R: tankSD is currently 0; needs a coverage loop for the virtual lecture

	usCode/rodentSex.R: rodent sex ratio by plot, binomial vs quasibinomial; GLMM commented out at the end

		Aggregate F/M by plot_id; krat = any kangaroo-rat exclosure

----------------------------------------------------------------------

To think about

	Population-level main effect: emphasize log-odds (CI for free) or probability (needs new machinery for a CI)?

	fishTanks uses diet (algae/insects) in the code; the slides say "diet"

	Rodent caveats: recaptures, plot treatments changed over the years

	Does the "Other links" (Poisson) slide earn its place?

	Possible cuts if too long: Why log odds?, Interactions and scale, Other links, Putting it together

	Virtual supplement: smoke.R walk-through, fishTanks coverage, rodent quasibinomial
