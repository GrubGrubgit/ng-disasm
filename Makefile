.RECIPEPREFIX = >
all: rebuild

rebuild:
> sh tools/rebuild.sh

survey:
> sh tools/survey.sh

clean:
> rm -f ../work/banks-ng*/prg*_auto.s ../work/banks-ng*/prg*_auto.o ../work/banks-ng*/prg*_auto.bin ../work/banks-ng*/prg*.entries ../work/banks-ng*/fixed_entries.txt ../work/banks-ng*/bank7_entries.txt ../work/rebuilt-$SUF.nes ../work/rebuild-$SUF.log
