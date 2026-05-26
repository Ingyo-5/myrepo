#!/bin/sh

echo -n "파일/디렉토리 이름 입력 [enter]: "
read file

if [ ! -e "$file" ] && [ ! -L "$file" ]; then
	echo "${file}은 존재하지 않습니다."
	exit 1
fi

if [ -L "$file" ]; then
    echo "${file}은(는) 심볼릭링크 입니다."
elif [ -d "$file" ]; then
    echo "${file}은(는) 디렉토리 입니다."
elif [ -c "$file" ]; then
    echo "${file}은(는) 문자장치 입니다."
elif [ -b "$file" ]; then
    echo "${file}은(는) 블록장치 입니다."
elif [ -p "$file" ]; then
    echo "${file}은(는) 파이프 입니다."
elif [ -S "$file" ]; then
    echo "${file}은(는) 소켓 입니다."
elif [ -f "$file" ]; then
    echo "${file}은(는) 보통파일 입니다."
else
    echo "${file}은(는) 알 수 없는 유형 입니다."
fi
