#!/bin/bash
# longest-word : find longest string in a file

# 인수가 남아있는 동안 계속 반복
while [ -n "$1" ]; do 
    # 해당 파일이 읽기 가능한지 확인
    if [ -r "$1" ]; then
        max_word=""
        max_len=0
        
        # strings 명령어로 파일 내의 인쇄 가능한 문자열들을 하나씩 가져옴
        for i in $(strings "$1"); do 
            # 단어의 길이를 계산 (파이프 '|' 추가 및 줄바꿈 문자를 제외하기 위해 -n 옵션 사용)
            len=$(echo -n "$i" | wc -c)
            
            # 현재 단어의 길이가 지금까지 찾은 최대 길이보다 길면 갱신
            if (( len > max_len )); then
                max_len=$len 
                max_word=$i    # 원본 코드의 $1(파일명) 대신 $i(단어)로 수정해야 정상 작동함
            fi
        done
        
        # 결과 출력
        echo "$1: '$max_word' ($max_len characters)"
    fi 
    
    # 다음 인수를 $1로 당겨옴
    shift
done

