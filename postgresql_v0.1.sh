#!/bin/sh
 
###########################################################################################
# 본 스크립트에 문제점을 발견시 반드시 woonglee59@gmail.com 으로 연락주시기 바랍니다.#
###########################################################################################

LANG=C
export LANG
BUILD_VER=0.1
LAST_UPDATE=2023.12

alias ls=ls

HOST_NAME=`hostname`
CREATE_FILE=`hostname`"_PostgreSQL".txt

echo > $CREATE_FILE 2>&1
echo "INFO_CHKSTART"  >> $CREATE_FILE 2>&1
echo >> $CREATE_FILE 2>&1

echo "##############################################################################"
echo "##############################################################################"	>> $CREATE_FILE 2>&1
echo " 		Copyright (c) 2016 nanumsec Co. Ltd. All rights Reserved. "
echo " 		Copyright (c) 2016 nanumsec Co. Ltd. All rights Reserved. "					>> $CREATE_FILE 2>&1
echo "		Linux Vulnerability Scanner Version $BUILD_VER ($LAST_UPDATE)"
echo "		Linux Vulnerability Scanner Version $BUILD_VER ($LAST_UPDATE)"				>> $CREATE_FILE 2>&1
echo "##############################################################################"
echo "##############################################################################"	>> $CREATE_FILE 2>&1
echo " "
echo " "																				>> $CREATE_FILE 2>&1
echo " "
echo " "																				>> $CREATE_FILE 2>&1
echo "######### Starting Linux Vulnerability Scanner $BUILD_VER #########"
echo "######### Starting Linux Vulnerability Scanner $BUILD_VER #########"				>> $CREATE_FILE 2>&1
echo " "
echo " "																				>> $CREATE_FILE 2>&1
echo " "
echo " "																				>> $CREATE_FILE 2>&1

echo "#########################################################"
echo "#########################################################"						>> $CREATE_FILE 2>&1
echo "o 호스트 명 : $HOST_NAME"
echo "o 호스트 명 : $HOST_NAME"															>> $CREATE_FILE 2>&1
echo "o 진단일시 : `date`"
echo "o 진단일시 : `date`"																    >> $CREATE_FILE 2>&1
echo "#########################################################"						
echo "#########################################################"						>> $CREATE_FILE 2>&1

echo " "																				
echo " "																				>> $CREATE_FILE 2>&1
echo " "																				
echo " "																				>> $CREATE_FILE 2>&1
echo " "																				
echo " "																				>> $CREATE_FILE 2>&1


echo "#################################  커널 정보   #################################" >> $CREATE_FILE 2>&1
uname -a >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "#################################  IP 정보    ##################################" >> $CREATE_FILE 2>&1
ifconfig -a >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "################################## 프로세스 현황 ###############################" >> $CREATE_FILE 2>&1
ps -ef >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "################################## 사용자 환경 #################################" >> $CREATE_FILE 2>&1
env >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo -n " ([Enter DB User Name]) : "
read dbusername 
echo DB User Name : $dbusername
Post_query="psql -U $dbusername -c"

echo '[postgresql directory]'
echo ''
$Post_query "show data_directory;" | grep -i "/" | sed 's/ //g'  > /tmp/nanumsec/postgresql_config.txt
cat /tmp/nanumsec/postgresql_config.txt


echo ''

echo '[enter postgresql directory]'
echo ''
echo 'ex.) /var/lib/pgsql/data'

while true
do 
	echo "    (ex. /var/lib/pgsql/13/data) : " 
    read postdir
    if [ $postdir ]
    then
		if [ -d $postdir ]
        then 
            if [ -f $postdir/pg_hba.conf ]
			then
				break
			else
				echo "입력하신 디렉토리는 존재하나, 하위 경로에 pg_hba.conf 파일이 없습니다."
				echo " "
			fi
        else
            echo "   입력하신 디렉토리가 존재하지 않습니다. 다시 입력하여 주십시오."
            echo " "
        fi
    else
		echo "   잘못 입력하셨습니다. 다시 입력하여 주십시오."
        echo " "
	fi
done

echo " "


echo "################################## psql 환경 #################################" >> $CREATE_FILE 2>&1
echo postdir : $postdir >> $CREATE_FILE 2>&1
echo DB User Name : $dbusername >> $CREATE_FILE 2>&1
psql -U $postid -c 'select version();'  >> $CREATE_FILE 2>&1

echo " "  >> $CREATE_FILE 2>&1
echo " "

DP_01() {
  echo -n "DP_01. 불필요한 계정 제거 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "DP_01. 불필요한 계정 제거" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 진단 기준 : DB설치 시 Default로 생성되는 계정 및 테스트계정, 불필요한 계정이 존재하지 않는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "계정 목록 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  $Post_query 'select * from PG_SHADOW;' > /tmp/nanumsec/postgre_user.txt
  cat /tmp/nanumsec/postgre_user.txt  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ DP_01. 결과 : 수동점검" >> $CREATE_FILE 2>&1
   
  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


DP_02() {
  echo -n "DP_02. 취약한 패스워드 사용 제한 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "DP_02. 취약한 패스워드 사용 제한" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 패스워드 복잡성 설정이 되어 있거나 null인 패스워드를 사용하고 있지 않은 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "패스워드 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  cat /tmp/nanumsec/postgre_user.txt  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1
  
  echo "★ DP_02. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

DP_03() {
  echo -n "DP_03. 불필요한 권한 제거 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "DP_03. 불필요한 권한 제거" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 사용하고 있는 계정에 불필요한 권한이 존재한지 않는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① 관리자 권한 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  $Post_query 'select * from pg_user where usesuper = TRUE;'  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo "② 계정 현황 확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  $Post_query 'select rolname, rolsuper, rolcreaterole, rolcreatedb, rolreplication from pg_roles;' >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  
  
  echo "★ DP_03. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

DP_04() {
  echo -n "DP_04. public schema 사용 제한 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "DP_04. public schema 사용 제한" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : public schema에 소유주와 특정 계정만 접근 가능한 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "불필요한 시스템 테이블 접근 권한 존재 여부 확인으로 대체" >> $CREATE_FILE 2>&1
  echo "불필요한 시스템 테이블 접근 권한 존재여부 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  $Post_query "select * from information_schema.role_table_grants where table_schema='pg_catalog';"  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "★ DP_04. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

#접근제어 및 서비스 관리

DP_05() {
  echo -n "DP_05. IP 접근 제한 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "DP_05. IP 접근 제한 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 인가된 IP만 접근 가능하도록 설정되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① pg_hba.conf 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  cat "$postdir/pg_hba.conf" |grep -v "#"  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo "TYPE    DATABASE       USER    CIDR-ADDRESS      METHOD   " >> $CREATE_FILE 2>&1
  echo "host      all         (사용자)    (허용IP)            md5   " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo "② postgresql.conf 확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  cat "$postdir/postgresql.conf" |grep -v "#"  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ DP_05. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


DP_06() {
  echo -n "DP_06. 안전한 인증 방식 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "DP_06. 안전한 인증 방식 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 인증 방식이 trust, password, MD5 외 다른 방식으로 설정되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "DP_05의 METHOD 설정 현황 확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo "★ DP_06. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

DP_07() {
  echo -n "DP_07. 안전한 암호화 알고리즘 사용 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "DP_07. 안전한 암호화 알고리즘 사용" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 해시 알고리즘 SHA-256 이상을 사용하고 있는 경우" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "패스워드 저장 현황 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  cat /tmp/nanumsec/postgre_user.txt  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ DP_07. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

DP_08() {
  echo -n "DP_08. 데이터 디렉토리 권한 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "DP_08. 데이터 디렉토리 권한 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 데이터 디렉토리 권한이 700 이하인 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "권한 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  ls -al $postdir >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ DP_08. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


DP_01
DP_02
DP_03
DP_04
DP_05
DP_06
DP_07
DP_08




echo "☞ 진단작업이 완료되었습니다. 수고하셨습니다!"
