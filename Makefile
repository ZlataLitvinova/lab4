all : dynarr_stat
dynarr_stat : main.o dynarray_stat.o dynarray.o
	g++ -static main.o dynarray_stat.o dynarray.o  -o  dynarr_stat.exe
main.o : main.cpp
	g++ -c main.cpp
dynarray_stat.o : dynarray_stat.cpp dynarray_stat.h
	g++ -c dynarray_stat.cpp
dynarray.o : dynarray.cpp dynarray.h
	g++ -c dynarray.cpp
