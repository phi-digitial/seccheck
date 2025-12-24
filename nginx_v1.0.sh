#!/bin/sh

LANG=C
export LANG

alias ls=ls
#alias grep=/bin/grep

#################################################################################
# 변수 설정
#################################################################################
AP_STR="NginX"

HOST_NAME=`hostname`
DATE_STR=`date +%m%d`

RESULT_FILE=$HOST_NAME"_"$AP_STR"_"$DATE_STR".txt"

echo "***************************************************************************"				> $RESULT_FILE 2>&1
echo "*                                                                         *"				>>  $RESULT_FILE 2>&1
echo "*            NginX CCE(Common Configuration Enumeration) Check           *"				>>  $RESULT_FILE 2>&1
echo "*            Version : 1.0	                                            *"				>>  $RESULT_FILE 2>&1
echo "*                                                                         *"				>>  $RESULT_FILE 2>&1
echo "***************************************************************************"				>>  $RESULT_FILE 2>&1
echo " "													>>  $RESULT_FILE 2>&1
echo ""
echo ""
echo "################# NginX 점검 스크립트를 실행하겠습니다 ###################"
echo ""
echo ""
#################################################################################
# 시간 표시
#################################################################################
echo "<< 스크립트 실행 시간 >>" >> $RESULT_FILE 2>&1
echo "`date +%Y-%m-%d` `date +%X`" >> $RESULT_FILE 2>&1
echo "" >> $RESULT_FILE 2>&1

#################################################################################
# Linux Version Check
#################################################################################
echo "<< Linux Version >>" >> $RESULT_FILE 2>&1
uname -r >> $RESULT_FILE 2>&1
echo "" >> $RESULT_FILE 2>&1
cat /etc/*release* >> $RESULT_FILE 2>&1
echo "" >> $RESULT_FILE 2>&1

#################################################################################
# IP 설정 Check
#################################################################################
echo "<< IP 설정 확인 >>" >> $RESULT_FILE 2>&1
ifconfig -a >> $RESULT_FILE 2>&1
echo "" >> $RESULT_FILE 2>&1

#################################################################################
# 진단 스크립트 시작
#################################################################################

echo "1. NginX 설치 디렉토리를 입력해주세요."
while true
do 
   read nginx
   if [ $nginx ]
      then
         if [ -d $nginx ]
            then 
				break
            else
				echo "입력하신 디렉토리가 존재하지 않습니다. 다시 입력해주세요."
				echo ""
         fi
    else
         echo "잘못 입력하셨습니다. 다시 입력해주세요."
         echo ""
   fi
done

		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-01] 설정파일 권한 설정  " >> $RESULT_FILE 2>&1
		echo "[Check] 웹 서버 설정 파일 권한을 확인 " >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "cat $nginx/conf/nginx.conf">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep "User" >> $RESULT_FILE 2>&1
		echo "" >>$RESULT_FILE 2>&1
		
		echo "#ls -al $nginx/conf/sites-enabled/*">> $RESULT_FILE 2>&1
		ls -al $nginx/conf/sites-enabled/* >>$RESULT_FILE 2>&1

		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
## /NX-01

		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-02] 디렉터리 리스팅 제거  " >> $RESULT_FILE 2>&1
		echo "[Check] 디렉터리 리스팅 기능을 사용하는지 확인 사용 금지 " >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/nginx.conf | grep 'autoindex'">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep 'autoindex' >> RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1

		echo "#cat $nginx/conf/sites-enabled/* | grep 'autoindex'" >>$RESULT_FILE 2>&1
		cat $nginx/conf/sites-enabled/* | grep 'autoindex' >>$RESULT_FILE 2>&1

		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
## /NX-02

		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-03] 링크 사용금지  " >> $RESULT_FILE 2>&1
		echo "[Check] 심볼릭 링크, aliases 사용을 제한한 경우 양호" >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/nginx.conf | grep 'disable_symlinks'">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep 'disable_symlinks'>> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/sites-enabled/* | grep 'disable_symlinks'" >>$RESULT_FILE 2>&1
		cat $nginx/conf/sites-enabled/* | grep 'disable_symlinks' >>$RESULT_FILE 2>&1

		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
##	/NX-03


		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-04] 파일 업로드 및 다운로드 제한 " >> $RESULT_FILE 2>&1
		echo "[Check] 파일 업로드 및 다운로드 용량 제한 확인 " >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/nginx.conf | grep 'client_max_body_size'">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep 'client_max_body_size'>> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/sites-enabled/* | grep 'client_max_body_size'" >>$RESULT_FILE 2>&1
		cat $nginx/conf/sites-enabled/* | grep 'client_max_body_size' >>$RESULT_FILE 2>&1

		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
##	/NX-04

		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-05] 웹 서비스 영역의 분리  " >> $RESULT_FILE 2>&1
		echo "[Check] DocumentRoot를 별도의 디렉터리로 저장하는지 확인 " >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/nginx.conf | grep 'root' -A3 -B3">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep 'root' -A3 -B3 >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/sites-enabled/* | grep 'root' -A3 -B3" >>$RESULT_FILE 2>&1
		cat $nginx/conf/sites-enabled/* | grep 'root' -A3 -B3 >>$RESULT_FILE 2>&1

		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
##	/NX-05

		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-06] HTTP Method 제한 " >> $RESULT_FILE 2>&1
		echo "[Check] GET, POST, HEAD, OPTIONS 이외의 Method 사용 (DAV 모듈 사용시)" >> $RESULT_FILE 2>&1
		echo "[Check] Nginx는 Default 값으로 GET, POST, HEAD, OPTIONS 만을 허용" >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/nginx.conf | grep 'dav_methods'">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep 'dav_methods'>> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#cat $nginx/conf/sites-enabled/* | grep 'dav_methods'" >>$RESULT_FILE 2>&1
		cat $nginx/conf/sites-enabled/* | grep 'dav_methods' >>$RESULT_FILE 2>&1

		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
##	/NX-06

		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-07] 웹 프로세스 권한 제한 " >> $RESULT_FILE 2>&1
		echo "[Check] 웹 프로세스가 root로 구동되고 있는지 확인 " >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#ps -ef | grep 'nginx' | grep -v 'grep'" >>$RESULT_FILE 2>&1
		ps -ef |grep 'nginx'|grep -v 'grep' >>$RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
##	/NX-07

		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-08] 안전한 패치 적용  " >> $RESULT_FILE 2>&1
		echo "[Check] 웹 서버 버전과 최신 패치 버전을 비교하여 확인" >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#$nginx/sbin/nginx -v'">> $RESULT_FILE 2>&1
		$nginx/sbin/nginx -v>> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "#$nginx/bin/nginx -v" >>$RESULT_FILE 2>&1
		$nginx/conf/bin/nginx -v >>$RESULT_FILE 2>&1

		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
##	/NX-08

##	/NX-09
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-09] 로그 포맷 설정  " >> $RESULT_FILE 2>&1
		echo "[Check] 웹서버의 로그 포맷을 Combined로 설정" >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "cat #$nginx/conf/nginx.conf | grep "access_log"">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep "access_log" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1

##	/NX-10
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-10] 로그 저장 주기  " >> $RESULT_FILE 2>&1
		echo "[Check] 정보통신망이용촉직법등에관한 법률 등에 따라 접속기록은 최소 보유기간동안 보유 보관 해야함" >> $RESULT_FILE 2>&1

		echo "인터뷰 필요, 기준에 맞게 운영하는지" >> $RESULT_FILE 2>&1
		echo "사용자 접속기록( 사용자 로그인/로그아웃/정보변경 등) 6개월 이상" >> $RESULT_FILE 2>&1
		echo "개인정보취급자의 개인정보처리 시스템 접속 기록" >> $RESULT_FILE 2>&1
		echo "정보주체 식별정보/ 개인정보취급자 식별정보/ 접속일시/ 접속지 정보/부여된 권한 유형에 따른수행 업무 등 2년 이상" >> $RESULT_FILE 2>&1
		echo "개인정보 취급자 권한 변경기록( 개인정보 취급자 권한 생성/변경/삭제 등) 5년 이상" >> $RESULT_FILE 2>&1
		
##	/NX-11
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-11] 헤더 정보 노출 방지  " >> $RESULT_FILE 2>&1
		echo "[Check] server_token 설정값 off 확인, 단기" >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "cat #$nginx/conf/nginx.conf | grep "server_tokens"">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep "server_tokens" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1		
		
##	/NX-12
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-12] 에러 메시지 관리  " >> $RESULT_FILE 2>&1
		echo "[Check] 필수 에러코드가 핸들링 설정이 있고, 에러 페이지가 있을 경우" >> $RESULT_FILE 2>&1
		
		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "cat #$nginx/conf/nginx.conf | grep "error_page"">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep "error_page" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		
##	/NX-13
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "[NX-13] SSL v3.0 POODLE 취약점 " >> $RESULT_FILE 2>&1
		echo "[Check] POODLE 가 예외 되어 있는지 확인" >> $RESULT_FILE 2>&1

		echo "[현황]" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "cat #$nginx/conf/nginx.conf | grep "ssl_protocols"">> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf | grep "ssl_protocols" >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		
		
		echo "" >> $RESULT_FILE 2>&1		
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "nginx.conf파일" >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		cat $nginx/conf/nginx.conf >> $RESULT_FILE 2>&1
		echo "======================================================================================"  >> $RESULT_FILE 2>&1
		echo "" >> $RESULT_FILE 2>&1		

echo [END] >>$RESULT_FILE 2>&1
pause