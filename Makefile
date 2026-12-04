## This is usLectures (Biology 3SA)

current: target
-include target.mk
Ignore = target.mk

vim_session:
	bash -ic "vmt txt.format"

Sources += Makefile
## -include makestuff/perl.def
-include makestuff/python.def

######################################################################

## Announcements are in the us subdirectory of the space directory

## Lecture files

Sources += $(wildcard *.txt *.md)

notes.txt:

## intro.draft.pdf: intro.txt intro.draft.tex
## intro.final.pdf: intro.txt
## intro.handouts.pdf: intro.txt
## intro.complete.pdf: intro.txt
## intro.handouts.docx: intro.handouts.tex

## https://claude.ai/chat/3279e1c1-5044-4cf1-95e7-f61923080713
## prompts.draft.pdf: prompts.txt

######################################################################

## R.draft.pdf: R.txt R.draft.tex R.md
## R.final.pdf: R.txt
## R.handouts.pdf: R.txt
## R.complete.pdf: R.txt
## R.handouts.docx: R.handouts.tex

## mv R.merged R.txt ##

######################################################################

## data.draft.pdf: data.txt data.draft.tex data.md
## data.final.pdf: data.txt data.students.txt
## data.handouts.pdf: data.txt
## data.complete.pdf: data.txt
## data.handouts.docx: data.handouts.tex

#### No intermediate files
#### Check, commit, and merge back into main text!
#### Use OLDANS to mark Answers we've gone past (then change back)

## data.merged: data.txt data.students.txt
## diff data.merged data.txt

## cp data.merged data.txt ##

######################################################################

## philosophy.draft.pdf: philosophy.txt philosophy.draft.tex 
## philosophy.draft.pdf: philosophy.txt philosophy.md
## philosophy.draft.pdf: philosophy.txt philosophy.students.txt
## philosophy.final.pdf: philosophy.txt philosophy.students.txt
## philosophy.handouts.pdf: philosophy.txt
## philosophy.complete.pdf: philosophy.txt
## philosophy.handouts.docx: philosophy.handouts.tex

## Need to do merging in one step; merged is ignored
## Could probably use merged.txt
## philosophy.merged: philosophy.txt philosophy.students.txt
## mv -f philosophy.merged philosophy.txt ##

######################################################################

## linear.draft.pdf: linear.txt linear.md
## linear.draft.pdf: linear.txt linear.students.txt
## linear.draft.pdf: linear.txt linear.draft.tex 
## linear.final.pdf: linear.txt linear.students.txt
## linear.handouts.pdf: linear.txt
## linear.complete.pdf: linear.txt
## linear.handouts.docx: linear.handouts.tex

## linear.merged: linear.txt linear.students.txt
## mv -f linear.merged linear.txt ##

pardirs += statsTalks

######################################################################

## practice.draft.pdf: practice.txt practice.md
## practice.draft.pdf: practice.txt practice.students.txt
## practice.draft.pdf: practice.txt practice.draft.tex 
## practice.final.pdf: practice.txt practice.students.txt
## practice.handouts.pdf: practice.txt
## practice.complete.pdf: practice.txt
## practice.handouts.docx: practice.handouts.tex

practice.merged: practice.txt practice.students.txt
## diff practice.merged practice.txt ##
## mv -f practice.merged practice.txt ##

######################################################################

## This was an attempt to fit glms and random effects into a single, very-short unit
## De-conflate -- treat REs as an alternative way of controlling
## Link to splines and mgcv!
## extensions.draft.pdf: extensions.txt extensions.md
## extensions.draft.pdf: extensions.txt extensions.students.txt
## extensions.draft.pdf: extensions.txt extensions.draft.tex 
## extensions.final.pdf: extensions.txt extensions.students.txt
## extensions.handouts.pdf: extensions.txt
## extensions.complete.pdf: extensions.txt
## extensions.handouts.docx: extensions.handouts.tex

## extensions.merged: extensions.txt extensions.students.txt

## mv -f extensions.merged extensions.txt ##

######################################################################

## generalized.draft.pdf: generalized.txt generalized.md
## generalized.draft.pdf: generalized.txt generalized.draft.tex 
## generalized.final.pdf: generalized.txt generalized.students.txt
## generalized.handouts.pdf: generalized.txt
## generalized.complete.pdf: generalized.txt
## generalized.handouts.docx: generalized.handouts.tex

## generalized.merged: generalized.txt generalized.students.txt

## mv -f generalized.merged generalized.txt ##

######################################################################

## Prep an interactive slides file
%.students.txt: | %.txt
	cat $| | perl -00 -ne 'print unless /ANS/' | cat -s > $@

## studMerge.md # Included claude prompt and notes.
## Once the students file is merged, it shouldn't be needed anymore!
Ignore += $(wildcard *.merged)
%.merged: %.txt %.students.txt studMerge.py
	$(PITH)
	git rm $(word 2, $^) || $(RM) $(word 2, $^)

######################################################################

pardirs += lecturePix jdStats

hotdirs += jdStats

Ignore += $(pardirs)

######################################################################

## Lecture formatting
## Script is talkdir/lect.pl
## Current rules are in talkdir/txt.format _and_
Sources += local.txt.format

## Copyright notice
Sources += copy.tex

## Directory-specific latex commands
## Sources += localcomm.tex

######################################################################

## Template: ../../undergrad/avenueQuiz.csv

## avenue quiz dev 2026 Sep 05 (Sat)
## Deleting older saquiz now. 2026 Oct 02 (Fri)

######################################################################

## New quiz framework
Sources += $(wildcard *.quiz)

## baseline.aq.csv: baseline.quiz ## Ported, not used yet
## test.aq.csv: test.quiz avenueQuiz.py avenueQuiz.md
## R.aq.csv: R.quiz avenueQuiz.py avenueQuiz.md

## For frequentism, more philosophy to come, maybe
## freq.aq.csv: freq.quiz

## linear.aq.csv: linear.quiz
## linear.quiz.html: linear.quiz

## fitting.aq.csv: fitting.quiz ## another linear quiz
## fitting.quiz.html: fitting.quiz

## multi.aq.csv: multi.quiz ## another linear quiz
## multi.quiz.html: multi.quiz

## newlin.aq.csv: newlin.quiz  ## Not used yet
## newlin.quiz.html: newlin.quiz

## practice2.aq.csv: practice2.quiz ## midterm 2 practice
## practice2.quiz.html: practice2.quiz

## finalPractice.aq.csv: finalPractice.quiz ## final exam practice
## finalPractice.quiz.html: finalPractice.quiz

## Code
Sources += $(wildcard *.py)
Ignore += *.quiz.html
%.quiz.html: %.quiz quizHtml.py
	$(PITH)
Ignore += *.aq.csv
%.aq.csv: %.quiz avenueQuiz.py
	$(PITH)

######################################################################

Sources += $(wildcard *.gv)

## lungCapacity.gv.pdf: lungCapacity.gv

## Assignments assignments.md

## install.asn.md

## data.asn.md

## dplyr.asn.md

## plotting.asn.md

## projectIdeas.asn.md

## lm.asn.md

#### Project assignments
### Make project groups in usTests, I think
## groups.asn.md
## project.asn.md
## topic.asn.md
## analysis.asn.md
## report.asn.md
## presentation.asn.md
## peer.asn.md

######################################################################

## Graphviz

######################################################################

## lecturePix linking
## A bit of a sshow; done late at night I guess.

webLect/%: | webLect
	cd lecturePix/ && $(MAKE) webpix/$*

## Is there any need for a recipe here, probably not 2026 Sep 05 (Sat)
imgLect/%: | imgLect ;

Ignore += webLect imgLect
webLect: | lecturePix
	$(LNF) $|/webpix/ $@

imgLect: | lecturePix
	$(LNF) $|/my_images/ $@

######################################################################

## webpix

intro.html: intro.step

######################################################################

### Makestuff

Ignore += makestuff
msrepo = https://github.com/dushoff

Ignore += *.stamp
Makefile: makestuff03.stamp lecturePix02.stamp
makestuff%.stamp: | makestuff
	- $(RM) makestuff/*.stamp
	cd makestuff && $(MAKE) pull
	touch $@
lecturePix%.stamp: | lecturePix
	- $(RM) lecturePix/*.stamp
	cd lecturePix && $(MAKE) pullup
	touch $@
makestuff:
	git clone --depth 1 $(msrepo)/makestuff

-include makestuff/os.mk

-include makestuff/newtalk.mk
-include makestuff/graphviz.mk
-include makestuff/texj.mk
-include makestuff/webpix.mk
-include makestuff/mirror.mk
## -include makestuff/pipeR.mk
-include makestuff/hotcold.mk

-include makestuff/git.mk
-include makestuff/visual.mk
