deflection.png: deflection.tex
	pdflatex -shell-escape deflection.tex
	pdfcrop deflection.pdf
	convert -density 300 deflection-crop.pdf deflection.png

backpressure.png: backpressure.tex
	pdflatex -shell-escape backpressure.tex
	pdfcrop backpressure.pdf
	convert -density 300 backpressure-crop.pdf backpressure.png

credits.png: credits.tex
	pdflatex -shell-escape credits.tex
	pdfcrop credits.pdf
	convert -density 300 credits-crop.pdf credits.png
